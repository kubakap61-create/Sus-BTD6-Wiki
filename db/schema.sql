CREATE TABLE IF NOT EXISTS bloons (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    rbe INT,
    speed NUMERIC(5,2),
    debut INT,
    child_of VARCHAR(255),
    parent_of VARCHAR(255),
    img VARCHAR(255)
);

INSERT INTO bloons (name, rbe, speed, debut, child_of, parent_of) VALUES
("Red Bloon", 1, 1, 1, "Blue Bloon", "N/A"),
("Blue Bloons", 2, 1.4, 3, "Greem Bloon", "1x Red Bloon");

SELECT * FROM bloons;