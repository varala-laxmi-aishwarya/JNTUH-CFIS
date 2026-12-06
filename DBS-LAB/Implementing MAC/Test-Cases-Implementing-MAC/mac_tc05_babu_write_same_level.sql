-- ============================================================================
-- Test Case MAC-05: Babu (SECRET = 3) writes to DocID 3 (SECRET = 3) via
--                   MAC_WriteDoc()
-- Purpose: Verifies write access when subject clearance equals object
--          classification level (3 <= 3).
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_WriteDoc(3, 'Updated Answer Key v2 - Verified by Babu');

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   --------------
   Babu@localhost

2. Result Grid 2 (CALL MAC_WriteDoc(3, ...)):
   StatusMsg
   ------------------------------------
   SUCCESS: DocID 3 updated by Babu

3. Action Output:
   CALL MAC_WriteDoc(...) -> 1 row(s) affected, 1 row(s) returned
*/