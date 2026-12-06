# Create the Subject Clearance Table
# define the mandatory security clearance level (1 to 4) for each user:

USE dbs_mac_lab;

CREATE TABLE SubjectClearance (
    Username       VARCHAR(50) PRIMARY KEY,
    ClearanceLabel VARCHAR(20) NOT NULL,
    ClearanceLevel INT NOT NULL
);