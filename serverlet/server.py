import asyncio
import json
import logging
from aiohttp import web
import aiohttp
from aiohttp import WSMsgType
import base64
import urllib.parse
import secrets
import string
import time

from protocol import SmartFoxServerProtocol
from commands import COMMAND_REGISTRY
from database import init_db_pool, close_db_pool

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

websocket_clients = {}
sfs_connection = None
bluebox_sessions = {}
client_sessions = {}

def generate_session_id():
    return ''.join(secrets.choice(string.ascii_lowercase + string.digits) for _ in range(32))

async def handle_websocket(request):
    ws = web.WebSocketResponse()
    await ws.prepare(request)

    client_id = id(ws)
    websocket_clients[client_id] = ws
    client_sessions[client_id] = {
        'connected': False,
        'logged_in': False,
        'user_id': None,
        'username': None,
        'room_id': -1,
        'zone': 'GalaxyEx_2'
    }
    logger.info(f"WebSocket client {client_id} connected")

    try:
        async for msg in ws:
            if msg.type == WSMsgType.TEXT:
                logger.info(f"Received message: {msg.data}")

                try:
                    data = SmartFoxServerProtocol.decode_message(msg.data)
                    response = await handle_sfs_message(data, client_id)

                    if response:
                        await ws.send_str(SmartFoxServerProtocol.encode_message(response))

                except Exception as e:
                    logger.error(f"Error processing message: {e}")

            elif msg.type == WSMsgType.BINARY:
                logger.info(f"Received binary message: {len(msg.data)} bytes")
                responses = await handle_sfs_binary(msg.data, client_id, ws)

            elif msg.type == WSMsgType.ERROR:
                logger.error(f"WebSocket error: {ws.exception()}")

    except Exception as e:
        logger.error(f"WebSocket handler error: {e}")
    finally:
        if client_id in websocket_clients:
            del websocket_clients[client_id]
        if client_id in client_sessions:
            del client_sessions[client_id]
        logger.info(f"WebSocket client {client_id} disconnected")

    return ws

async def handle_bluebox(request):
    try:
        data = await request.post()
        sfs_http = data.get('sfsHttp', '')

        logger.info(f"BlueBox request - sfsHttp: {sfs_http[:50]}...")

        if sfs_http == 'connect':
            session_id = generate_session_id()
            bluebox_sessions[session_id] = {
                'messages': [],
                'connected': True,
                'user_id': None,
                'username': None,
                'room_id': -1,
                'zone': 'GalaxyEx_2'
            }

            response_text = '#' + session_id
            logger.info(f"BlueBox CONNECT - Session created: {session_id}")
            return web.Response(text=response_text, content_type='text/plain')

        elif len(sfs_http) >= 32:
            session_id = sfs_http[:32]
            command = sfs_http[32:]

            if session_id not in bluebox_sessions:
                logger.warning(f"BlueBox - Invalid session: {session_id}")
                return web.Response(text='ERR#01', content_type='text/plain')

            session = bluebox_sessions[session_id]

            if command == 'poll':
                messages = session.get('messages', [])
                session['messages'] = []

                if messages:
                    response_text = '\n'.join(messages) + '\n'
                    logger.info(f"BlueBox POLL - Returning {len(messages)} messages")
                else:
                    response_text = '\n'

                return web.Response(text=response_text, content_type='text/plain')

            elif command == 'disconnect':
                if session_id in bluebox_sessions:
                    del bluebox_sessions[session_id]
                logger.info(f"BlueBox DISCONNECT - Session closed: {session_id}")
                return web.Response(text='', content_type='text/plain')

            else:
                logger.info(f"BlueBox MESSAGE - Session: {session_id}, Data: {command[:100]}...")

                response = await handle_sfs_message_bluebox(command, session)

                if response:
                    session['messages'].append(response)

                return web.Response(text='ok\n', content_type='text/plain')

        else:
            logger.warning(f"BlueBox - Invalid request format: {sfs_http[:50]}")
            return web.Response(text='ERR#02', content_type='text/plain')

    except Exception as e:
        logger.error(f"BlueBox error: {e}", exc_info=True)
        return web.Response(text='ERR#03', content_type='text/plain', status=500)

async def handle_sfs_message_bluebox(message, session):
    try:
        logger.info(f"Processing BlueBox SFS message: {message[:200]}...")

        if not message or message == '\x00':
            return None

        msg_start = message[0] if message else ''

        if msg_start == '<':
            import xml.etree.ElementTree as ET
            try:
                root = ET.fromstring(message)
                msg_type = root.get('t', 'sys')
                body = root.find('body')

                if body is not None:
                    action = body.get('action', '')
                    logger.info(f"XML Message - Type: {msg_type}, Action: {action}")

                    if action == 'verChk':
                        session['connected'] = True
                        response = '<msg t="sys"><body action="apiOK" r="0"><ver v="161" /></body></msg>'
                        logger.info(f"Sending verChk response")
                        return response

                    elif action == 'login':
                        login_elem = body.find('.//login')
                        zone_name = login_elem.get('z', 'GalaxyEx_2') if login_elem is not None else 'GalaxyEx_2'
                        nick_elem = body.find('.//nick')
                        username = nick_elem.text if nick_elem is not None and nick_elem.text else ''
                        if not username:
                            username = 'Guest'
                        session['logged_in'] = True
                        session['user_id'] = 1
                        session['username'] = username
                        session['zone'] = zone_name
                        response = f'<msg t="sys"><body action="logOK" r="0"><login id="1" mod="0" n="{username}" /></body></msg>'
                        logger.info(f"Sending login response for user: {username} in zone: {zone_name}")
                        return response

                    elif action == 'getRmList':
                        response_xml = '<msg t="sys"><body action="rmList" r="-1"><rmList><rm id="1" maxU="100" maxS="0" temp="0" game="0" priv="0" limbo="0"><n><![CDATA[Lobby]]></n></rm></rmList></body></msg>'
                        session['messages'].append(response_xml)
                        logger.info(f"Queued room list XML response")

                        response_ext = SmartFoxServerProtocol.create_extension_response(
                            'rlu', -1, 0, ['1', SmartFoxServerProtocol.compress_int(100), 'A', 'A', 'Lobby']
                        )
                        session['messages'].append(response_ext)
                        logger.info(f"Queued room list extension response")
                        return None

                    elif action == 'autoJoin':
                        session['room_id'] = 1
                        username = session.get('username', 'Guest')
                        response_xml = f'<msg t="sys"><body action="joinOK" r="1"><pid id="1" /><vars></vars><uLs r="1"><u i="1" m="0"><n><![CDATA[{username}]]></n><vars></vars></u></uLs><rm id="1" spec="0" lmb="0"><n><![CDATA[Lobby]]></n><vars></vars></rm></body></msg>'
                        session['messages'].append(response_xml)
                        logger.info(f"Queued autoJoin XML response for user: {username}")

                        response_ext = SmartFoxServerProtocol.create_extension_response(
                            'jro', 1, 0, []
                        )
                        session['messages'].append(response_ext)
                        logger.info(f"Queued join room extension response")
                        return None

                    elif action == 'joinRoom':
                        room_elem = body.find('room')
                        if room_elem is not None:
                            room_id = room_elem.get('id', '1')
                            session['room_id'] = int(room_id)
                            username = session.get('username', 'Guest')
                            response = SmartFoxServerProtocol.create_extension_response(
                                'jro', int(room_id), 0, []
                            )
                            logger.info(f"Sending joinRoom extension response for room {room_id}, user: {username}")
                            return response

            except ET.ParseError as e:
                logger.error(f"XML Parse error: {e}")
                return None

        elif msg_start == '%':
            parts = message.strip('\x00').split('%')
            if len(parts) > 3 and parts[1] == 'xt':
                zone = parts[2]
                cmd = parts[3]
                room_id = parts[4] if len(parts) > 4 else '-1'
                params = parts[5:] if len(parts) > 5 else []

                params = [p for p in params if p]

                logger.info(f"BlueBox extension - Zone: {zone}, Cmd: {cmd}, Room: {room_id}, Params: {params}")
                session['zone'] = zone

                handler = COMMAND_REGISTRY.get(cmd)
                if handler:
                    try:
                        response = await handler(params, room_id, session, None)
                        if response:
                            return response.decode('utf-8') if isinstance(response, bytes) else response
                    except Exception as e:
                        logger.error(f"BlueBox error in command handler for {cmd}: {e}", exc_info=True)
                        return None
                else:
                    logger.warning(f"BlueBox: No handler found for command: {cmd}")
                    return None

        return None

    except Exception as e:
        logger.error(f"Error handling BlueBox SFS message: {e}", exc_info=True)
        return None

async def handle_sfs_message(data, client_id=None):
    try:
        logger.info(f"Processing SFS message: {data}")

        if isinstance(data, dict):
            action = data.get('a', data.get('action', ''))

            if action == 'verChk' or action == 'version':
                return SmartFoxServerProtocol.create_response('apiOK', {'ver': '1.0.0'})

            elif action == 'login' or action == 'verUsr':
                return SmartFoxServerProtocol.create_response('logOK', {
                    'id': 1,
                    'name': data.get('p', {}).get('nick', 'Player'),
                    'mod': 0
                })

            elif action == 'joinRoom' or action == 'autoJoin':
                return SmartFoxServerProtocol.create_response('joinOK', {
                    'roomId': 1,
                    'roomName': 'Lobby',
                    'userList': []
                })

        return None

    except Exception as e:
        logger.error(f"Error handling SFS message: {e}")
        return None

async def handle_sfs_binary(data, client_id=None, ws=None):
    try:
        logger.info(f"Processing SFS binary message: {len(data)} bytes")

        message = data.rstrip(b'\x00').decode('utf-8', errors='ignore')

        if not message or message == '\x00':
            return None

        logger.info(f"Decoded message: {message[:200]}")

        msg_start = message[0] if message else ''

        if msg_start == '<':
            import xml.etree.ElementTree as ET
            try:
                root = ET.fromstring(message)
                msg_type = root.get('t', 'sys')
                body = root.find('body')

                if body is not None:
                    action = body.get('action', '')
                    logger.info(f"Binary XML Message - Type: {msg_type}, Action: {action}")

                    session = client_sessions.get(client_id, {}) if client_id else {}

                    if action == 'verChk':
                        session['connected'] = True
                        response = '<msg t="sys"><body action="apiOK" r="0"><ver v="161" /></body></msg>\x00'
                        logger.info(f"Sending verChk response")
                        if ws:
                            await ws.send_bytes(response.encode('utf-8'))
                        return response.encode('utf-8')

                    elif action == 'login':
                        login_elem = body.find('.//login')
                        zone_name = login_elem.get('z', 'GalaxyEx_2') if login_elem is not None else 'GalaxyEx_2'
                        nick_elem = body.find('.//nick')
                        username = nick_elem.text if nick_elem is not None and nick_elem.text else ''
                        if not username:
                            username = 'Guest'
                        session['logged_in'] = True
                        session['user_id'] = 1
                        session['username'] = username
                        session['zone'] = zone_name
                        response = f'<msg t="sys"><body action="logOK" r="0"><login id="1" mod="0" n="{username}" /></body></msg>\x00'
                        logger.info(f"Sending login response for user: {username} in zone: {zone_name}")
                        if ws:
                            await ws.send_bytes(response.encode('utf-8'))
                        return response.encode('utf-8')

                    elif action == 'getRmList':
                        response_xml = '<msg t="sys"><body action="rmList" r="-1"><rmList><rm id="1" maxU="100" maxS="0" temp="0" game="0" priv="0" limbo="0"><n><![CDATA[Lobby]]></n></rm></rmList></body></msg>\x00'
                        logger.info(f"Sending room list XML response")
                        if ws:
                            await ws.send_bytes(response_xml.encode('utf-8'))

                        await asyncio.sleep(0.05)

                        response_ext = SmartFoxServerProtocol.create_extension_response(
                            'rlu', -1, 0, ['1', SmartFoxServerProtocol.compress_int(100), 'A', 'A', 'Lobby']
                        ) + '\x00'
                        logger.info(f"Sending room list extension response: {response_ext[:50]}")
                        if ws:
                            await ws.send_bytes(response_ext.encode('utf-8'))

                        return None

                    elif action == 'autoJoin':
                        session['room_id'] = 1
                        username = session.get('username', 'Guest')
                        response_xml = f'<msg t="sys"><body action="joinOK" r="1"><pid id="1" /><vars></vars><uLs r="1"><u i="1" m="0"><n><![CDATA[{username}]]></n><vars></vars></u></uLs><rm id="1" spec="0" lmb="0"><n><![CDATA[Lobby]]></n><vars></vars></rm></body></msg>\x00'
                        logger.info(f"Sending autoJoin XML response for user: {username}")
                        if ws:
                            await ws.send_bytes(response_xml.encode('utf-8'))

                        await asyncio.sleep(0.05)

                        response_ext = SmartFoxServerProtocol.create_extension_response(
                            'jro', 1, 0, []
                        ) + '\x00'
                        logger.info(f"Sending join room extension response")
                        if ws:
                            await ws.send_bytes(response_ext.encode('utf-8'))

                        return None

                    elif action == 'joinRoom':
                        room_elem = body.find('room')
                        if room_elem is not None:
                            room_id = room_elem.get('id', '1')
                            session['room_id'] = int(room_id)
                            username = session.get('username', 'Guest')
                            response = f'<msg t="sys"><body action="joinOK" r="{room_id}"><pid id="1" /><vars></vars><uLs r="{room_id}"><u i="1" m="0"><n><![CDATA[{username}]]></n><vars></vars></u></uLs><rm id="{room_id}" spec="0" lmb="0"><n><![CDATA[Lobby]]></n><vars></vars></rm></body></msg>\x00'
                            logger.info(f"Sending joinRoom response for room {room_id}, user: {username}")
                            if ws:
                                await ws.send_bytes(response.encode('utf-8'))
                            return response.encode('utf-8')

                    elif action == 'roundTrip':
                        room_id = body.get('r', '1')
                        response = f'<msg t="sys"><body action="roundTripRes" r="{room_id}"></body></msg>\x00'
                        logger.info(f"Sending roundTrip response")
                        if ws:
                            await ws.send_bytes(response.encode('utf-8'))
                        return response.encode('utf-8')

            except ET.ParseError as e:
                logger.error(f"XML Parse error: {e}")
                return None

        elif msg_start == '%':
            parts = message.strip('\x00').split('%')
            if len(parts) > 3 and parts[1] == 'xt':
                zone = parts[2]
                cmd = parts[3]
                room_id = parts[4] if len(parts) > 4 else '-1'
                params = parts[5:] if len(parts) > 5 else []

                params = [p for p in params if p]

                logger.info(f"Extension message - Zone: {zone}, Cmd: {cmd}, Room: {room_id}, Params: {params}")

                session = client_sessions.get(client_id, {}) if client_id else {}
                session['zone'] = zone

                handler = COMMAND_REGISTRY.get(cmd)
                if handler:
                    try:
                        response = await handler(params, room_id, session, ws)
                        if response and ws:
                            await ws.send_bytes(response if isinstance(response, bytes) else response.encode('utf-8'))
                        return response
                    except Exception as e:
                        logger.error(f"Error in command handler for {cmd}: {e}", exc_info=True)
                        return None
                else:
                    logger.warning(f"No handler found for command: {cmd}")
                    return None

        return None

    except Exception as e:
        logger.error(f"Error handling SFS binary: {e}", exc_info=True)
        return None

async def index_handler(request):
    import os
    try:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        parent_dir = os.path.dirname(script_dir)
        index_path = os.path.join(parent_dir, 'index.html')
        with open(index_path, 'r', encoding='utf-8') as f:
            content = f.read()
        return web.Response(text=content, content_type='text/html')
    except Exception as e:
        logger.error(f"Error serving index: {e}")
        return web.Response(text='Error loading index', status=500)

async def create_app():
    import os
    app = web.Application()

    script_dir = os.path.dirname(os.path.abspath(__file__))
    parent_dir = os.path.dirname(script_dir)

    app.router.add_get('/ws', handle_websocket)
    app.router.add_post('/BlueBox/HttpBox.do', handle_bluebox)
    app.router.add_get('/', index_handler)

    app.router.add_static('/', parent_dir, show_index=False)

    return app

async def start_websocket_server():
    server = await asyncio.start_server(
        handle_raw_socket, 'localhost', 9339
    )
    logger.info("Raw WebSocket server listening on localhost:9339")

    async with server:
        await server.serve_forever()

async def handle_raw_socket(reader, writer):
    client_addr = writer.get_extra_info('peername')
    logger.info(f"Raw socket client connected from {client_addr}")

    session = {
        'connected': False,
        'logged_in': False,
        'user_id': None,
        'username': None,
        'room_id': -1,
        'zone': 'GalaxyEx_2'
    }

    try:
        while True:
            data = await reader.read(4096)
            if not data:
                break

            logger.info(f"Raw socket received {len(data)} bytes")

            message = data.rstrip(b'\x00').decode('utf-8', errors='ignore')
            logger.info(f"Raw socket decoded: {message[:200]}")

            if message.startswith('<'):
                import xml.etree.ElementTree as ET
                try:
                    root = ET.fromstring(message)
                    body = root.find('body')

                    if body is not None:
                        action = body.get('action', '')
                        logger.info(f"Raw socket action: {action}")

                        if action == 'verChk':
                            session['connected'] = True
                            response = b'<msg t="sys"><body action="apiOK" r="0"><ver v="161" /></body></msg>\x00'
                            writer.write(response)
                            await writer.drain()
                            logger.info("Raw socket sent verChk response")

                        elif action == 'login':
                            login_elem = body.find('.//login')
                            zone_name = login_elem.get('z', 'GalaxyEx_2') if login_elem is not None else 'GalaxyEx_2'
                            nick_elem = body.find('.//nick')
                            username = nick_elem.text if nick_elem is not None and nick_elem.text else ''
                            if not username:
                                username = 'Guest'
                            session['logged_in'] = True
                            session['user_id'] = 1
                            session['username'] = username
                            session['zone'] = zone_name
                            response = f'<msg t="sys"><body action="logOK" r="0"><login id="1" mod="0" n="{username}" /></body></msg>\x00'.encode('utf-8')
                            writer.write(response)
                            await writer.drain()
                            logger.info(f"Raw socket sent login response for {username} in zone: {zone_name}")

                        elif action == 'getRmList':
                            response_xml = b'<msg t="sys"><body action="rmList" r="-1"><rmList><rm id="1" maxU="100" maxS="0" temp="0" game="0" priv="0" limbo="0"><n><![CDATA[Lobby]]></n></rm></rmList></body></msg>\x00'
                            writer.write(response_xml)
                            await writer.drain()
                            logger.info("Raw socket sent room list XML response")

                            await asyncio.sleep(0.05)

                            response_ext = (SmartFoxServerProtocol.create_extension_response(
                                'rlu', -1, 0, ['1', SmartFoxServerProtocol.compress_int(100), 'A', 'A', 'Lobby']
                            ) + '\x00').encode('utf-8')
                            writer.write(response_ext)
                            await writer.drain()
                            logger.info("Raw socket sent room list extension response")

                        elif action == 'autoJoin':
                            session['room_id'] = 1
                            username = session.get('username', 'Guest')
                            response_xml = f'<msg t="sys"><body action="joinOK" r="1"><pid id="1" /><vars></vars><uLs r="1"><u i="1" m="0"><n><![CDATA[{username}]]></n><vars></vars></u></uLs><rm id="1" spec="0" lmb="0"><n><![CDATA[Lobby]]></n><vars></vars></rm></body></msg>\x00'.encode('utf-8')
                            writer.write(response_xml)
                            await writer.drain()
                            logger.info(f"Raw socket sent autoJoin XML response for user: {username}")

                            await asyncio.sleep(0.05)

                            response_ext = (SmartFoxServerProtocol.create_extension_response(
                                'jro', 1, 0, []
                            ) + '\x00').encode('utf-8')
                            writer.write(response_ext)
                            await writer.drain()
                            logger.info("Raw socket sent join room extension response")

                        elif action == 'joinRoom':
                            room_elem = body.find('room')
                            if room_elem is not None:
                                room_id = room_elem.get('id', '1')
                                session['room_id'] = int(room_id)
                                username = session.get('username', 'Guest')
                                response = f'<msg t="sys"><body action="joinOK" r="{room_id}"><pid id="1" /><vars></vars><uLs r="{room_id}"><u i="1" m="0"><n><![CDATA[{username}]]></n><vars></vars></u></uLs><rm id="{room_id}" spec="0" lmb="0"><n><![CDATA[Lobby]]></n><vars></vars></rm></body></msg>\x00'.encode('utf-8')
                                writer.write(response)
                                await writer.drain()
                                logger.info(f"Raw socket sent joinRoom response for room {room_id}, user: {username}")

                        elif action == 'roundTrip':
                            room_id = body.get('r', '1')
                            response = f'<msg t="sys"><body action="roundTripRes" r="{room_id}"></body></msg>\x00'.encode('utf-8')
                            logger.info(f"Raw socket sending roundTrip response")
                            writer.write(response)
                            await writer.drain()

                except ET.ParseError as e:
                    logger.error(f"Raw socket XML parse error: {e}")

            elif message.startswith('%'):
                parts = message.strip('\x00').split('%')
                if len(parts) > 3 and parts[1] == 'xt':
                    zone = parts[2]
                    cmd = parts[3]
                    room_id = parts[4] if len(parts) > 4 else '-1'
                    params = parts[5:] if len(parts) > 5 else []

                    params = [p for p in params if p]

                    logger.info(f"Raw socket extension - Zone: {zone}, Cmd: {cmd}, Room: {room_id}, Params: {params}")
                    session['zone'] = zone

                    handler = COMMAND_REGISTRY.get(cmd)
                    if handler:
                        try:
                            response = await handler(params, room_id, session, None)
                            if response:
                                writer.write(response if isinstance(response, bytes) else response.encode('utf-8'))
                                await writer.drain()
                        except Exception as e:
                            logger.error(f"Raw socket error in command handler for {cmd}: {e}", exc_info=True)
                    else:
                        logger.warning(f"Raw socket: No handler found for command: {cmd}")

    except Exception as e:
        logger.error(f"Raw socket error: {e}", exc_info=True)
    finally:
        writer.close()
        await writer.wait_closed()
        logger.info(f"Raw socket client {client_addr} disconnected")

async def start_background_tasks(app):
    logger.info("Initializing database connection pool...")
    await init_db_pool()
    logger.info("Database connection pool initialized")
    app['raw_socket_task'] = asyncio.create_task(start_websocket_server())

async def cleanup_background_tasks(app):
    app['raw_socket_task'].cancel()
    await app['raw_socket_task']
    logger.info("Closing database connection pool...")
    await close_db_pool()
    logger.info("Database connection pool closed")

async def main():
    app = await create_app()

    app.on_startup.append(start_background_tasks)
    app.on_cleanup.append(cleanup_background_tasks)

    runner = web.AppRunner(app)
    await runner.setup()

    site = web.TCPSite(runner, '0.0.0.0', 8080)
    await site.start()

    logger.info("HTTP server listening on 0.0.0.0:8080")

    await asyncio.Event().wait()

if __name__ == '__main__':
    asyncio.run(main())
