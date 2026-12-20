# SkillSwap — Phase 09 Test Results

## Current status
**Pending execution.** These are prepared test cases, not verified results. Fill in actual results after running them in `skillswap_db`.

## Results table

| Test ID | Expected result | Actual result | Status | Screenshot |
|---|---|---|---|---|
| TC-01 | Valid user insert succeeds | Not run | Pending | TC-01_Valid_User_Insert.png |
| TC-02 | Duplicate email rejected | Not run | Pending | TC-02_Duplicate_Email.png |
| TC-03 | Invalid role rejected | Not run | Pending | TC-03_Invalid_Role.png |
| TC-04 | Invalid category FK rejected | Not run | Pending | TC-04_Invalid_Category_FK.png |
| TC-05 | Duplicate teaching-skill pair rejected | Not run | Pending | TC-05_Duplicate_Teaching_Skill.png |
| TC-06 | Invalid proficiency rejected | Not run | Pending | TC-06_Invalid_Proficiency.png |
| TC-07 | Self-request rejected | Not run | Pending | TC-07_Self_Request.png |
| TC-08 | Receiver notification created | Not run | Pending | TC-08_New_Request_Trigger.png |
| TC-09 | Sender status notification created | Not run | Pending | TC-09_Status_Change_Trigger.png |
| TC-10 | Both participants notified on completion | Not run | Pending | TC-10_Session_Completion_Trigger.png |
| TC-11 | Invalid session time rejected | Not run | Pending | TC-11_Invalid_Session_Time.png |
| TC-12 | Invalid review rating rejected | Not run | Pending | TC-12_Invalid_Review_Rating.png |
| TC-13 | Duplicate review rejected | Not run | Pending | TC-13_Duplicate_Review.png |
| TC-14 | Invalid availability time rejected | Not run | Pending | TC-14_Invalid_Availability_Time.png |
| TC-15 | Invalid report status rejected | Not run | Pending | TC-15_Invalid_Report_Status.png |

## Defects found and fixed
No defects recorded yet. Complete this section after testing.

| Defect ID | Test ID | Problem | Fix | Retest result |
|---|---|---|---|---|
| — | — | None recorded yet | — | — |

## Recording rules
- A successful valid operation is PASS.
- The expected constraint error for a negative test is PASS.
- For trigger tests, verify the notification rows before ROLLBACK.
- If actual output differs from expected output, mark FAIL, investigate, document the fix, and retest.
