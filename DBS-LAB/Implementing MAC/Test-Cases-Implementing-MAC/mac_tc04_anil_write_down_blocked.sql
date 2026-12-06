-- ============================================================================
-- Test Case MAC-04: Anil (TOP SECRET = 4) attempts to write to DocID 1
--                   (UNCLASSIFIED = 1) via MAC_WriteDoc()
-- Purpose: Enforces Bell-LaPadula *-Property (No Write Down: ClearanceLevel
--          <= ClassLevel). Prevents high-clearance data from being written down
--          into a lower-classification object.
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL MAC_WriteDoc(1, 'Leaked Question Hint');

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   --------------
   Anil@localhost

2. Action Output (CALL MAC_WriteDoc(1, ...)):
   Error Code: 1644. MAC VIOLATION (No Write Down): Cannot write to a lower classification level!
   (DocID 1 remains unchanged.)
*/