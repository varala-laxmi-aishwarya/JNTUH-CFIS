-- ============================================================================
-- Test Case MAC-01: Dinesh (UNCLASSIFIED = 1) reads documents via MAC_ReadDocs()
-- Purpose: Enforces Bell-LaPadula Simple Security (No Read Up: ClassLevel <= 1).
--          Dinesh can view only UNCLASSIFIED (Level 1) records and cannot read
--          CONFIDENTIAL (2), SECRET (3), or TOP SECRET (4) documents.
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_ReadDocs();

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   ----------------
   Dinesh@localhost

2. Result Grid 2 (CALL MAC_ReadDocs()):
   DocID | Title          | Content                     | ClassLabel   | ClassLevel | LastUpdatedBy
   ------+----------------+-----------------------------+--------------+------------+--------------
   1     | Exam Timetable | DBMS Exam Date: 15-Dec-2026 | UNCLASSIFIED | 1          | root

3. Action Output:
   SELECT CURRENT_USER() -> 1 row(s) returned
   CALL MAC_ReadDocs()   -> 1 row(s) returned
*/