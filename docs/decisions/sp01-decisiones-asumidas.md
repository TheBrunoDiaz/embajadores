# SP01 · Decisiones Asumidas (ADR-001)

**Estado:** Activo
**Fecha:** 2026-05-11
**Autor:** Victor Olivero (Product Owner + Único Desarrollador)
**Reemplaza:** Validación externa SP01 original

---

## Contexto

El Programa Embajadores BDCG·BDREX requería, en su SP01 original, reuniones y ratificaciones de alta gerencia, departamento legal interno, asesor legal externo, finanzas y vendors externos antes de iniciar el desarrollo. Esperar esas validaciones en un proyecto de bus factor 1 paraliza el avance indefinidamente.

Este ADR documenta la decisión de operar en modo **Self-Service**: se asumen decisiones razonables para todas las banderas críticas, se marcan explícitamente en código y documentos con la convención `// ASSUMED [VD-###]`, y se mantiene un registro vivo en `/docs/validation-debt.md`. La re-validación con los actores externos ocurre antes del lanzamiento controlado (SP32), con puntos de control intermedios en los sprints indicados en cada bandera. Las decisiones aquí son **provisionales y auditables**, no definitivas.

---

## Banderas y Decisiones

### B-02 · Año Fiscal del Programa

- **Decisión asumida:** Año fiscal calendario — del 1 de enero al 31 de diciembre.
- **Justificación:** Estándar en República Dominicana para empresas no agroindustriales. Simplifica reportes financieros y de recompensas sin necesidad de lógica especial.
- **Riesgo si cambia:** Bajo. Un año fiscal distinto requeriría ajustar la lógica de acumulación anual de recompensas y los reportes ejecutivos. Cambio acotado al módulo de rewards.
- **Sprint donde se re-valida:** SP32 (pre-lanzamiento, confirmación con finanzas).
- **Owner de re-validación:** Finanzas.

---

### B-03 · Conversión USD → DOP

- **Decisión asumida:** Se usa la tasa del Banco Central de la República Dominicana (BCRD) vigente el día de entrega efectiva de la recompensa.
- **Justificación:** Fuente oficial y auditable. Evita disputas sobre qué tasa usar. El sistema almacena el monto base siempre en USD; la conversión es solo para el registro del acuse y el comprobante.
- **Riesgo si cambia:** Bajo. Si finanzas prefiere otra tasa de referencia (p.ej. tasa compra del banco de la empresa), el cambio es paramétrico en AppSetting, sin lógica adicional.
- **Sprint donde se re-valida:** SP22 (cuando se construye el módulo de consolidación y entrega).
- **Owner de re-validación:** Finanzas.

---

### B-04 · Bienes Físicos en MVP

- **Decisión asumida:** **NO** en MVP. Las recompensas del MVP son exclusivamente nota de crédito al estado de cuenta y descuento en cuotas pendientes. Los bienes físicos (electrodomésticos, servicios de instalación) quedan diferidos a Fase 2.
- **Justificación:** Elimina la necesidad de catálogo de aliados, logística de entrega, tratamiento contable de especie, y política de recuperación por fraude (B-13), todos dependientes de decisiones financieras y legales no resueltas. El sistema se construye con catálogo de tipos de recompensa en `reward_catalog` configurable, listo para añadir bienes físicos sin reescribir.
- **Riesgo si cambia:** Medio. Si alta gerencia decide incluir bienes físicos antes de SP22, requiere SP adicional para catálogo de aliados y lógica de entrega física. Manejable pero no trivial.
- **Sprint donde se re-valida:** Fase 2 (si alta gerencia reabre la decisión post-MVP).
- **Owner de re-validación:** Alta gerencia.

---

### B-05 · Tope Anual de Recompensa por Embajador

- **Decisión asumida:** Sin tope anual en MVP. El sistema es configurable vía `AppSetting` (`reward_annual_cap_usd`). El valor por defecto es `null` (sin límite).
- **Justificación:** La DGII puede considerar al embajador como receptor de ingresos comerciales si supera cierto umbral anual. Sin datos de finanzas ni asesor fiscal, se prefiere operar sin tope y añadirlo cuando se tenga criterio técnico-legal. La configurabilidad permite activarlo sin migración de BD.
- **Riesgo si cambia:** Medio. Si se define un tope, se requiere lógica de acumulación anual y comunicación al embajador al acercarse al límite. Estimación: 1 sprint adicional menor.
- **Sprint donde se re-valida:** SP32 (finanzas + asesor fiscal definen umbral DGII).
- **Owner de re-validación:** Finanzas + Asesor fiscal.

---

### B-06 · Tratamiento Financiero del Descuento en Cuotas

- **Decisión asumida:** El descuento en cuotas se trata como **bono comercial registrable contra la cuenta del embajador**, no como gasto de marketing ni beneficio en especie. Se registra en la BD como un ajuste al plan de pagos del embajador, con referencia al referido que lo generó.
- **Justificación:** Es la interpretación más sencilla contablemente y la que menos complejidad legal introduce en MVP. Finanzas puede reclasificar el asiento contable sin que el sistema cambie; el impacto es solo en el ERP de la empresa, no en el sistema Embajadores.
- **Riesgo si cambia:** Medio. Si finanzas decide que el descuento requiere comprobante fiscal o retención, el flujo de entrega necesita un paso adicional de emisión documental.
- **Sprint donde se re-valida:** SP32 (finanzas + contabilidad).
- **Owner de re-validación:** Finanzas + Contabilidad.

---

### B-07 · Notificación Previa al Embajador Investigado

- **Decisión asumida:** Investigación **silenciosa hasta resolución**. El embajador investigado no recibe notificación hasta que la investigación arroje resultado.
- **Justificación:** Evita destrucción de evidencia o coordinación de coartada durante la investigación. Simplifica operación en MVP con bajo volumen esperado.
- **Riesgo si cambia:** Medio. Si legal externo determina que la Ley 172-13 exige notificación previa al superar cierto umbral de gravedad, el flujo de investigación (J08) necesita un estado adicional y lógica de notificación temprana.
- **Sprint donde se re-valida:** SP32 (legal externo + alta gerencia; antes de primera investigación real).
- **Owner de re-validación:** Legal externo.

---

### B-10 · Aviso Visible al Referido sobre Visibilidad de sus Datos

- **Decisión asumida:** Se incluye aviso explícito en el formulario de registro del referido, junto al checkbox de consentimiento: _"Entiendo que [Nombre del Embajador] podrá ver mi nombre y el estado de mi proceso en su panel privado."_ Texto derivado del documento `Aviso_Privacidad_Referido.md` del paquete.
- **Justificación:** Costo cero de implementación, blindaje significativo del consentimiento informado bajo Ley 172-13. Es la recomendación firme del marco teórico (B-10).
- **Riesgo si cambia:** Bajo. Si legal externo requiere texto distinto, es cambio de copy en el formulario, sin impacto en lógica.
- **Sprint donde se re-valida:** SP32 (legal externo valida redacción final).
- **Owner de re-validación:** Legal externo.

---

### B-11 · Disclaimer Bono Vivienda / CONFOTUR

- **Decisión asumida:** Se incluye disclaimer visible en la landing page del referido con texto provisional: _"Beneficios estatales como Bono Vivienda y CONFOTUR están sujetos a evaluación y aprobación gubernamental independiente. La constructora no garantiza su otorgamiento. Consulte con su asesor."_
- **Justificación:** Riesgo legal alto si se omite (R-05 del marco teórico). Costo cero de implementar desde SP16. Protege a la empresa ante reclamos por expectativas no cumplidas sobre subsidios estatales.
- **Riesgo si cambia:** Bajo. Si legal externo ajusta la redacción, es cambio de copy. Si legal decide que no aplica para ciertos proyectos, se parametriza por proyecto en `projects.disclaimer_bono_vivienda`.
- **Sprint donde se re-valida:** SP32 (legal externo + comercial).
- **Owner de re-validación:** Legal externo + Comercial.

---

### B-12 · Acuse de Recibo Digital del Embajador al Recibir Recompensa

- **Decisión asumida:** El embajador firma digitalmente el acuse de recibo en `/portal/recompensas/{id}/acuse`, con registro de IP, timestamp y user-agent. El acuse se almacena en `reward_payouts.receipt_accepted_at` y `receipt_ip`.
- **Justificación:** Protección legal básica para la empresa ante cualquier reclamo posterior de no haber recibido la recompensa. IP + timestamp es firma electrónica válida bajo Ley 126-02.
- **Riesgo si cambia:** Bajo. Si finanzas requiere firma digital más robusta (p.ej. OTP por SMS previo al acuse), se añade un paso de verificación antes de habilitar el botón de acuse.
- **Sprint donde se re-valida:** SP22 (al construir el módulo de consolidación y entrega).
- **Owner de re-validación:** Victor (al construir) + Finanzas (revisión de evidencia requerida).

---

### B-13 · Recuperación de Recompensas en Bienes Físicos por Fraude

- **Decisión asumida:** **N/A en MVP** dado que B-04 = NO (bienes físicos diferidos a Fase 2).
- **Justificación:** Sin bienes físicos en MVP, no hay bien que recuperar. Las recompensas de MVP (nota de crédito, descuento cuotas) se anulan directamente en el sistema sin necesidad de recuperación física.
- **Riesgo si cambia:** Bajo (solo si B-04 se reabre en Fase 2). En ese caso se diseña la política de recuperación antes de la primera entrega física real.
- **Sprint donde se re-valida:** Fase 2, si alta gerencia reabre B-04.
- **Owner de re-validación:** Alta gerencia + Legal externo.

---

### B-15 · Validación Legal Externa de Términos y Condiciones

- **Decisión asumida:** Los T&C v1.0 son **borrador interno**, redactado por Victor como Product Owner. Se usarán para construir el sistema pero **no se usarán para firma por embajadores reales** hasta que un asesor legal externo los revise y apruebe.
- **Justificación:** El sistema puede construirse con los T&C de borrador. Lo que no puede hacerse es lanzar con embajadores reales firmando un documento no validado legalmente. El bloqueo es para SP32 (lanzamiento), no para SP01-SP31 (construcción).
- **Riesgo si cambia:** Alto. Si legal externo cambia cláusulas estructurales (p.ej. naturaleza jurídica del embajador, retención fiscal, política ARCO), pueden requerirse ajustes en los módulos de onboarding, consent_records y arco_requests.
- **Sprint donde se re-valida:** SP32 (asesor legal externo contratado antes de lanzamiento controlado).
- **Owner de re-validación:** Asesor legal externo.

---

### B-16 · Responsable Funcional de Privacidad (ARCO)

- **Decisión asumida:** **Victor Olivero** es el responsable funcional de privacidad en modo interino durante todo el desarrollo (SP01-SP31). Su correo es el canal de contacto para ejercicio de derechos ARCO hasta que exista un responsable formal.
- **Justificación:** La Ley 172-13 exige que haya un canal claro para derechos ARCO. Victor como Product Owner ya tiene acceso a todos los datos y puede gestionar solicitudes manualmente en el volumen esperado durante la fase de desarrollo (cero usuarios reales hasta SP32).
- **Riesgo si cambia:** Medio. Si alta gerencia designa otro responsable antes del lanzamiento, requiere actualizar el formulario ARCO público, la BD de `arco_requests.assigned_to`, y los runbooks operativos.
- **Sprint donde se re-valida:** SP32 (alta gerencia designa responsable formal antes del lanzamiento).
- **Owner de re-validación:** Alta gerencia.

---

### B-17 · Recompensas Exactas por Proyecto y Segmento

- **Decisión asumida:** Se usa la siguiente **tabla placeholder**, editable post-deploy por admin vía `AppSetting` sin migración de BD:

| Segmento (placeholder)                       | Recompensa USD |
| -------------------------------------------- | -------------- |
| Lead estándar (apartamento promedio)         | 1,000          |
| Lead premium (apartamento alto valor)        | 2,000          |
| Cierre asistido (embajador acompañó proceso) | 3,000          |
| Lead VIP (recurrente, alto LTV)              | 5,000          |

- **Justificación:** El sistema necesita valores concretos para que los flujos de rewards, portales y tests funcionen. Los valores placeholder son razonables dentro de los rangos del marco teórico (USD 1,000–5,000). Alta gerencia puede actualizarlos en cualquier momento desde el panel admin sin tocar código ni hacer deploy.
- **Riesgo si cambia:** Alto (impacto de negocio). Si alta gerencia define valores muy distintos, el cambio es solo de configuración. Si cambia la lógica de segmentación (p.ej. segmentar por proyecto específico además de tipo), requiere migración de schema en `reward_catalog`.
- **Sprint donde se re-valida:** SP32 (alta gerencia BDCG y BDREX ratifican valores antes del lanzamiento).
- **Owner de re-validación:** Alta gerencia BDCG + Alta gerencia BDREX.

---

### C-01 · Cronograma de Implementación

- **Decisión asumida:** El cronograma realista es **8-12 meses calendario** desde el inicio de SP01 (mayo 2026), con un rango conservador de hasta 13 meses. El objetivo original de 1-3 meses es inviable con los requisitos de robustez, cobertura de tests y un solo desarrollador.
- **Justificación:** El Plan Maestro (§6.2) estima 1,150-1,680 horas de esfuerzo neto con ~30h/semana de capacidad efectiva. La aritmética produce 38-56 semanas sin buffer; con buffer del 20% y esperas externas, el rango 8-12 meses es honesto.
- **Riesgo si cambia:** N/A. Esta decisión es una proyección, no una restricción de código. Si alta gerencia exige plazo más corto, la variable de ajuste es el alcance del MVP, no la velocidad de desarrollo.
- **Sprint donde se re-valida:** N/A (es una proyección, no una decisión técnica).
- **Owner de re-validación:** —

---

### C-06 · Viabilidad de HubSpot Free como CRM Operacional

- **Decisión asumida:** HubSpot Free es **viable para MVP** con la arquitectura de interface abstracta `CrmService` + mock. La integración real con HubSpot se construye en SP08. Si en SP01 o SP08 se detectan limitaciones críticas (workflows, custom properties, rate limits), se evalúa HubSpot Starter (~USD 20/mes/asiento) o CRM alternativo sin reescribir el sistema.
- **Justificación:** La capa `CrmService` abstracta protege el sistema de un cambio de CRM. El riesgo de quedar atados a limitaciones de HubSpot Free es bajo gracias a ese diseño. La validación empírica ocurre en SP08 antes de invertir tiempo en la integración real.
- **Riesgo si cambia:** Medio. Si HubSpot Free no cubre los custom properties o rate limits necesarios, el upgrade a Starter añade ~USD 240/año de costo operativo. Si se cambia de CRM completamente, el impacto está acotado al adaptador que implementa `CrmService`.
- **Sprint donde se re-valida:** SP08 (validación empírica de límites reales de HubSpot Free).
- **Owner de re-validación:** Victor.

---

## Tabla Placeholder de Recompensas (B-17 ASSUMED)

La tabla de la sección B-17 es la referencia de trabajo. Todos los valores son editables post-deploy vía el panel admin (módulo `AppSetting`), sin deploy ni migración de BD. **Antes de SP32, alta gerencia debe ratificar o ajustar estos valores.**

---

## Servicios Externos — Estrategia Mock-First

| Servicio                    | Interface abstracta | Mock en desarrollo    | Integración real |
| --------------------------- | ------------------- | --------------------- | ---------------- |
| HubSpot (CRM)               | `CrmService`        | `MockCrmService`      | SP08             |
| Brevo (email transaccional) | `EmailService`      | `MockEmailService`    | SP08             |
| Monetiza (WhatsApp)         | `WhatsAppService`   | `MockWhatsAppService` | SP08             |

Todo el código de SP01 a SP07 usa los mocks. El sistema no depende de credenciales externas durante Fase 0 y Fase 1.1.

---

## Despliegue — Estrategia Docker Local ↔ Cloudways

| Entorno          | Stack                                                      | Estado                        |
| ---------------- | ---------------------------------------------------------- | ----------------------------- |
| Desarrollo local | Docker Compose (PostgreSQL 15.6-alpine + Redis 7.2-alpine) | Operacional desde SP01        |
| Producción       | Cloudways managed (PostgreSQL 15.x + Redis 7.x)            | Diferido a SP30/SP32 (VD-019) |

**Compatibilidad garantizada:** versiones espejadas, connection strings env-driven (`DATABASE_URL`, `REDIS_URL`), código de app completamente agnóstico al entorno. Ver `/docs/infrastructure/cloudways-compatibility.md`.

---

## Cómo Cambiar una Decisión

Si una decisión asumida resulta incorrecta tras re-validación:

1. Crear un nuevo ADR en `/docs/decisions/` (ej. `adr-002-cambio-bienes-fisicos.md`).
2. Marcar este ADR como **"Superseded parcialmente por ADR-###"** en la bandera correspondiente.
3. Aplicar cambios en código + tests.
4. Actualizar `/docs/validation-debt.md`: mover la entrada VD-### de "Pendientes" a "Resueltas" con fecha y resultado.

Los ADRs nunca se borran — se marcan como Superseded y se mantienen como registro histórico.

---

## Convención de Auditabilidad en Código

Cada lugar del código que dependa de una decisión asumida debe incluir el comentario:

```typescript
// ASSUMED [VD-###] — descripción corta de la decisión asumida
```

Esto permite localizar toda la deuda de validación en el repo:

```bash
grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .
```

El ID `VD-###` corresponde a la entrada en `/docs/validation-debt.md`.
