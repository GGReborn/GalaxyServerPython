import aiomysql
import logging
import os
from dotenv import load_dotenv

logger = logging.getLogger(__name__)

load_dotenv()

DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'port': int(os.getenv('DB_PORT', 3306)),
    'user': os.getenv('DB_USER', 'galaxy_user'),
    'password': os.getenv('DB_PASSWORD', 'galaxy_password'),
    'db': os.getenv('DB_NAME', 'db_ggreborn_galaxy'),
    'autocommit': True
}

pool = None

async def init_db_pool():
    global pool
    try:
        pool = await aiomysql.create_pool(**DB_CONFIG)
        logger.info(f"Database pool created successfully (host: {DB_CONFIG['host']}, db: {DB_CONFIG['db']})")
        return pool
    except Exception as e:
        logger.error(f"Failed to create database pool: {e}")
        raise

async def get_db():
    global pool
    if pool is None:
        await init_db_pool()
    return pool

async def close_db_pool():
    global pool
    if pool:
        pool.close()
        await pool.wait_closed()
        logger.info("Database pool closed")

async def execute_query(query, params=None):
    try:
        db_pool = await get_db()
        async with db_pool.acquire() as conn:
            async with conn.cursor(aiomysql.DictCursor) as cursor:
                await cursor.execute(query, params or ())
                return await cursor.fetchall()
    except Exception as e:
        logger.error(f"Database query error: {e}, Query: {query[:100]}")
        raise

async def execute_update(query, params=None):
    try:
        db_pool = await get_db()
        async with db_pool.acquire() as conn:
            async with conn.cursor() as cursor:
                await cursor.execute(query, params or ())
                return cursor.lastrowid
    except Exception as e:
        logger.error(f"Database update error: {e}, Query: {query[:100]}")
        raise

async def execute_insert(query, params=None):
    return await execute_update(query, params)
