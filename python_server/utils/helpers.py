"""
Helper Functions
Utility functions for the server.
"""


def sanitize_string(s: str, max_length: int = 255) -> str:
    """Sanitize user input string"""
    return s[:max_length].strip()


def validate_email(email: str) -> bool:
    """Basic email validation"""
    return '@' in email and '.' in email.split('@')[-1]
