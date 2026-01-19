SET enable_seqscan = OFF;

CREATE INDEX IF NOT EXISTS idx_person_name ON person (UPPER(name));

EXPLAIN ANALYZE SELECT UPPER(person.name) FROM person WHERE UPPER(person.name) = UPPER('Dmitriy');
