CREATE PROCEDURE pokequeue.create_poke_request(
    @type NVARCHAR(255),
    @sample_size INT = NULL
)
AS
SET NOCOUNT ON;
INSERT INTO pokequeue.[request](
    [type],
    [url],
    id_status,
    sample_size
)
VALUES(
    @type,
    '',
    (SELECT id from pokequeue.[status] WHERE description = 'sent'),
    @sample_size
)
SELECT SCOPE_IDENTITY() AS id;
GO

CREATE PROCEDURE pokequeue.update_poke_request(
    @id INT,
    @status NVARCHAR(255),
    @url NVARCHAR(1000)
)
AS

SET NOCOUNT ON;

UPDATE pokequeue[request]
SET id_status = (SELECT id FROM pokequeue.[status] WHERE description = @status),
    url = @url
    updated_at = GETDATE()
WHERE id = @id

SELECT 1 AS completed;

GO
    
