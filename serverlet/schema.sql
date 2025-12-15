CREATE DATABASE IF NOT EXISTS db_ggreborn_galaxy;
USE db_ggreborn_galaxy;

CREATE TABLE IF NOT EXISTS players (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255),
    faction_id INT DEFAULT 0,
    level INT DEFAULT 1,
    xp INT DEFAULT 0,
    premium INT DEFAULT 50,
    tutorial_step INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS stations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    x INT DEFAULT 5000,
    y INT DEFAULT 5000,
    owner_id INT NOT NULL,
    station_type INT DEFAULT 1,
    level INT DEFAULT 1,
    station_planet_skin INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_player_id (player_id),
    INDEX idx_position (x, y)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS resources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    metal INT DEFAULT 10000,
    energy INT DEFAULT 10000,
    zetium INT DEFAULT 10000,
    metal_max INT DEFAULT 50000,
    energy_max INT DEFAULT 50000,
    zetium_max INT DEFAULT 50000,
    kolloxit INT DEFAULT 0,
    iridium INT DEFAULT 0,
    shield INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE CASCADE,
    UNIQUE KEY unique_station (station_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS building_grounds (
    id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    wid INT NOT NULL,
    oid INT NOT NULL,
    x INT NOT NULL,
    y INT NOT NULL,
    r INT DEFAULT 0,
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE CASCADE,
    INDEX idx_station_id (station_id),
    UNIQUE KEY unique_oid (station_id, oid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS buildings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    ground_id INT,
    wid INT NOT NULL,
    oid INT NOT NULL,
    x INT NOT NULL,
    y INT NOT NULL,
    r INT DEFAULT 0,
    level INT DEFAULT 1,
    hp INT DEFAULT 100,
    upgrade_end_time BIGINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE CASCADE,
    FOREIGN KEY (ground_id) REFERENCES building_grounds(id) ON DELETE SET NULL,
    INDEX idx_station_id (station_id),
    UNIQUE KEY unique_oid (station_id, oid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS construction_queue (
    id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    wid INT NOT NULL,
    slot INT NOT NULL,
    count INT DEFAULT 1,
    start_time BIGINT NOT NULL,
    end_time BIGINT NOT NULL,
    construction_type VARCHAR(50) DEFAULT 'building',
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE CASCADE,
    INDEX idx_station_id (station_id),
    INDEX idx_end_time (end_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS researches (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    rid INT NOT NULL,
    level INT DEFAULT 1,
    completed BOOLEAN DEFAULT FALSE,
    end_time BIGINT DEFAULT 0,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_player_id (player_id),
    UNIQUE KEY unique_research (player_id, rid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS units (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    station_id INT,
    uwid INT NOT NULL,
    count INT DEFAULT 0,
    level INT DEFAULT 1,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE SET NULL,
    INDEX idx_player_id (player_id),
    INDEX idx_station_id (station_id),
    UNIQUE KEY unique_unit (player_id, station_id, uwid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS unit_construction_queue (
    id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    uwid INT NOT NULL,
    count INT NOT NULL,
    start_time BIGINT NOT NULL,
    end_time BIGINT NOT NULL,
    FOREIGN KEY (station_id) REFERENCES stations(id) ON DELETE CASCADE,
    INDEX idx_station_id (station_id),
    INDEX idx_end_time (end_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS quests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    qid INT NOT NULL,
    status INT DEFAULT 0,
    progress TEXT,
    completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_player_id (player_id),
    UNIQUE KEY unique_quest (player_id, qid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    from_player_id INT,
    to_player_id INT NOT NULL,
    subject VARCHAR(255),
    body TEXT,
    timestamp BIGINT NOT NULL,
    read_status BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (from_player_id) REFERENCES players(id) ON DELETE SET NULL,
    FOREIGN KEY (to_player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_to_player (to_player_id),
    INDEX idx_timestamp (timestamp)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS alliances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    announcement TEXT,
    leader_id INT NOT NULL,
    level INT DEFAULT 1,
    xp INT DEFAULT 0,
    honor INT DEFAULT 0,
    accept_requests BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (leader_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_leader_id (leader_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS alliance_members (
    alliance_id INT NOT NULL,
    player_id INT NOT NULL,
    rank INT DEFAULT 0,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (alliance_id, player_id),
    FOREIGN KEY (alliance_id) REFERENCES alliances(id) ON DELETE CASCADE,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_player_id (player_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sessions (
    id VARCHAR(64) PRIMARY KEY,
    player_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    INDEX idx_player_id (player_id),
    INDEX idx_last_activity (last_activity)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS teasers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type INT NOT NULL,
    tid INT NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    start_time TIMESTAMP NULL,
    end_time TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_active (active),
    INDEX idx_times (start_time, end_time),
    UNIQUE KEY unique_teaser (type, tid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
