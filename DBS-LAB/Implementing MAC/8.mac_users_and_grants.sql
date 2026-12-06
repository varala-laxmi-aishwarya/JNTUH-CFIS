-- Create Users (If Fresh Instance) & Grant MAC Procedure Rights
-- Users receive only EXECUTE permissions on the MAC procedures—no direct SELECT, INSERT, UPDATE, or DELETE privileges on ExamDocs or SubjectClearance

CREATE USER IF NOT EXISTS 'Anil'@'localhost'   IDENTIFIED BY 'Anil@123';
CREATE USER IF NOT EXISTS 'Babu'@'localhost'   IDENTIFIED BY 'Babu@123';
CREATE USER IF NOT EXISTS 'Chetan'@'localhost' IDENTIFIED BY 'Chetan@123';
CREATE USER IF NOT EXISTS 'Dinesh'@'localhost' IDENTIFIED BY 'Dinesh@123';

GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_ReadDocs TO 'Anil'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_WriteDoc TO 'Anil'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_mac_lab.Trojan_LeakAttempt TO 'Anil'@'localhost';

GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_ReadDocs TO 'Babu'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_WriteDoc TO 'Babu'@'localhost';

GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_ReadDocs TO 'Chetan'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_WriteDoc TO 'Chetan'@'localhost';

GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_ReadDocs TO 'Dinesh'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_mac_lab.MAC_WriteDoc TO 'Dinesh'@'localhost';

FLUSH PRIVILEGES;