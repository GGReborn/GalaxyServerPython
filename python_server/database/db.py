"""
Database Connection
Handles MariaDB database connections and queries.
"""

import pymysql
from typing import Dict, Any, Optional
import asyncio


class Database:
    """Database connection handler"""
    
    def __init__(self, config: Dict[str, Any]):
        self.config = config
        self.connection = None
    
    async def connect(self):
        """Establish database connection"""
        try:
            self.connection = pymysql.connect(
                host=self.config['host'],
                port=self.config['port'],
                user=self.config['user'],
                password=self.config['password'],
                database=self.config['database'],
                charset='utf8mb4',
                cursorclass=pymysql.cursors.DictCursor
            )
        except pymysql.Error as e:
            raise Exception(f"Failed to connect to database: {e}")
    
    async def disconnect(self):
        """Close database connection"""
        if self.connection:
            self.connection.close()
            self.connection = None
    
    async def execute(self, query: str, params: tuple = ()) -> int:
        """Execute a query and return affected rows"""
        with self.connection.cursor() as cursor:
            affected = cursor.execute(query, params)
            self.connection.commit()
            return affected
    
    async def fetchone(self, query: str, params: tuple = ()) -> Optional[Dict[str, Any]]:
        """Fetch one result"""
        with self.connection.cursor() as cursor:
            cursor.execute(query, params)
            return cursor.fetchone()
    
    async def fetchall(self, query: str, params: tuple = ()) -> list:
        """Fetch all results"""
        with self.connection.cursor() as cursor:
            cursor.execute(query, params)
            return cursor.fetchall()
    
    async def insert(self, query: str, params: tuple = ()) -> int:
        """Insert and return last insert ID"""
        with self.connection.cursor() as cursor:
            cursor.execute(query, params)
            self.connection.commit()
            return cursor.lastrowid
