# Balanced Mock Case for PostgreSQL

Run [`mock_case.sql`](mock_case.sql) once in the target database and schema. In psql, use
`\i mock_case.sql` from this folder. This creates or replaces the function `mock_case(text)`.

```sql
SELECT mock_case('Are you sure?');

-- Convert each row separately.
SELECT mock_case(message) FROM (VALUES ('First'), ('Second')) AS lines(message);
```

The function is volatile, so repeated queries can return different results. A NULL argument
produces NULL. PostgreSQL handles casing according to its collation.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
