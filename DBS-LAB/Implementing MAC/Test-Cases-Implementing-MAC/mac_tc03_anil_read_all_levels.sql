-- ============================================================================
-- Test Case MAC-03: Anil (TOP SECRET = 4) reads documents via MAC_ReadDocs()
-- Purpose: Verifies top-level clearance (ClassLevel <= 4). Anil can read all
--          four classification tiers (UNCLASSIFIED, CONFIDENTIAL, SECRET,
--          TOP SECRET).
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_ReadDocs();

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   --------------
   Anil@localhost

2. Result Grid 2 (CALL MAC_ReadDocs()):
   DocID | Title               | Content                               | ClassLabel   | ClassLevel | LastUpdatedBy
   ------+---------------------+---------------------------------------+--------------+------------+--------------
   1     | Exam Timetable      | DBMS Exam Date: 15-Dec-2026           | UNCLASSIFIED | 1          | root
   2     | Hall Allocation     | Hall-A Invigilator & Seating List     | CONFIDENTIAL | 2          | root
   3     | Answer Key          | DBMS Evaluation Scheme & Answer Key   | SECRET       | 3          | root
   4     | Question Paper SetA | Set-A Final Question Paper            | TOP SECRET   | 4          | root

3. Action Output:
   SELECT CURRENT_USER() -> 1 row(s) returned
   CALL MAC_ReadDocs()   -> 4 row(s) returned
*/