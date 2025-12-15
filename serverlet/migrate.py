import asyncio
import aiomysql
import logging
import os
from dotenv import load_dotenv

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

load_dotenv()

DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'port': int(os.getenv('DB_PORT', 3306)),
    'user': os.getenv('DB_USER', 'galaxy_user'),
    'password': os.getenv('DB_PASSWORD', 'galaxy_password'),
}

async def run_migration():
    try:
        conn = await aiomysql.connect(
            host=DB_CONFIG['host'],
            port=DB_CONFIG['port'],
            user=DB_CONFIG['user'],
            password=DB_CONFIG['password']
        )
        
        async with conn.cursor() as cursor:
            script_dir = os.path.dirname(os.path.abspath(__file__))
            schema_path = os.path.join(script_dir, 'schema.sql')
            
            with open(schema_path, 'r') as f:
                schema = f.read()
            
            statements = [s.strip() for s in schema.split(';') if s.strip()]
            
            for statement in statements:
                if statement:
                    logger.info(f"Executing: {statement[:50]}...")
                    await cursor.execute(statement)
            
            await conn.commit()
            logger.info("Database migration completed successfully")
        
        conn.close()
        
    except Exception as e:
        logger.error(f"Migration failed: {e}")
        raise

if __name__ == '__main__':
    asyncio.run(run_migration())
