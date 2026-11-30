-- primary is a special column within a table and it must be unique for each row & can't be null. There's only ever one primary key per table --

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT 
    
);

-- primary keys deal w/ a group of columns that uniquely identify each row in a table. Essentially UNIQUE AND NOT NULL combined, but there can only be one per table and it can be comprised of multiple columns as well (composite key). We can also access the primary key column by index for faster queries --

CREATE TABLE videos (
    id INTEGER PRIMARY KEY,
    title TEXT,
    owner_id INTEGER


);










-- Do not modify below this line --
SELECT 
    c.table_name,
    c.column_name, 
    c.data_type, 
    CASE 
        WHEN kcu.column_name IS NOT NULL THEN 'YES'
        ELSE 'NO'
    END AS is_primary_key
FROM 
    information_schema.columns c
LEFT JOIN 
    information_schema.key_column_usage kcu
    ON c.table_name = kcu.table_name 
    AND c.column_name = kcu.column_name
LEFT JOIN 
    information_schema.table_constraints tc
    ON kcu.constraint_name = tc.constraint_name
    AND tc.constraint_type = 'PRIMARY KEY'
WHERE 
    c.table_name IN ('users', 'videos')
ORDER BY 
    c.table_name,
    c.ordinal_position;
