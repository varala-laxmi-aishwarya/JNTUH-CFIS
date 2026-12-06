# Create MAC Write Procedure — Enforces No Write Down
# Blocks high-clearance subjects from writing to lower-classification objects 
# -- ClearanceLevel > ClassLevel

USE dbs_mac_lab;

DELIMITER $$

CREATE PROCEDURE MAC_WriteDoc(
    IN p_doc_id INT,
    IN p_new_content VARCHAR(200)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE v_user VARCHAR(50);
    DECLARE v_clearance INT;
    DECLARE v_doc_level INT;

    SET v_user = SUBSTRING_INDEX(USER(), '@', 1);

    SELECT ClearanceLevel INTO v_clearance
    FROM SubjectClearance
    WHERE Username = v_user;

    SELECT ClassLevel INTO v_doc_level
    FROM ExamDocs
    WHERE DocID = p_doc_id;

    IF v_clearance > v_doc_level THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'MAC VIOLATION (No Write Down): Cannot write to a lower classification level!';
    ELSE
        UPDATE ExamDocs
        SET Content = p_new_content, LastUpdatedBy = v_user
        WHERE DocID = p_doc_id;

        SELECT CONCAT('SUCCESS: DocID ', p_doc_id, ' updated by ', v_user) AS StatusMsg;
    END IF;
END $$

DELIMITER ;