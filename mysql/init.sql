IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'AppDb')
BEGIN
    CREATE DATABASE AppDb;
END
GO

USE AppDb;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE Users (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Email NVARCHAR(255) NOT NULL UNIQUE,
        PasswordHash NVARCHAR(255) NOT NULL,
        CreatedAt DATETIME2 DEFAULT SYSDATETIME()
    );
END
GO

-- Insert default user (only if not exists)
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@example.com')
BEGIN
    INSERT INTO Users (Email, PasswordHash)
    VALUES (
        'admin@example.com',
        -- Example SHA-256 hash for: Admin@123
        CONVERT(NVARCHAR(255),
            HASHBYTES('SHA2_256', 'admin@123'),
            2
        )
    );
END
GO