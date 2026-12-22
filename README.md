# schemalint.nvim example

A small Postgres schema with deliberate mistakes, linted from Neovim.

Needs Neovim 0.10+, Node 18.3+, Docker and git.

```sh
npm install
docker compose up -d --wait
npm run lint                 # optional: check the CLI works first (exits 1 on findings)
nvim -u init.lua db/init.sql
```

Then in Neovim:

1. `:SchemaLint`, wait for the "issue(s) found" message
2. `:copen` to see the 6 findings
3. `:SchemaLintFix` to see suggested SQL (`q` closes it)
4. `:SchemaLintClear`

The linter reads the live database, not the file. After editing `db/init.sql`,
recreate the database: `docker compose down -v && docker compose up -d`.

Review suggested SQL before running it. The `audit_log` suggestion is a template
with a placeholder, not runnable SQL.
