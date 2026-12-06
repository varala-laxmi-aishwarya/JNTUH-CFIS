-- ============================================================================
-- Test Case MAC-06: Dinesh (UNCLASSIFIED = 1) writes to DocID 2
--                   (CONFIDENTIAL = 2) via MAC_WriteDoc()
-- Purpose: Demonstrates Bell-LaPadula Write Up (1 <= 2). Writing upward to a
--          higher sensitivity level does not leak lower-level data downward,
--          though Dinesh still cannot read DocID 2 back (No Read Up).
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_WriteDoc(2, 'Hall-A Seating + Extra Desks Requested by Dinesh');

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   ----------------
   Dinesh@localhost

2. Result Grid 2 (CALL MAC_WriteDoc(2, ...)):
   StatusMsg
   ----------------------------------------
   SUCCESS: DocID 2 updated by Dinesh

3. Action Output:
   CALL MAC_WriteDoc(...) -> 1 row(s) affected, 1 row(s) returned
*/