/*CREATE TABLE IF NOT EXISTS recipes (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    time_minutes INT,
    image_url TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE recipes;

INSERT INTO recipes (title, time_minutes)
SELECT 'Kanilsnudar Ommu', 45
WHERE NOT EXISTS (
    SELECT 1 FROM recipes WHERE title = 'Kanilsnudar Ommu'
);

INSERT INTO recipes (title, time_minutes)
SELECT 'Italskt Lasagna', 90
WHERE NOT EXISTS (
    SELECT 1 FROM recipes WHERE title = 'Italskt Lasagna'
);

INSERT INTO recipes (title, time_minutes)
SELECT 'Grant Smoothie', 10
WHERE NOT EXISTS (
    SELECT 1 FROM recipes WHERE title = 'Grant Smoothie'
);*/

/* actual monkeys and bloons */

DROP TABLE IF EXISTS monkeys;
DROP TABLE IF EXISTS bloons;

CREATE TABLE IF NOT EXISTS monkeys (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    damage INT,
    pierce INT,
    attack_speed REAL,
    range INT,
    class TEXT,
    hero BOOLEAN,
    price INT,
    damage_type TEXT,
    desc TEXT,
    img TEXT
);

CREATE TABLE IF NOT EXISTS bloons (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    rbe INT,
    speed REAL,
    debut INT,
    child_of TEXT,
    parent_of TEXT,
    pop_res TEXT, /* resistance */
    img TEXT,
    quote TEXT,
    desc TEXT
);

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Dart Monkey', 1, 2, .95, 32, "Primary", 200, "/img/Monkeys/DartMonkey.webp", "Throws a single dart at nearby Bloons. Short range and low pierce but cheap.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Boomerang Monkey', 1, 4, 1.2, 43, "Primary", 315, "/img/Monkeys/BoomerangMonkey.webp", "Hurls a boomerang that follows a curved path. Good range and pierce.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Bomb Shooter', 1, 22, 1.5, 40, "Primary", 375, "/img/Monkeys/BombShooter.webp", "Launches a powerful bomb at the Bloons. Slow rate of fire but affects a radius around the explosion.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Tack Shooter', 1, 1, 1.12, 23, "Primary", 260, "/img/Monkeys/TackShooter.webp", "Shoots a short-range volley of sharp tacks in 8 directions.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Ice Monkey', 1, 40, 2.4, 20, "Primary", 400, "/img/Monkeys/IceMonkey.webp", "Pops and freezes nearby Bloons for a short time. Frozen Bloons are immune to sharp damage. Can't freeze White, Zebra or Lead Bloons.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Glue Gunner', 0, 1, 1, 46, "Primary", 225, "/img/Monkeys/GlueGunner.webp", "Shoots a blob of sticky glue that slows Bloons down by 50%.";


INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Sniper Monkey', 2, 1, 1.59, 999, "Military", 350, "/img/Monkeys/SniperMonkey.webp", "Can shoot Bloons it can see anywhere on the screen with a long-range rifle, and pops 2 layers off Bloons hit by it.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Monkey Sub', 1, 2, 0.75, 42, "Military", 325, "/img/Monkeys/MonkeySub.webp", "Shoots homing torpe-darts at nearby Bloons. Must be placed in water.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Monkey Buccaneer', 1, 4, 1, 60, "Military", 400, "/img/Monkeys/MonkeyBuccaneer.webp", "Shoots a single, heavy dart from both sides of the ship. Must be placed in water.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Monkey Ace', 1, 5, 1.68, 22, "Military", 800, "/img/Monkeys/MonkeyAce.webp", "Flies above the ground shooting volleys of high-pierce darts.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Heli Pilot', 1, 3, 0.57, 22, "Military", 1600, "/img/Monkeys/HeliPilot.webp", "Hovers wherever you direct it. Shoots from twin heavy dart guns.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Mortar Monkey', 2, 25, 2.0, 999, "Military", 750, "/img/Monkeys/MortarMonkey.webp", "Launches an exploding mortar shell to a fixed location anywhere on the screen.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Dartling Gunner', 1, 1, 0.2, 999, "Military", 850, "/img/Monkeys/DartlingGunner.webp", "Uses a dart-shooting machine-gun. Aims wherever you last tapped on the screen.";


INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Wizard Monkey', 2, 3, 1.1, 40, "Magic", 250, "/img/Monkeys/WizardMonkey.webp", "Hurls magical bolts of energy at the Bloons. Can upgrade to a variety of powerful spells.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Super Monkey', 1, 1, 0.045, 50, "Magic", 2500, "/img/Monkeys/SuperMonkey.webp", "Throws hundreds of darts at hypersonic speed with a huge attack range.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Ninja Monkey', 1, 2, 0.62, 40, "Magic", 400, "/img/Monkeys/NinjaMonkey.webp", "Stealthy and fast Monkey that throws bladed shurikens to pop the Bloons. Can target Camo Bloons.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Alchemist', 1, 15, 2.0, 45, "Magic", 550, "/img/Monkeys/Alchemist.webp", "Harnessing powers of science and magic, splashes Bloons with acid, also brews various potions with different effects.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Druid', 1, 1, 1.1, 35, "Magic", 400, "/img/Monkeys/Druid.webp", "Creates a blast of thorns for each attack. Upgrades can call forth powers of the Jungle, Storm, or Wrath.";


INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Banana Farm', 0, 0, 0.0, 40, "Support", 1250, "/img/Monkeys/BananaFarm.webp", "Generates Bananas each round that convert into game money to spend on more stuff.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Spike Factory', 1, 5, 1.75, 34, "Support", 1000, "/img/Monkeys/SpikeFactory.webp", "Automatically generates piles of Road Spikes on the nearby track. Excellent last line of defense.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Monkey Village', 0, 0, 0.0, 40, "Support", 1200, "/img/Monkeys/MonkeyVillage.webp", "Hub of Monkey industry, has a number of different benefits to aid all of your Monkeys. Increases range of all monkeys in its radius by 10%.";

INSERT INTO monkeys (name, damage, pierce, attack_speed, range, class, price, img, desc)
SELECT 'Engineer Monkey', 1, 3, 0.7, 40, "Support", 350, "/img/Monkeys/EngineerMonkey.webp", "Holds a trusty nail-gun to pop Bloons. Can upgrade to create its own nail-shooting sentry turrets.";


INSERT INTO bloons (name, rbe, speed, debut, child_of, pop_res, img, quote) /* ID 1 */
SELECT 'Red Bloon', 1, 1.0, 1, "1x2,", "None", "/img/Bloons/Red.webp", "Just for fun, there are some of each colour bloon in the next level. Enjoy popping those easy reds for a change.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 2 */
SELECT 'Blue Bloon', 2, 1.4, 3, "1x3,", "1x1,", "None", "/img/Bloons/Blue.webp", "Blue bloons move faster and have red bloons inside them.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 3 */
SELECT 'Green Bloon', 3, 1.8, 5, "1x4,","1x2,", "None", "/img/Bloons/Green.webp", "Green bloons move even faster and have blue bloons inside them!";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 4 */
SELECT 'Yellow Bloon', 4, 3.2, 11, "1x5,", "1x3,", "None", "/img/Bloons/Yellow.webp", "Good old Yellow Bloons. Quite fast, quite big, and quite dangerous without a good defense.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 5 */
SELECT 'Pink Bloon', 5, 3.5, 15, "1x6,1x7,", "1x4,", "None", "/img/Bloons/Pink.webp", "Pink bloons are bigger than yellows because you guessed it… they contain a yellow.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 6 */
SELECT 'Black Bloon', 11, 1.8, 20, "1x9,1x10,", "2x5,", "Explosions", "/img/Bloons/Black.webp", "Black Bloons are immune to explosions and contain 2 Pink Bloons!";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 7 */
SELECT 'White Bloon', 11, 2.0, 22, "1x10,", "2x5,", "Freezing", "/img/Bloons/White.webp", "White Bloons are small and immune to freezing.";

INSERT INTO bloons (name, rbe, speed, debut, parent_of, pop_res, img, quote) /* ID 8 */
SELECT 'Purple Bloon', 11, 3.0, 22, "2x5,", "Energy, Fire, Plasma", "/img/Bloons/Purple.webp", "Purple Bloons contain 2 Pink Bloons, are fast AND are immune to all energy, fire, and plasma type effects.";

INSERT INTO bloons (name, rbe, speed, debut, parent_of, pop_res, img, quote) /* ID 9 */
SELECT 'Lead Bloon', 23, 1.0, 28, "2x6,", "Sharp", "/img/Bloons/Lead.webp", "This area contains Lead Bloons. They can only be popped by certain Monkey types. Make sure you have Bomb Shooters or similar before attacking this area.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 10 */
SELECT 'Zebra Bloon', 23, 1.8, 26, "1x11,", "1x6,1x7,", "Explosions, Freezing", "/img/Bloons/Zebra.webp", "See those Zebra-striped Bloons? They combine the meanness of White Bloons and Black Bloons, and contain one of each just for fun.";

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of, pop_res, img, quote) /* ID 11 */
SELECT 'Rainbow Bloon', 47, 2.2, 35, "1x12,", "2x10,", "None", "/img/Bloons/Rainbow.webp", "At the end of the next round are 3 rainbow bloons. They contain 2 Zebra bloons, enjoy.";

INSERT INTO bloons (name, rbe, speed, debut, parent_of, pop_res, img, quote) /* ID 12 */
SELECT 'Ceramic Bloon', 104, 2.5, 38, "2x11,", "None", "/img/Bloons/Ceramic.webp", "Ceramic Bloons are made of clay, and take 10 hits to destroy. They have 2 Rainbow Bloons inside them.";