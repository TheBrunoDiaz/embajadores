# Guía: Branch Protection en GitHub

> Acción manual requerida por Victor en GitHub → Settings → Branches.

## Rama `main`

Ir a: **Settings → Branches → Add branch ruleset** (o "Add classic branch protection rule" si el repo es privado sin GitHub Pro).

### Configuración recomendada

| Opción                                            | Valor                                                           |
| ------------------------------------------------- | --------------------------------------------------------------- |
| Branch name pattern                               | `main`                                                          |
| Require a pull request before merging             | ✅                                                              |
| Required approvals                                | 1                                                               |
| Dismiss stale reviews when new commits are pushed | ✅                                                              |
| Require status checks to pass before merging      | ✅                                                              |
| Status checks requeridos                          | `Lint + Typecheck`, `Unit tests`, `Build`, `Audit dependencies` |
| Require branches to be up to date before merging  | ✅                                                              |
| Do not allow bypassing the above settings         | ✅                                                              |
| Allow force pushes                                | ❌                                                              |
| Allow deletions                                   | ❌                                                              |

## Rama `develop`

Misma configuración que `main`, con estos cambios:

| Opción                                    | Valor                                           |
| ----------------------------------------- | ----------------------------------------------- |
| Branch name pattern                       | `develop`                                       |
| Required approvals                        | 1                                               |
| Do not allow bypassing the above settings | ✅ (puede relajarse si el repo es de 1 persona) |

## Verificación

Después de configurar, intentar hacer push directo a `develop`:

```bash
git checkout develop
echo "test" >> README.md
git add README.md && git commit -m "test: verificar branch protection"
git push origin develop
# Debe rechazar con: remote: error: GH006: Protected branch update failed
```

Revertir el commit local:

```bash
git reset --hard HEAD~1
```

## Nota sobre GitHub Free con repo privado

Branch protection rules básicas están disponibles en todos los planes.  
"Required reviewers" y "Status checks" también están disponibles en repos privados con GitHub Free para organizaciones — verificar en el panel de Settings.

Si el repo es personal (no organización), las status checks requeridas pueden requerir GitHub Pro. En ese caso, aplicar solo `Require a pull request` y `Allow force pushes: ❌` como mínimo viable.
