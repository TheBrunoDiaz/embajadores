// lint-staged.config.js
// Usamos función para filtrar archivos de config de ESLint que ESLint ignora por defecto
// (ej. packages/*/. eslintrc.cjs), evitando el warning "File ignored by default"
module.exports = {
  '*.{ts,tsx,js,jsx,cjs,mjs}': (files) => {
    // Excluir archivos ignorados por ESLint (default ignores + .eslintignore patterns)
    const lintable = files.filter(
      (f) =>
        !/\.eslintrc\.(js|cjs|mjs)$/.test(f) && // ignorados por defecto por ESLint
        !/\.config\.(js|cjs|mjs|ts)$/.test(f), // ignorados por .eslintignore (*.config.js)
    );
    const q = (arr) => arr.map((f) => `"${f}"`).join(' ');
    const cmds = [];
    if (lintable.length) {
      cmds.push(`eslint --max-warnings=0 --fix ${q(lintable)}`);
    }
    if (files.length) {
      cmds.push(`prettier --write ${q(files)}`);
    }
    return cmds;
  },
  '*.{json,md,yml,yaml}': ['prettier --write'],
  '*.{css,scss}': ['prettier --write'],
};
