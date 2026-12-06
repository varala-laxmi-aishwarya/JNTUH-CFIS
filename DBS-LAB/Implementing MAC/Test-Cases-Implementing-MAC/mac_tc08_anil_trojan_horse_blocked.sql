-- ============================================================================
-- Test Case MAC-08: Anil (TOP SECRET = 4) invokes Trojan_LeakAttempt()
-- Purpose: Simulates a Trojan Horse attempting to copy TOP SECRET (Level 4)
--          exam paper content into UNCLASSIFIED (Level 1) DocID 1. Blocked by
--          the MAC *-Property (No Write Down) flow-control check.
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
CALL Trojan_LeakAttempt();

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   --------------
   Anil@localhost

2. Action Output (CALL Trojan_LeakAttempt()):
   Error Code: 1644. TROJAN BLOCKED BY MAC (*-Property): Information flow from HIGH to LOW denied!
   (DocID 1 remains UNCLASSIFIED and untouched.)
*/