# Deuda de Validación

**Última actualización:** 2026-05-11
**Owner:** Victor Olivero

Este documento lista todo lo que está **asumido** en el sistema y debe ser re-validado antes del lanzamiento real (SP32). Cuando una entrada se valide con el actor externo indicado, mover a la sección **Resueltas** con fecha y resultado.

Para localizar en código todos los puntos que dependen de una decisión asumida:

```bash
grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .
```

---

## Pendientes

| ID     | Descripción                                           | Decisión asumida                                                            | Sprint re-valida        | Owner                                   | Riesgo |
| ------ | ----------------------------------------------------- | --------------------------------------------------------------------------- | ----------------------- | --------------------------------------- | ------ |
| VD-001 | B-04 bienes físicos en MVP                            | NO en MVP; solo nota crédito + descuento cuotas                             | Fase 2 (si se reabre)   | Alta gerencia                           | Bajo   |
| VD-002 | B-15 asesor legal externo y T&C                       | T&C v1.0 son borrador interno; no para firma real hasta validación          | SP32                    | Asesor legal externo                    | Alto   |
| VD-003 | B-16 responsable funcional de privacidad              | Victor Olivero interino durante todo el desarrollo                          | SP32                    | Alta gerencia                           | Medio  |
| VD-004 | B-17 recompensas exactas por segmento                 | Tabla placeholder USD 1,000 / 2,000 / 3,000 / 5,000 editable vía AppSetting | SP32                    | Alta gerencia BDCG + BDREX              | Alto   |
| VD-005 | C-01 cronograma de implementación                     | 8-12 meses calendario (rango realista para 1 desarrollador)                 | N/A                     | —                                       | N/A    |
| VD-006 | C-06 viabilidad de HubSpot Free                       | Viable con CrmService abstracta + mock; validación empírica en SP08         | SP08                    | Victor                                  | Medio  |
| VD-007 | T&C cláusula 7.9 implicaciones fiscales del embajador | Cláusula marcada [VALIDAR LEGAL/FISCAL]; no operativa hasta revisión        | SP32                    | Asesor legal externo + fiscal           | Alto   |
| VD-008 | Banner de cookies en portal público                   | Implementación asignada a SP10 (antes de SP16 que abre portal público)      | SP10 + SP32             | Victor (implementación) + Legal (texto) | Medio  |
| VD-009 | Aviso de privacidad del referido                      | Texto del Aviso_Privacidad_Referido.md del paquete sin cambios              | SP32                    | Asesor legal externo                    | Medio  |
| VD-010 | Disclaimer Bono Vivienda / CONFOTUR                   | Texto provisional en landing page del referido                              | SP32                    | Legal externo + Comercial               | Alto   |
| VD-011 | B-07 notificación previa al embajador investigado     | Investigación silenciosa hasta resolución                                   | SP32                    | Legal externo + Alta gerencia           | Medio  |
| VD-012 | B-12 acuse de recibo digital                          | Firma con IP + timestamp en /portal/recompensas/{id}/acuse                  | SP22                    | Victor (al construir) + Finanzas        | Bajo   |
| VD-013 | B-13 recuperación de bienes físicos por fraude        | N/A en MVP dado que B-04 = NO                                               | Fase 2 (si reabre B-04) | Alta gerencia + Legal                   | Bajo   |
| VD-014 | B-02 año fiscal del programa                          | Calendario (1 enero – 31 diciembre)                                         | SP32                    | Finanzas                                | Bajo   |
| VD-015 | B-03 conversión USD → DOP                             | Tasa BCRD vigente el día de entrega efectiva                                | SP22                    | Finanzas                                | Bajo   |
| VD-016 | B-05 tope anual de recompensa por embajador           | Sin tope en MVP; configurable vía AppSetting (reward_annual_cap_usd = null) | SP32                    | Finanzas + Asesor fiscal                | Medio  |
| VD-017 | B-06 tratamiento financiero del descuento en cuotas   | Bono comercial registrable contra cuenta del embajador                      | SP32                    | Finanzas + Contabilidad                 | Medio  |
| VD-018 | Servicios externos HubSpot, Brevo, Monetiza           | Mock-first durante SP01-SP07; integración real en SP08                      | SP08                    | Victor                                  | Medio  |
| VD-019 | Despliegue en Cloudways (producción)                  | Diferido a SP30/SP32; dev local con Docker Compose                          | SP30                    | Victor                                  | Medio  |
| VD-020 | Cobertura legal multi-jurisdicción                    | República Dominicana únicamente en MVP; expandir si aplica en Fase 2        | SP32                    | Asesor legal externo                    | Bajo   |

---

## Resueltas

_(Vacío — ninguna entrada ha sido re-validada aún. Al resolver una entrada, moverla aquí con fecha y resultado.)_

---

## Cómo Agregar una Entrada

1. Añadir fila a la tabla **Pendientes** con ID correlativo (`VD-021`, etc.).
2. Si el código depende de la entrada, añadir en el punto exacto:
   ```typescript
   // ASSUMED [VD-###] — descripción corta
   ```
3. En el sprint de re-validación, actualizar con el actor externo y mover a **Resueltas**:

| ID     | Descripción | Resultado                             | Fecha resolución | Quién validó   |
| ------ | ----------- | ------------------------------------- | ---------------- | -------------- |
| VD-### | ...         | Mantenida / Cambiada a: [nuevo valor] | YYYY-MM-DD       | [rol + nombre] |
