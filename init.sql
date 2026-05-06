CREATE TABLE IF NOT EXISTS monkeys (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    damage INT,
    attack_speed SMALLINT,
    range INT,
    class VARCHAR(255),
    price INT,
    damage_type VARCHAR(255),
    img VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS bloons (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    rbe INT,
    speed SMALLINT,
    debut DATE,
    child_of VARCHAR(255),
    parent_of VARCHAR(255),
    img VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS upgrades (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    monkey_id INT,
    price INT,
    unlocked_at INT,
    description TEXT,
    img VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    password VARCHAR(255),
    created_at TIMESTAMP,
    last_login TIMESTAMP,
    dark_mode BOOLEAN
);

INSERT INTO monkeys (name, damage, attack_speed, range, price, damage_type) VALUES
('Dart Monkey', 1,.95,2,32,200, "Sharp"),
('Sniper Monkey', 2,.95,1,420,350, "Sharp"),
('Bomb Shooter', 1,1.5,22,40,375, "Explosion");