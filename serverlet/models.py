import logging
from database import execute_query, execute_insert, execute_update

logger = logging.getLogger(__name__)

async def get_player_by_username(username):
    query = "SELECT * FROM players WHERE username = %s"
    result = await execute_query(query, (username,))
    return result[0] if result else None

async def get_player_by_id(player_id):
    query = "SELECT * FROM players WHERE id = %s"
    result = await execute_query(query, (player_id,))
    return result[0] if result else None

async def create_player(username, email, password_hash='', faction_id=0, level=1, xp=0, premium=50, tutorial_step=0):
    query = """
        INSERT INTO players (username, email, password_hash, faction_id, level, xp, premium, tutorial_step)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """
    player_id = await execute_insert(query, (username, email, password_hash, faction_id, level, xp, premium, tutorial_step))
    return player_id

async def update_player_faction(player_id, faction_id):
    query = "UPDATE players SET faction_id = %s WHERE id = %s"
    await execute_update(query, (faction_id, player_id))

async def update_player_xp(player_id, xp, level):
    query = "UPDATE players SET xp = %s, level = %s WHERE id = %s"
    await execute_update(query, (xp, level, player_id))

async def update_player_tutorial_step(player_id, tutorial_step):
    query = "UPDATE players SET tutorial_step = %s WHERE id = %s"
    await execute_update(query, (tutorial_step, player_id))

async def update_player_premium(player_id, premium):
    query = "UPDATE players SET premium = %s WHERE id = %s"
    await execute_update(query, (premium, player_id))

async def get_player_stations(player_id):
    query = "SELECT * FROM stations WHERE player_id = %s"
    return await execute_query(query, (player_id,))

async def create_station(player_id, name, owner_id, x=5000, y=5000, station_type=1, level=1, station_planet_skin=0):
    query = """
        INSERT INTO stations (player_id, name, x, y, owner_id, station_type, level, station_planet_skin)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """
    station_id = await execute_insert(query, (player_id, name, x, y, owner_id, station_type, level, station_planet_skin))
    return station_id

async def get_station_by_id(station_id):
    query = "SELECT * FROM stations WHERE id = %s"
    result = await execute_query(query, (station_id,))
    return result[0] if result else None

async def update_station_name(station_id, name):
    query = "UPDATE stations SET name = %s WHERE id = %s"
    await execute_update(query, (name, station_id))

async def get_station_resources(station_id):
    query = "SELECT * FROM resources WHERE station_id = %s"
    result = await execute_query(query, (station_id,))
    return result[0] if result else None

async def create_station_resources(station_id, metal=10000, energy=10000, zetium=10000, metal_max=50000, energy_max=50000, zetium_max=50000, kolloxit=0, iridium=0, shield=0):
    query = """
        INSERT INTO resources (station_id, metal, energy, zetium, metal_max, energy_max, zetium_max, kolloxit, iridium, shield)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """
    await execute_insert(query, (station_id, metal, energy, zetium, metal_max, energy_max, zetium_max, kolloxit, iridium, shield))

async def update_station_resources(station_id, metal, energy, zetium, kolloxit=None, iridium=None, shield=None):
    if kolloxit is not None and iridium is not None and shield is not None:
        query = """
            UPDATE resources 
            SET metal = %s, energy = %s, zetium = %s, kolloxit = %s, iridium = %s, shield = %s
            WHERE station_id = %s
        """
        await execute_update(query, (metal, energy, zetium, kolloxit, iridium, shield, station_id))
    else:
        query = """
            UPDATE resources 
            SET metal = %s, energy = %s, zetium = %s 
            WHERE station_id = %s
        """
        await execute_update(query, (metal, energy, zetium, station_id))

async def get_station_grounds(station_id):
    query = "SELECT * FROM building_grounds WHERE station_id = %s"
    return await execute_query(query, (station_id,))

async def create_building_ground(station_id, wid, oid, x, y, r=0):
    query = """
        INSERT INTO building_grounds (station_id, wid, oid, x, y, r)
        VALUES (%s, %s, %s, %s, %s, %s)
    """
    await execute_insert(query, (station_id, wid, oid, x, y, r))

async def get_station_buildings(station_id):
    query = "SELECT * FROM buildings WHERE station_id = %s"
    return await execute_query(query, (station_id,))

async def create_building(station_id, wid, oid, x, y, r=0, level=1):
    query = """
        INSERT INTO buildings (station_id, wid, oid, x, y, r, level, hp)
        VALUES (%s, %s, %s, %s, %s, %s, %s, 100)
    """
    await execute_insert(query, (station_id, wid, oid, x, y, r, level))

async def get_building_by_oid(station_id, oid):
    query = "SELECT * FROM buildings WHERE station_id = %s AND oid = %s"
    result = await execute_query(query, (station_id, oid))
    return result[0] if result else None

async def update_building_position(station_id, oid, x, y, r):
    query = "UPDATE buildings SET x = %s, y = %s, r = %s WHERE station_id = %s AND oid = %s"
    await execute_update(query, (x, y, r, station_id, oid))

async def update_building_level(station_id, oid, level, upgrade_end_time):
    query = "UPDATE buildings SET level = %s, upgrade_end_time = %s WHERE station_id = %s AND oid = %s"
    await execute_update(query, (level, upgrade_end_time, station_id, oid))

async def delete_building(station_id, oid):
    query = "DELETE FROM buildings WHERE station_id = %s AND oid = %s"
    await execute_update(query, (station_id, oid))

async def get_construction_queue(station_id):
    query = "SELECT * FROM construction_queue WHERE station_id = %s ORDER BY slot"
    return await execute_query(query, (station_id,))

async def add_to_construction_queue(station_id, wid, slot, start_time, end_time, count=1, construction_type='building'):
    query = """
        INSERT INTO construction_queue (station_id, wid, slot, start_time, end_time, count, construction_type)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
    """
    await execute_insert(query, (station_id, wid, slot, start_time, end_time, count, construction_type))

async def get_player_units(player_id, station_id=None):
    if station_id:
        query = "SELECT * FROM units WHERE player_id = %s AND station_id = %s"
        return await execute_query(query, (player_id, station_id))
    else:
        query = "SELECT * FROM units WHERE player_id = %s"
        return await execute_query(query, (player_id,))

async def get_researches(player_id):
    query = "SELECT * FROM researches WHERE player_id = %s AND completed = TRUE"
    return await execute_query(query, (player_id,))

async def get_next_building_oid(station_id):
    query = """
        SELECT COALESCE(MAX(oid), 0) + 1 as next_oid 
        FROM (
            SELECT oid FROM buildings WHERE station_id = %s
            UNION ALL
            SELECT oid FROM building_grounds WHERE station_id = %s
        ) combined
        FOR UPDATE
    """
    result = await execute_query(query, (station_id, station_id))
    return result[0]['next_oid'] if result else 1

async def get_active_teasers():
    query = """
        SELECT type, tid FROM teasers 
        WHERE active = TRUE 
        AND (start_time IS NULL OR start_time <= NOW())
        AND (end_time IS NULL OR end_time >= NOW())
    """
    return await execute_query(query)

async def create_teaser(type_val, tid, active=True, start_time=None, end_time=None):
    query = """
        INSERT INTO teasers (type, tid, active, start_time, end_time)
        VALUES (%s, %s, %s, %s, %s)
        ON DUPLICATE KEY UPDATE 
            active = VALUES(active),
            start_time = VALUES(start_time),
            end_time = VALUES(end_time)
    """
    return await execute_insert(query, (type_val, tid, active, start_time, end_time))

async def delete_teaser(type_val, tid):
    query = "DELETE FROM teasers WHERE type = %s AND tid = %s"
    await execute_update(query, (type_val, tid))
