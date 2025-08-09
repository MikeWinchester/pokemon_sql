CREATE TABLE pokequeue.[status](
    id INT IDENTITY(1,1) PRIMARY KEY,
    [description] VARCHAR(255) NOT NULL
);

CREATE TABLE pokequeue.[request](
    id INT IDENTITY(1,1) PRIMARY KEY,
    [type] NVARCHAR(255) NOT NULL,
    [url] NVARCHAR(1000) NOT NULL,
    sample_size INT NULL,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),
    id_status INT NOT NULL,
    FOREIGN KEY (id_status) REFERENCES pokequeue.[status](id)
);

INSERT INTO pokequeue.[status]([description]) VALUES ('sent'), ('inprogress'), ('completed'), ('failed');
GO