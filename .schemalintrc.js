module.exports = {
  connection: {
    host: "localhost",
    port: 5433,
    user: "postgres",
    password: "postgres",
    database: "shop",
  },
  schemas: [{ name: "public" }],
  rules: {
    "name-casing": ["error", "snake"],
    "name-inflection": ["error", "singular"],
    "prefer-text-to-varchar": ["error"],
    "prefer-jsonb-to-json": ["error"],
    "prefer-timestamptz-to-timestamp": ["error"],
    "require-primary-key": ["error"],
  },
};
