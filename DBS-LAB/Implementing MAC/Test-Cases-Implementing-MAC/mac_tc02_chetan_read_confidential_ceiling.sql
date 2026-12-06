-- ============================================================================
-- Test Case MAC-02: Chetan (CONFIDENTIAL = 2) reads documents via MAC_ReadDocs()
-- Purpose: Enforces No Read Up (ClassLevel <= 2). Chetan can read UNCLASSIFIED
--          (1) and CONFIDENTIAL (2) records, while SECRET (3) and TOP SECRET (4)
--          documents remain hidden.
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_ReadDocs();

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   ----------------
   Chetan@localhost

2. Result Grid 2 (CALL MAC_ReadDocs()):
   DocID | Title           | Content                           | ClassLabel   | ClassLevel | LastUpdatedBy
   ------+-----------------+-----------------------------------+--------------+------------+--------------
   1     | Exam Timetable  | DBMS Exam Date: 15-Dec-2026       | UNCLASSIFIED | 1          | root
   2     | Hall Allocation | Hall-A Invigilator & Seating List | CONFIDENTIAL | 2          | root

3. Action Output:
   SELECT CURRENT_USER() -> 1 row(s) returned
   CALL MAC_ReadDocs()   -> 2 row(s) returned
*/