USE TMS_DB_ONE;
GO

-- Audit table for learner email changes.
IF OBJECT_ID('dbo.Learner_Email_Audit', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Learner_Email_Audit
    (
        Audit_ID INT IDENTITY(1,1) PRIMARY KEY,
        Learner_ID INT NOT NULL,
        Old_Email VARCHAR(150) NOT NULL,
        New_Email VARCHAR(150) NOT NULL,
        Changed_At DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    );
END;
GO

-- AFTER UPDATE trigger. inserted = new row values; deleted = old row values.
CREATE OR ALTER TRIGGER dbo.trg_Learner_Email_Audit
ON dbo.Learner
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Learner_Email_Audit (Learner_ID, Old_Email, New_Email)
    SELECT d.Learner_ID, d.Email, i.Email
    FROM deleted d
    INNER JOIN inserted i ON d.Learner_ID = i.Learner_ID
    WHERE ISNULL(d.Email, '') <> ISNULL(i.Email, '');
END;
GO

-- Prevent invalid course fees (CHECK constraint also protects the table).
CREATE OR ALTER TRIGGER dbo.trg_Course_Fee_Validation
ON dbo.Course
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM inserted WHERE Fee <= 0)
    BEGIN
        RAISERROR ('Course fee must be greater than zero.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO

-- Multi-row update test: both changed email values should be audited.
UPDATE dbo.Learner
SET Email = CASE Learner_ID
                WHEN 101 THEN 'arun.kumar@example.com'
                WHEN 102 THEN 'priya.s@example.com'
            END
WHERE Learner_ID IN (101,102);

SELECT Learner_ID, Old_Email, New_Email, Changed_At
FROM dbo.Learner_Email_Audit
ORDER BY Audit_ID;
GO
