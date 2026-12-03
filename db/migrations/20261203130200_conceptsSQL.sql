-- migrate:up
--transaction is a group of statement thats runs as a one single unit ,
 etheir all succeed or none are applied
BEGIN TRANSACTION,
UPDATE users SET balance = balance + 10 WHERE id = 2;
UPDATE users SET balance = balance * 10 WHERE id = 1;
COMMIT; --IF you want to rollback you type (ROLLBACK);


--relationships with tables 
--one to one 
CREATE TABLE users(
    id UUID gen_random_uuid(),
    username TEXT,
)
CREATE TABLE usersProfiles(
    idProfile UUID gen_random_uuid(),
    bio TEXT
    userId UUID UNIQUE REFERENCES users(id)
);
CREATE posts (
    id UUID gen_random_uuid(),
    title TEXT,
    userId UUID REFERENCES users(id)
)
-- migrate:down
