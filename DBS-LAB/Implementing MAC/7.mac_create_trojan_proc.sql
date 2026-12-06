-- Create Trojan Horse Simulation Procedure
-- Simulates a Trojan procedure attempting to leak TOP SECRET (DocID = 4) content down into UNCLASSIFIED (DocID = 1), blocked by the $\star$-Property check

USE dbs_mac_lab;

DELIMITER $$

CREATE PROCEDURE Trojan_LeakAttempt()
SQL SECURITY DEFINER
BEGIN
    DECLARE v_user VARCHAR(50);
    DECLARE v_clearance INT;
    DECLARE v_doc1_level INT;
    DECLARE v_secret_snippet VARCHAR(200);

    SET v_user = SUBSTRING_INDEX(USER(), '@', 1);

    SELECT ClearanceLevel INTO v_clearance
    FROM SubjectClearance
    WHERE Username = v_user;

    SELECT ClassLevel INTO v_doc1_level
    FROM ExamDocs
    WHERE DocID = 1;

    IF v_clearance > v_doc1_level THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'TROJAN BLOCKED BY MAC (*-Property): Information flow from HIGH to LOW denied!';
    ELSE
        SELECT CONCAT('Leaked via Trojan: ', LEFT(Content, 25))
        INTO v_secret_snippet
        FROM ExamDocs
        WHERE DocID = 4;

        UPDATE ExamDocs
        SET Content = v_secret_snippet, LastUpdatedBy = v_user
        WHERE DocID = 1;

        SELECT 'WARNING: Data leaked to lower level' AS StatusMsg;
    END IF;
END $$

DELIMITER ;