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
--one to many  
CREATE posts (
    id UUID gen_random_uuid(),
    title TEXT,
    userId UUID REFERENCES users(id)
)


--many to many 

CREATE TABLE roles(
    id UUID gen_random_uuid(),
    roleName TEXT
)

CREATE TABLE userRoles(
    userID UUID REFERENCES users(id),
    roleId UUID REFERENCES roles(id),
    PRIMARY KEY (userID, rolesId)
);


-- self references is contain the id of anohter row in the same table

CREATE TABLE categories(
    id UUID gen_random_uuid(),
    name TEXT NOT NULL,
    parentId UUID REFERENCES categories(id)
)
-- migrate:down
