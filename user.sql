--On pokequeue
CREATE SCHEMA pokequeue;

--On Master
CREATE LOGIN PokeQueueApp WITH PASSWORD = 'Password5678!';

USE pokequeuedb;
CREATE USER PokeQueueAppUser FOR LOGIN PokeQueueApp;
GRANT SELECT ON SCHEMA :: pokequeue TO PokeQueueAppUser;
GRANT INSERT ON SCHEMA :: pokequeue TO PokeQueueAppUser;
GRANT UPDATE ON SCHEMA :: pokequeue TO PokeQueueAppUser;
GRANT DELETE ON SCHEMA :: pokequeue TO PokeQueueAppUser;
GRANT EXECUTE ON SCHEMA :: pokequeue TO PokeQueueAppUser;
GO;