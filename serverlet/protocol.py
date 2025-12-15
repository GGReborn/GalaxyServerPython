import json

class SmartFoxServerProtocol:
    @staticmethod
    def encode_message(data):
        if isinstance(data, dict):
            return json.dumps(data)
        return str(data)

    @staticmethod
    def decode_message(data):
        try:
            if isinstance(data, bytes):
                data = data.decode('utf-8')
            return json.loads(data)
        except:
            return {'raw': data}

    @staticmethod
    def create_response(action, params):
        response = {
            'a': action,
            'p': params
        }
        return response

    @staticmethod
    def compress_int(value):
        base_char = ord('A')
        base = ord('z') - ord('A') + 1
        if value == 0:
            return 'A'
        result = ''
        while value > 0:
            result += chr(base_char + (value % base))
            value //= base
        return result

    @staticmethod
    def create_extension_response(cmd, room, error_code, params):
        separator = '%'
        parts = [separator, 'xt', separator, cmd, separator, str(room), separator, str(error_code), separator]
        for param in params:
            parts.append(str(param))
            parts.append(separator)
        return ''.join(parts)
