# Architecture Decision Records (ADRs)

| #                                      | Título                                    | Estado | Fecha      |
| -------------------------------------- | ----------------------------------------- | ------ | ---------- |
| [ADR-001](sp01-decisiones-asumidas.md) | SP01 · Decisiones Asumidas (Self-Service) | Activo | 2026-05-11 |

---

## Convención

- **Numeración:** correlativa — ADR-001, ADR-002, ...
- **Estados:** `Activo` · `Superseded by ADR-###` · `Deprecated`
- **Nunca borrar:** cuando un ADR es supersedido, mantenerlo con el nuevo estado y un link al ADR que lo reemplaza.
- **Ubicación:** todos los ADRs viven en `/docs/decisions/`.
- **Formato:** usar `/docs/decisions/template-adr.md` para nuevos ADRs.

## Cuándo crear un nuevo ADR

- Cuando una decisión asumida en ADR-001 se re-valida y el resultado cambia la decisión original.
- Cuando se toma una decisión técnica significativa que no estaba en el scope de SP01 (p.ej. cambio de CRM, adopción de nueva librería crítica, cambio de política de autenticación).
- Cuando alta gerencia o legal externo ratifican o modifican una bandera del Bloque B o C del Marco Teórico.
