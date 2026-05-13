# Sprint Tracking — Programa Embajadores BDCG·BDREX

**Inicio del proyecto:** 2026-05-11
**Cronograma estimado:** 8-12 meses calendario (C-01 ASSUMED)

---

## Fase 0 · Pre-Trabajo (SP01-SP04)

| Sprint | Nombre                                           | Estado         | Fecha inicio | Fecha cierre | Notas                          |
| ------ | ------------------------------------------------ | -------------- | ------------ | ------------ | ------------------------------ |
| SP01   | Self-Service · Decisiones Asumidas y Setup Local | **Completado** | 2026-05-11   | 2026-05-11   | Self-service; 20 VD pendientes |
| SP02   | Configuración del Repositorio y Pipeline Base    | **Completado** | 2026-05-11   | 2026-05-11   | Monorepo + tooling + CI        |
| SP03   | Schema de Base de Datos y Prisma                 | Pendiente      | —            | —            |                                |
| SP04   | Scaffolding Base de la Aplicación                | Pendiente      | —            | —            |                                |

## Fase 1.1 · Cimientos Técnicos (SP05-SP09)

| Sprint | Nombre                             | Estado    | Fecha inicio | Fecha cierre | Notas                    |
| ------ | ---------------------------------- | --------- | ------------ | ------------ | ------------------------ |
| SP05   | Autenticación Completa (JWT + 2FA) | Pendiente | —            | —            | Camino crítico           |
| SP06   | User Management y Roles            | Pendiente | —            | —            |                          |
| SP07   | Audit Logs Inmutables              | Pendiente | —            | —            |                          |
| SP08   | Outbox + Integraciones Base        | Pendiente | —            | —            | Re-valida VD-006, VD-018 |
| SP09   | Notificaciones Transversal         | Pendiente | —            | —            |                          |

## Fase 1.2 · Onboarding y Vida del Embajador (SP10-SP15)

| Sprint | Nombre                           | Estado    | Fecha inicio | Fecha cierre | Notas                                    |
| ------ | -------------------------------- | --------- | ------------ | ------------ | ---------------------------------------- |
| SP10   | Onboarding Embajador / J01       | Pendiente | —            | —            | Bloquea por B-15, B-17; re-valida VD-008 |
| SP11   | Dashboard Embajador / J02 inicio | Pendiente | —            | —            |                                          |
| SP12   | Distribución de Enlaces / J02    | Pendiente | —            | —            |                                          |
| SP13   | Materiales Aprobados / J02       | Pendiente | —            | —            |                                          |
| SP14   | Banco de Materiales / J02        | Pendiente | —            | —            |                                          |
| SP15   | Configuración Embajador / J02    | Pendiente | —            | —            |                                          |

## Fase 1.3 · Captura del Referido (SP16-SP19)

| Sprint | Nombre                     | Estado    | Fecha inicio | Fecha cierre | Notas          |
| ------ | -------------------------- | --------- | ------------ | ------------ | -------------- |
| SP16   | Captura del Referido / J03 | Pendiente | —            | —            | Camino crítico |
| SP17   | Atribución Multi-touch     | Pendiente | —            | —            |                |
| SP18   | Antifraude (5 patrones)    | Pendiente | —            | —            |                |
| SP19   | Disputas Básicas / J07     | Pendiente | —            | —            |                |

## Fase 1.4 · Asesor Comercial y Consolidación (SP20-SP23)

| Sprint | Nombre                             | Estado    | Fecha inicio | Fecha cierre | Notas                                     |
| ------ | ---------------------------------- | --------- | ------------ | ------------ | ----------------------------------------- |
| SP20   | Trabajo del Asesor Comercial / J04 | Pendiente | —            | —            | Camino crítico; posible split SP20a/SP20b |
| SP21   | Administración y Aprobación / J05  | Pendiente | —            | —            | Camino crítico                            |
| SP22   | Consolidación y Entrega / J06      | Pendiente | —            | —            | Re-valida VD-012, VD-015                  |
| SP23   | Reporte y Cierre de Ciclo          | Pendiente | —            | —            |                                           |

## Fase 1.5 · Gobernanza y Operación (SP24-SP29)

| Sprint | Nombre                             | Estado    | Fecha inicio | Fecha cierre | Notas |
| ------ | ---------------------------------- | --------- | ------------ | ------------ | ----- |
| SP24   | Disputas Avanzadas / J07 apelación | Pendiente | —            | —            |       |
| SP25   | Investigación y Sanción / J08      | Pendiente | —            | —            |       |
| SP26   | Cancelación del Referido / J09     | Pendiente | —            | —            |       |
| SP27   | Solicitudes ARCO Público / J10     | Pendiente | —            | —            |       |
| SP28   | Gestión ARCO Admin / J10           | Pendiente | —            | —            |       |
| SP29   | Muro de Influencia + Materiales    | Pendiente | —            | —            |       |

## Fase 1.6 · Hardening y Lanzamiento (SP30-SP32)

| Sprint | Nombre                     | Estado    | Fecha inicio | Fecha cierre | Notas                            |
| ------ | -------------------------- | --------- | ------------ | ------------ | -------------------------------- |
| SP30   | Hardening + Observabilidad | Pendiente | —            | —            | Camino crítico; re-valida VD-019 |
| SP31   | Backup + DRP               | Pendiente | —            | —            |                                  |
| SP32   | Lanzamiento Controlado     | Pendiente | —            | —            | Re-valida todos los VD restantes |

---

## Camino Crítico

SP01 → SP02 → SP03 → SP05 → SP06 → SP10 → SP16 → SP20 → SP21 → SP30 → SP32

---

## Convención de Estados

| Estado      | Significado                           |
| ----------- | ------------------------------------- |
| Pendiente   | No iniciado                           |
| En progreso | Iniciado, tasks activas               |
| Completado  | Todos los criterios del DoD cumplidos |
| Bloqueado   | En espera de dependencia externa      |
