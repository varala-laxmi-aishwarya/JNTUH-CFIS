USE university_database;

-- Advisor Table
CREATE TABLE advisor (
    s_id VARCHAR(10),
    i_id VARCHAR(10),
    PRIMARY KEY (s_id),
    FOREIGN KEY (s_id) REFERENCES student(ID) ON DELETE CASCADE,
    FOREIGN KEY (i_id) REFERENCES instructor(ID) ON DELETE SET NULL
);

-- Advisor Inserts
INSERT INTO advisor VALUES ('00128', '10101');
INSERT INTO advisor VALUES ('00199', '12121');

select * from advisor;