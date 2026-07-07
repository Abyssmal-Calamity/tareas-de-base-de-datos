-- pre ejercicos
create schema if not EXISTS testing5;
set search_path to testing5;

DROP TABLE IF EXISTS Reserves CASCADE;
DROP TABLE IF EXISTS Boats CASCADE;
DROP TABLE IF EXISTS Sailors CASCADE;

CREATE TABLE Sailors (
    sid INTEGER PRIMARY KEY,
    sname VARCHAR(50) NOT NULL,
    rating INTEGER,
    age NUMERIC(4, 1)
);
CREATE TABLE Boats (
    bid INTEGER PRIMARY KEY,
    bname VARCHAR(50) NOT NULL,
    color VARCHAR(20)
);
CREATE TABLE Reserves (
    sid INTEGER,
    bid INTEGER,
    day DATE,
    PRIMARY KEY (sid, bid, day),
    CONSTRAINT fk_reserves_sailors FOREIGN KEY (sid) REFERENCES Sailors(sid) ON DELETE CASCADE,
    CONSTRAINT fk_reserves_boats FOREIGN KEY (bid) REFERENCES Boats(bid) ON DELETE CASCADE
);
INSERT INTO Sailors (sid, sname, rating, age) VALUES
    (22, 'Albert', 7, 45.0),
    (31, 'Lubber', 8, 55.5),
    (32, 'Bob', 8, 25.5),
    (58, 'Rusty', 10, 35.0),
    (71, 'Zorba', 10, 16.0),
    (85, 'Art', 3, 25.5),
    (95, 'Bob', 3, 63.5);
INSERT INTO Boats (bid, bname, color) VALUES
    (101, 'Interlake', 'blue'),
    (102, 'BigBoat', 'red'),
    (103, 'Clipper', 'green'),
    (104, 'Marine', 'red');
INSERT INTO Reserves (sid, bid, day) VALUES
    (22, 101, '2023-10-10'),
    (22, 102, '2023-10-10'),
    (32, 103, '2023-10-05'),
    (58, 101, '2023-10-01'),
    (58, 102, '2023-10-02'),
    (58, 103, '2023-10-03'),
    (58, 104, '2023-10-04'),
    (85, 102, '2023-10-06');

-- 1.1
SELECT DISTINCT b.color
FROM Sailors s
JOIN Reserves r ON r.sid = s.sid
JOIN Boats    b ON b.bid = r.bid
WHERE s.sname = 'Albert';
-- 1.2
SELECT sid FROM Sailors  WHERE rating >= 8
UNION
SELECT sid FROM Reserves WHERE bid = 103;

-- 2.1
SELECT DISTINCT s.sname
FROM Sailors s
LEFT JOIN Reserves r ON r.sid = s.sid
LEFT JOIN Boats    b ON b.bid = r.bid AND b.color = 'red'
WHERE b.bid IS NULL;
-- 2.2
SELECT sid FROM Sailors WHERE age > 20
EXCEPT
SELECT r.sid FROM Reserves r
JOIN Boats b ON b.bid = r.bid
WHERE b.color = 'red';

-- 3.1
SELECT DISTINCT s.sname
FROM Sailors s
JOIN Reserves r1 ON r1.sid = s.sid
JOIN Reserves r2 ON r2.sid = s.sid AND r2.bid <> r1.bid;
-- 3.2
SELECT s.sid
FROM Sailors s
WHERE s.rating > (SELECT MIN(rating) FROM Sailors WHERE sname = 'Bob');
-- 3.3
SELECT s.sid
FROM Sailors s
WHERE s.rating > ALL (SELECT rating FROM Sailors WHERE sname = 'Bob');

-- 4.1
SELECT s.sname
FROM Sailors s
WHERE NOT EXISTS (
    SELECT 1 FROM Boats b
    WHERE NOT EXISTS (
        SELECT 1 FROM Reserves r
        WHERE r.sid = s.sid AND r.bid = b.bid
    )
);
-- 4.2
SELECT s.sname
FROM Sailors s
WHERE NOT EXISTS (
    SELECT 1 FROM Boats b
    WHERE b.bname = 'BigBoat'
    AND NOT EXISTS (
        SELECT 1 FROM Reserves r
        WHERE r.sid = s.sid AND r.bid = b.bid
    )
);
-- 4.3
SELECT s.sname
FROM Sailors s
WHERE NOT EXISTS (
    SELECT 1
    FROM Sailors s2
    JOIN Reserves r2 ON r2.sid = s2.sid
    WHERE s2.rating < s.rating
    AND NOT EXISTS (
        SELECT 1 FROM Reserves r
        WHERE r.sid = s.sid AND r.bid = r2.bid
    )
);
-- 4.3-2
SELECT s.sname
FROM Sailors s
GROUP BY s.sid, s.sname, s.rating
HAVING
    (
        SELECT COUNT(DISTINCT r2.bid)
        FROM Sailors s2
        JOIN Reserves r2 ON s2.sid = r2.sid
        WHERE s2.rating < s.rating
    ) 
    = 
    (
        SELECT COUNT(DISTINCT r1.bid)
        FROM Reserves r1
        WHERE r1.sid = s.sid
        AND r1.bid IN (
            SELECT r3.bid
            FROM Sailors s3
            JOIN Reserves r3 ON s3.sid = r3.sid
            WHERE s3.rating < s.rating
        )
    );

-- 5.1
SELECT s.sid
from Sailors.s
WHERE NOT EXISTS(
    SELECT 1 FROM Sailors s1 WHERE s2.age > s.age
);
-- 5.2
SELECT s.sname, s.age
FROM Sailors s
WHERE NOT EXISTS (
    SELECT 1 FROM Sailors s2 WHERE s2.age > s.age
);
