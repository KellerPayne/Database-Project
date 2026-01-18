-- Procedure that displays the same information as Phase3_Task1
CREATE OR REPLACE PROCEDURE Phase3_Task2 (p_nurseID IN Nurse.ID) IS    -- use CREATE OR REPLACE to create or overwrite preexisting procedure
    n_nurseName     Nurse.Name;    -- n_nurseName is set as Nurse.Name
    n_countSupervised       NUMBER;     -- n_countSupervised is set as a number
    n_totalSalary       NUMBER;     -- n_totalSalary is also set as a number
    CURSOR c_supervised IS      -- cursor that selects all nurses that are supervised by the nurseID that is passed as an argument
        SELECT n.ID,        -- selects n.ID
            n.Name,         -- selects n.Name
            (SELECT COUNT(*) FROM Bed b WHERE b.NurseID = n.ID) as bedsMonitored -- further counts all beds that have a nurseID equal to n.ID in Bed table
        FROM Nurse n        -- selection happens from Nurse table (shortened to n)
        WHERE n.SupervisorID = p_nurseID        -- Where the SupervisorID of n (Nurse) is equal to the nurseID parameter (p) passed in
        ORDER BY n.ID;      -- orders results by ID
BEGIN       -- start of executable part of procedure
    -- checks to see if the nurse exists and stores it in n_nurseName if they do
    SELECT Name INTO n_nurseName
    FROM Nurse
    WHERE ID = p_nurseID;
EXCEPTION   -- what happens if the nurse does not exist
    WHEN NO_DATA_FOUND THEN     -- if nurse ID is not found in the nurse table
        DBMS_OUTPUT.PUT_LINE('No nurse has given ID!');     -- print out the error
        RETURN;     -- return without doing anything
    SELECT COUNT(*) INTO n_countSupervised  -- check to see if nurse supervises anyone
    FROM Nurse      -- counts from the nurse table
    WHERE SupervisorID = p_nurseID;     -- only count nurses that have supervisorID that is the same as the NurseID parameter
    IF n_countSupervisor = 0 THEN       -- if the count is 0
        DBMS_OUTPUT.PUT_LINE(n_nurseName);      -- prints the nurse's name
        DBMS_OUTPUT.PUT_LINE(`This nurse is not a supervisor!`);    -- prints that they are not a supervisor
        RETURN;     -- returns without doing anything else
    END IF;     -- end the if statement
    SELECT SUM(Salary) INTO n_totalSalary       -- calcualtes the total salary of nurses passed in nurseID parameter supervises
    FROM Nurse      -- from the nurse table
    WHERE SupervisorID = p_nurseID;     -- only considers nurses that have a SupervisorID equal to the NurseID parameter
    -- formatted output similar to yours
    DBMS_OUTPUT.PUT_LINE('Supervisor Report for: ' || n_nurseName);
    DBMS_OUTPUT.PUT_LINE('---------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Number of Nurses Supervised: ' || n_countSupervised);
    DBMS_OUTPUT.PUT_LINE('Total Salary of Nurses Supervised: ' || n_totalSalary);
    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('Nurse ID      Name        Number of Beds');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------');
    -- opens the cursor and iterates through each row for each supervised nurse, before printing information in an aligned table.
    FOR c in c_supervised LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(c.ID, 10) ||
            RPAD(c.Name, 25) ||
            c.bedsMonitored
        );
    END LOOP;   -- ends the cursor loop
END;    -- end of procedure
/