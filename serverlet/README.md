# Galaxy Game Server (Serverlet)

Python-based server implementation for Good Game Galaxy (GG-GalaxyRevive).

## Overview

This server implements the SmartFoxServer protocol to provide game services for the AS3 Flash client. It handles player authentication, station management, building construction, resources, and the tutorial system.

## Requirements

- Python 3.7+
- MySQL/MariaDB database
- Dependencies listed in `requirements.txt`

## Setup

### 1. Database Configuration

Create a MySQL database and import the schema:

```bash
mysql -u root -p < schema.sql
```

### 2. Environment Configuration

Copy `.env.example` to `.env` and configure your database connection:

```bash
cp .env.example .env
```

Edit `.env` with your database credentials:
```
DB_HOST=localhost
DB_PORT=3306
DB_USER=galaxy_user
DB_PASSWORD=galaxy_password
DB_NAME=db_ggreborn_galaxy
SERVER_PORT=8080
WS_PORT=9339
```

### 3. Start the Server

Use the provided startup script:

```bash
./start.sh
```

Or manually:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python3 server.py
```

The server will listen on:
- HTTP/WebSocket: Port 8080 (configurable via SERVER_PORT)
- Raw Socket: Port 9339 (configurable via WS_PORT)

## Initial Base Configuration

When a new player registers (via `lre` command), the server automatically creates:

### Buildings Created
1. **Building Ground** (WID 200)
   - Position: (200, 200)
   - Size: 9x25 grid
   - OID: 1

2. **HQ/Command Center** (WID 14000, Level 1)
   - Position: (202, 210)
   - Size: 5x5
   - Hitpoints: 2860
   - OID: 2

3. **Habitat Module #1** (WID 11000, Level 1)
   - Position: (204, 215)
   - Size: 2x2
   - Population: +34
   - Hitpoints: 244
   - OID: 3

4. **Habitat Module #2** (WID 11000, Level 1)
   - Position: (206, 215)
   - Size: 2x2
   - Population: +34
   - Hitpoints: 244
   - OID: 4

### Shield Protection
- New players receive 72-hour shield protection (259,200 seconds)
- Shield is automatically active from registration
- Displayed on Command Center in client

### Resources
- Metal: 9
- Energy: 1
- Zetium: 9
- Maximum storage: 50,000 each
- Population capacity: 68 (from 2 Habitat Modules)

## Protocol

The server implements the SmartFoxServer protocol with three connection types:

### 1. WebSocket (Port 8080)
- Binary and text message support
- Used for modern client connections
- Auto-reconnect support

### 2. BlueBox HTTP Polling (Port 8080 /BlueBox/HttpBox.do)
- Fallback connection method
- HTTP POST polling for clients behind restrictive firewalls
- Session-based message queuing

### 3. Raw TCP Socket (Port 9339)
- Direct socket connection
- Used by some client configurations

## Commands Implemented

See `AUDIT_CLIENTCOMMANDS.md` in the root directory for full command list.

### Core Commands
- `pin` - Ping/keepalive
- `vck` - Version check
- `lre` - Player registration
- `lli` - Player login
- `gpi` - Get player identity
- `gsl` - Get station list
- `jaa` - Join station/area
- `grc` - Get resources
- `scl` - Show construction list
- `tcs` - Tutorial current step
- `tsd` - Tutorial step done
- `qss` - Quest startup state

## Item Definitions

Items are defined in `/config/items_v36.ggs` (ZIP archive containing `items.xml`).

### Key WID (World Item ID) Values
- 200: Building ground (9x25)
- 11000-11004: Population/Habitat modules (levels 1-5)
- 14000-14008: HQ/Command Center (levels 1-9)
- 14015-14023: Tech Center (levels 1-9)
- 10000-10008: Titan mines (levels 1-9)
- 10015-10023: Silicon mines (levels 1-9)
- 16000-16008: Shipyard (levels 1-9)

## Tutorial System

The tutorial is driven by the `tutorial_step` field in the `players` table.

- Step 0: Welcome screen, base overview
- Steps 1-17: Progressive tutorial steps
- Step 17: Tutorial complete

Tutorial progression is managed by:
- `tcs` command: Returns current step
- `tsd` command: Marks step complete, advances to next step
- `qss` command: Returns quest state including tutorial step

## Client Compatibility

This server is designed to be 100% compatible with the unmodified AS3 Flash client:
- All endpoints match client expectations
- Message formats follow SmartFoxServer protocol
- Field names and types match client code
- No client-side modifications required

## Development

### Adding New Commands

1. Create a new file in `commands/` directory (e.g., `commands/mycommand.py`)
2. Implement the `handle` function:
   ```python
   async def handle(params, room_id, session, ws=None):
       # Command logic here
       response = SmartFoxServerProtocol.create_extension_response(
           'mycommand', room_id, 0, [data]
       ) + '\x00'
       return response.encode('utf-8')
   ```
3. Register the command in `commands/__init__.py`:
   ```python
   from .mycommand import handle as handle_mycommand
   COMMAND_REGISTRY = {
       'mycommand': handle_mycommand,
       ...
   }
   ```

### Database Migrations

Use `migrate.py` to create and apply database migrations:

```bash
python3 migrate.py create "description of migration"
python3 migrate.py apply
```

## Troubleshooting

### Connection Issues
- Check that ports 8080 and 9339 are not blocked by firewall
- Verify database connection in `.env`
- Check server logs for connection errors

### Tutorial Not Starting
- Verify player has `tutorial_step = 0` in database
- Check that initial buildings were created (OID 1-4)
- Verify shield_end_time is set on station

### Buildings Not Appearing
- Check `buildings` table for station_id
- Verify building WID exists in items_v36.ggs
- Check building positions are within ground boundaries

## License

See repository LICENSE file.
