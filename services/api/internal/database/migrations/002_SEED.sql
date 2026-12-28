-- +goose Up
INSERT INTO users (
  id,
  firstName,
  lastName
) VALUES ( 1, 'Admin', 'Orderer' );

-- Inserting an explicit id does not advance the sequence, so the next
-- auto-generated id would collide with this row without this.
SELECT setval(pg_get_serial_sequence('users', 'id'), (SELECT MAX(id) FROM users));

-- +goose Down
DELETE FROM users
  WHERE id = 1;
