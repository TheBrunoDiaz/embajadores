/** @type {import('eslint').Linter.Config} */
module.exports = {
  extends: ['../../.eslintrc.cjs', 'next/core-web-vitals'],
  parserOptions: {
    project: ['./tsconfig.json'],
    tsconfigRootDir: __dirname,
  },
  rules: {
    // App Router (Next.js 13+) usa /app en lugar de /pages
    '@next/next/no-html-link-for-pages': ['warn', 'src/app/'],
  },
};
