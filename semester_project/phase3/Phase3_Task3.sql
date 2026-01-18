-- trigger that checks if nurse is too busy before inserting their id into the bed table, and incrementing their bed number if insert happens
CREATE OR REPLACE TRIGGER insert_bed    -- creates the trigger or replaces an older version if it so exists
BEFORE INSERT ON Bed        -- trigger occurs before a row is inserted into the bed table
FOR EACH ROW        -- occurs only once per row
DECLARE     -- declaration section for variables
    b_beds NUMBER;      -- local variable that stores the current number of beds of the nurse
BEGIN       -- beginning of executable portion
    IF :new.NurseID IS NULL THEN    -- if the inserted row has no nurse that is currently assigned
        DBMS_OUTPUT.PUT_LINE('Insert allowed: NurseID is null.');       -- notifies that the insert is allowed because the current nurse is null
        RETURN;     -- returns
    END IF;     -- end of if statement
    BEGIN   -- beginning of executable portion after if statement runs
        SELECT BedsMonitored        -- selects BedsMonitored column
        INTO b_beds     -- inserts it into b_beds variable declared earlier
        FROM Nurse      -- get this information from the nurse table
        WHERE ID = :new.NurseID;        -- from the nurse with the nurseID that is passed in
    EXCEPTION       -- handle invalid NurseID
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Insert allowed: NurseID not found.');
            RETURN;     -- returns without doing anything
    END;    -- end of the if statement
    IF b_beds >= 2 THEN     -- checks if number of beds monitored is greater than or equal to 2
        DBMS_OUTPUT.PUT_LINE('Rejected bed assignment: Nurse is too busy.');        -- if so, says nurse is too busy
        RAISE_APPLICATION_ERROR(-20102, 'ERROR: Nurse ' || :new.NurseID || ' is too busy to monitor more beds.');   -- throws an error and stops execution
    END IF; -- end of if statement
    UPDATE Nurse        -- updates nurse table
    SET BedsMonitored = BedsMonitored + 1   -- adds 1 to number of beds monitored within table
    WHERE ID = :new.NurseID;        -- only does this for the nurse that has the same ID as the one passed in
    DBMS_OUTPUT.PUT_LINE('Bed assigned. Nurse ' || :new.NurseID || ' now monitors ' || (b_beds + 1));       -- outputs that this occurred
END; -- end of the trigger
/
-- trigger to decrement nurse's bedsmonitored count when a bed is deleted
CREATE OR REPLACE TRIGGER delete_trigger
AFTER DELETE ON Bed     -- occurs after delete happens
FOR EACH ROW        -- checks each row in bed table
BEGIN   -- begin executable portion
    IF :old.NurseID IS NULL THEN    -- if the deleted bed didn't have a nurse assigned
        RETURN;     -- returns without doing anything
    END IF;     -- end of if statement
    UPDATE Nurse        -- updates number of beds monitored for the nurse with the nurseID associated with the bed that was deleted
    SET BedsMonitored = BedsMonitored - 1       -- subtracts 1 from beds monitored
    WHERE ID = :old.NurseID;        -- only for the nurse with the matching nurseID
    DBMS_OUTPUT.PUT_LINE('Bed Removed. Nurse ' || :old.NurseID || ' now has fewer beds.'); -- notifies that this occurred
END; -- end of trigger
/
-- trigger to decrement old nurse's bed count and increment new nurses count ; blocks if the new nurse is too busy
CREATE OR REPLACE TRIGGER update_bed
BEFORE UPDATE OF NurseID ON Bed     -- before the update occurs
FOR EACH ROW        
DECLARE     -- declares local variables
    b_newBeds NUMBER;       -- b_newBeds is a number
BEGIN       -- beginning of executable portion
    IF :old.NurseID IS NOT NULL THEN        -- if the nurseID currently associated with the bed is not null
        UPDATE Nurse        -- updates that nurse's beds monitored
        SET BedsMonitored = BedsMonitored - 1   -- subtracts beds monitored by 1
        WHERE ID = :old.NurseID;        -- only on the nurse in the table that has the same id
        DBMS_OUTPUT.PUT_LINE('Nurse ' || :old.NurseID || ' now has fewer beds.');       -- notifies of the changes that took place
    END IF;     -- end of the if statement
    IF :new.NurseID IS NULL THEN        -- if the new nurseID is null
        RETURN;     -- returns without doing anything
    END IF;     -- end of if statement
    BEGIN       -- execuatable portion after if statement
        SELECT BedsMonitored        -- gets new nurse's bed count
        INTO b_newBeds      -- saves it in b_newBeds
        FROM Nurse      -- from the nurse table
        WHERE ID = :new.NurseID;    -- only for the nurse with the new ID passed in
    EXCEPTION       -- handles exception if nurseID isn't found in nurse table
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT>PUT_LINE('Warning: New NurseID not found.');
            RETURN;
    END;
    IF b_newBeds >= 2 THEN      -- checks to see if the number of beds new nurse is monitoring is greater than or equal to 2
        DBMS_OUTPUT.PUT_LINE('Rejected bed reassignment: Nurse: ' || :new.NurseID || ' is too busy.');  -- if so, prints statement saying that they can't watch more beds
        RAISE_APPLICATION_ERROR(-20102, 'ERROR: Nurse ' || :new.NurseID || ' is too busy.');        -- throws an error to block execution
    END IF;
    UPDATE Nurse -- otherwise, update the nurse by incrementing their number of beds monitored by 1
    SET BedsMonitored = BedsMonitored + 1
    WHERE ID = :new.NurseID;
    DBMS_OUTPUT.PUT_LINE('Nurse ' || :new.NurseID || ' now monitors ' || (b.newBeds + 1));
END;
/