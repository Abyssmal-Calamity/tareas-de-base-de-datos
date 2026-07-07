CREATE SCHEMA IF NOT EXISTS testing7;
SET search_path TO testing7;

CREATE TABLE sailors (sid INT PRIMARY KEY, sname VARCHAR(50), rating INT, age INT);
CREATE TABLE boats (bid INT PRIMARY KEY, bname VARCHAR(50), color VARCHAR(20));
CREATE TABLE reserves (sid INT, bid INT, rdate DATE, PRIMARY KEY(sid, bid, rdate));

CREATE TABLE suppliers (sid INT PRIMARY KEY, sname VARCHAR(50), address VARCHAR(100));
CREATE TABLE parts (pid INT PRIMARY KEY, pname VARCHAR(50), color VARCHAR(20));
CREATE TABLE catalog (sid INT, pid INT, cost NUMERIC, PRIMARY KEY(sid, pid));

CREATE TABLE employees (number INT PRIMARY KEY, name VARCHAR(50), age INT, salary NUMERIC);
CREATE TABLE supervises (boss INT, employee INT, PRIMARY KEY(boss, employee));

CREATE TABLE clients (cid INT PRIMARY KEY, name VARCHAR(50), phone VARCHAR(20));
CREATE TABLE staff (sid INT PRIMARY KEY, name VARCHAR(50));
CREATE TABLE appointments (cid INT, adate DATE, atime TIME, service VARCHAR(50), sid INT, PRIMARY KEY(cid, adate, atime));

INSERT INTO sailors VALUES (1, 'Albert', 9, 22), (2, 'Bob', 8, 25);
INSERT INTO boats VALUES (103, 'BigBoat', 'red'), (104, 'SmallBoat', 'green');
INSERT INTO reserves VALUES (1, 103, '2026-01-01'), (2, 104, '2026-01-02');

INSERT INTO suppliers VALUES (10, 'SupplierA', '21 George Street'), (20, 'SupplierB', 'Main St');
INSERT INTO parts VALUES (100, 'PartX', 'red'), (200, 'PartY', 'green');
INSERT INTO catalog VALUES (10, 100, 50.0), (10, 200, 60.0), (20, 100, 45.0);

INSERT INTO employees VALUES (1, 'Alice Boss', 45, 200.0), (2, 'Bob Employee', 28, 150.0);
INSERT INTO supervises VALUES (1, 2);

INSERT INTO clients VALUES (1, 'ClientOne', '555-1234');
INSERT INTO staff VALUES (1, 'Giuliano');
INSERT INTO appointments VALUES (1, '2026-02-14', '10:00:00', 'haircut', 1);

-- 1
SELECT sid FROM sailors WHERE rating > 7;

-- 2
SELECT sname FROM sailors WHERE age BETWEEN 18 AND 25;

-- 3
SELECT DISTINCT s.sname
FROM sailors s
JOIN reserves r ON r.sid = s.sid
JOIN boats    b ON b.bid = r.bid
WHERE b.color = 'red';

-- 4
SELECT DISTINCT s1.sid
FROM sailors s1 JOIN sailors s2 ON s1.rating > s2.rating
WHERE s2.sname = 'Bob';

-- 5
SELECT sid FROM sailors
WHERE rating = (SELECT MAX(rating) FROM sailors);

-- 6
SELECT pname FROM parts WHERE color = 'red';

-- 7
SELECT DISTINCT c.cost
FROM catalog c JOIN parts p ON p.pid = c.pid
WHERE p.color IN ('red','green');

-- 8
SELECT DISTINCT c.sid
FROM catalog c JOIN parts p ON p.pid = c.pid
WHERE p.color IN ('red','green');

-- 9
SELECT DISTINCT s.sname
FROM suppliers s
JOIN catalog c ON c.sid = s.sid
JOIN parts   p ON p.pid = c.pid
WHERE p.color IN ('red','green');

-- 10
SELECT DISTINCT s.sname
FROM suppliers s
JOIN catalog c ON c.sid = s.sid
JOIN parts   p ON p.pid = c.pid
WHERE p.color = 'red' AND c.cost < 100;

-- 11
SELECT s.sname
FROM suppliers s JOIN catalog c ON c.sid=s.sid JOIN parts p ON p.pid=c.pid
WHERE p.color='red' AND c.cost<100
INTERSECT
SELECT s.sname
FROM suppliers s JOIN catalog c ON c.sid=s.sid JOIN parts p ON p.pid=c.pid
WHERE p.color='green' AND c.cost<100;

-- 12
SELECT c.sid FROM catalog c JOIN parts p ON p.pid=c.pid
WHERE p.color='red' AND c.cost<100
INTERSECT
SELECT c.sid FROM catalog c JOIN parts p ON p.pid=c.pid
WHERE p.color='green' AND c.cost<100;

-- 13
SELECT sid FROM suppliers EXCEPT SELECT sid FROM catalog;

-- 14
SELECT c.sid, p.pid
FROM (SELECT DISTINCT sid FROM catalog) c CROSS JOIN parts p
EXCEPT
SELECT sid, pid FROM catalog;

-- 15
SELECT name FROM employees WHERE salary > 1000 AND age < 30;

-- 16
SELECT DISTINCT b.name
FROM employees b JOIN supervises sv ON sv.boss = b.number;

-- 17
SELECT number FROM employees
EXCEPT
SELECT boss FROM supervises;

-- 18
SELECT DISTINCT c.name, c.phone
FROM clients c JOIN appointments a ON a.cid = c.cid
WHERE a.service = 'haircut';

-- 19
SELECT cid FROM clients EXCEPT SELECT cid FROM appointments;

-- 20
SELECT DISTINCT c.name AS cliente, s.name AS atendido_por
FROM clients c
JOIN appointments a ON a.cid = c.cid
JOIN staff        s ON s.sid = a.sid;
