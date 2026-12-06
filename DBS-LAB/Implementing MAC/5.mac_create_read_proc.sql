# Create MAC Read Procedure — Enforces No Read Up
# Uses SQL SECURITY DEFINER so users cannot read the table directly, and filters rows so 
# -- ClassLevel <= ClearanceLevel

USE dbs_mac_lab;

DELIMITER $$

CREATE PROCEDURE MAC_ReadDocs()
SQL SECURITY DEFINER
BEGIN
    DECLARE v_user VARCHAR(50);
    DECLARE v_clearance INT;

    SET v_user = SUBSTRING_INDEX(USER(), '@', 1);

    SELECT ClearanceLevel INTO v_clearance
    FROM SubjectClearance
    WHERE Username = v_user;

    SELECT DocID, Title, Content, ClassLabel, ClassLevel, LastUpdatedBy
    FROM ExamDocs
    WHERE ClassLevel <= v_clearance;
END $$

DELIMITER ;