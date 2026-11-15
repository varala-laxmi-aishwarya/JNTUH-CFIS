USE university_database;

-- Time Slot Table
CREATE TABLE time_slot (
    time_slot_id VARCHAR(10),
    day VARCHAR(10),
    start_time TIME,
    end_time TIME,
    PRIMARY KEY (time_slot_id, day, start_time)
);

-- Time Slot Inserts
INSERT INTO time_slot VALUES ('A', 'M', '08:00:00', '08:50:00');
INSERT INTO time_slot VALUES ('B', 'T', '09:00:00', '09:50:00');

select * from time_slot;