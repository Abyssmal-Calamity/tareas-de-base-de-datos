create schema if not EXISTS testing6;
set search_path to testing6;

DROP TABLE IF EXISTS booking CASCADE;
DROP TABLE IF EXISTS flight CASCADE;
DROP TABLE IF EXISTS agency CASCADE;
DROP TABLE IF EXISTS passenger CASCADE;

CREATE TABLE passenger (
    pid INTEGER PRIMARY KEY,
    pname VARCHAR(50) NOT NULL,
    pgender VARCHAR(15),
    pcity VARCHAR(50)
);

CREATE TABLE agency (
    aid INTEGER PRIMARY KEY,
    aname VARCHAR(50) NOT NULL,
    acity VARCHAR(50)
);

CREATE TABLE flight (
    fid INTEGER PRIMARY KEY,
    fdate DATE,
    time TIME,
    src VARCHAR(50),
    dest VARCHAR(50)
);

CREATE TABLE booking (
    pid INTEGER,
    aid INTEGER,
    fid INTEGER,
    fdate DATE,
    PRIMARY KEY (pid, aid, fid),
    CONSTRAINT fk_booking_passenger FOREIGN KEY (pid) REFERENCES passenger(pid) ON DELETE CASCADE,
    CONSTRAINT fk_booking_agency FOREIGN KEY (aid) REFERENCES agency(aid) ON DELETE CASCADE,
    CONSTRAINT fk_booking_flight FOREIGN KEY (fid) REFERENCES flight(fid) ON DELETE CASCADE
);

INSERT INTO passenger (pid, pname, pgender, pcity) VALUES
    (123, 'Carlos Rivera', 'Male', 'Madrid'),
    (124, 'Ana López', 'Female', 'Barcelona'),
    (126, 'María Gómez', 'Female', 'Madrid');
    (125, 'Luis Pérez', 'Male', 'Valencia'),
INSERT INTO agency (aid, aname, acity) VALUES
    (1, 'Jet', 'Madrid'),
    (2, 'TravelMundo', 'Barcelona'),
    (3, 'GlobalTours', 'Madrid');
INSERT INTO flight (fid, fdate, time, src, dest) VALUES
    (101, '2020-12-01', '16:00:00', 'Madrid', 'New Delhi'),
    (102, '2020-12-02', '16:00:00', 'Paris', 'New Delhi'),
    (103, '2020-12-05', '10:00:00', 'Chennai', 'New Delhi'),
    (104, '2020-12-10', '14:30:00', 'London', 'Chennai');
INSERT INTO booking (pid, aid, fid, fdate) VALUES
    (123, 1, 101, '2020-12-01'),
    (124, 2, 102, '2020-12-02'),
    (126, 3, 104, '2020-12-10');

-- 1
select * from flight where src = 'Chennai' AND dest = 'New Delhi';
-- 2
SELECT DISTINCT b.fid
FROM booking b JOIN flight  f ON f.fid = b.fid
WHERE b.pid = 123 AND f.dest = 'Chennai';
-- 3
SELECT DISTINCT a.aname FROM agency a JOIN passenger p ON a.acity = p.pcity WHERE p.pid = 123;
-- 4
SELECT * FROM flight WHERE fdate = DATE '2020-12-01' AND time = '16:00'
UNION
SELECT * FROM flight WHERE fdate = DATE '2020-12-02' AND time = '16:00';
-- 5
SELECT aname FROM agency EXCEPT SELECT a.aname FROM agency a
JOIN booking b ON b.aid = a.aid WHERE b.pid = 123;
