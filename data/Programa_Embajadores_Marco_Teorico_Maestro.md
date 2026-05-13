# Programa Embajadores BDCG · BDREX

## Documento Maestro del Marco Teórico

**Versión:** 1.0  
**Fecha:** Mayo 2026  
**Product Owner:** Victor Olivero · Gerente de Marketing  
**Constructoras participantes:** Blue Diamond Construction Group · BDREX  
**Estado:** Marco teórico cerrado · Listo para fase de diseño detallado

---

## Cómo leer este documento

Este documento consolida las decisiones tomadas durante siete cuestionarios estructurados que cubrieron fundamentos estratégicos, modelo de atribución, estructura económica, antifraude y gobernanza, marco legal, arquitectura tecnológica y operación. Su propósito es servir como fuente de verdad única para todas las fases siguientes: rediseño de journeys, definición de arquitectura técnica, redacción de Términos y Condiciones, y validaciones con departamentos legales, financieros y con alta gerencia.

El contenido está organizado en tres bloques diferenciados:

**Bloque A — Decisiones cerradas listas para construir.** Son decisiones tomadas con suficiente claridad como para que el equipo de desarrollo pueda traducirlas a especificación técnica y eventualmente a código. No requieren validación externa adicional para empezar a construir.

**Bloque B — Decisiones cerradas pendientes de validación externa.** Son decisiones tomadas en principio pero que requieren ratificación de un actor externo a este proceso (departamento legal interno, asesor legal externo, departamento de finanzas, alta gerencia) antes de cerrarse formalmente. El sistema puede empezar a construirse incorporando estas decisiones como parámetros configurables, de modo que cualquier ajuste posterior no implique reescribir el sistema.

**Bloque C — Banderas operativas y de gobernanza.** Son riesgos, tensiones de diseño, y disciplinas operativas que requieren atención del Product Owner antes y durante la operación del programa.

Al final del documento se incluye una sección de tensiones del diseño con trade-offs explícitos aceptados, y una hoja de próximos pasos.

---

## Visión y Principios Rectores

### Visión del programa

> "Embajadores compartiendo a sus allegados y cercanos la oportunidad de invertir en lo mismo que ellos."

Esta frase, definida por el Product Owner, captura la esencia del programa: un cliente que ya invirtió, satisfecho con su decisión, comparte la oportunidad con su círculo cercano. No es un esquema de afiliados profesionales, no es un canal de ventas externo, no es marketing pagado disfrazado. Es la formalización digital del boca a boca natural que ya ocurre en proyectos inmobiliarios exitosos.

### Objetivo primario

Aumentar el volumen de leads calificados ingresados al pipeline comercial, con la expectativa de que entre 100 y 500 embajadores activos generen entre 50 y 200 referidos mensuales en pico de operación durante el primer año.

### Métricas críticas de éxito año uno

- **Mínimo aceptable:** 10 cierres referidos en los primeros 6 meses.
- **Señal clara de éxito:** 25 o más cierres referidos en los primeros 6 meses.
- **Salud del programa:** mínimo 15% de embajadores registrados generando actividad mensual.

### Principios de diseño no negociables

1. **Sistema configurable, no hardcoded.** Las recompensas, plazos, umbrales y reglas deben poder ajustarse por parámetro sin reescribir lógica. La alta gerencia podrá modificar tipo y monto de recompensas en cualquier momento sin impacto técnico.
2. **Aplicación propia como fuente de verdad.** La atribución embajador-referido vive exclusivamente en la base de datos propia alojada en Cloudways. HubSpot es CRM operacional para el equipo comercial, pero no es fuente crítica.
3. **Capa CRM reemplazable.** La arquitectura debe permitir sustituir HubSpot por otro CRM sin reescribir el sistema completo.
4. **Robustez sobre velocidad.** El programa prioriza estabilidad y defensibilidad legal sobre rapidez de lanzamiento.
5. **Multi-marca desde el día uno.** El sistema soporta nativamente Blue Diamond Construction Group y BDREX como marcas distintas dentro de un mismo programa.
6. **Trazabilidad completa.** Cada acción del embajador, referido y administrador queda registrada con IP, timestamp, dispositivo y contexto, para fines de auditoría legal y antifraude.

---

# BLOQUE A · DECISIONES CERRADAS LISTAS PARA CONSTRUIR

---

## A.1 · Alcance, Elegibilidad y Marcas

### Alcance inicial del programa

El programa aplica desde el día uno a todos los proyectos activos de la constructora primaria. La expectativa de impacto es que entre 5% y 15% de las ventas mensuales del primer año provengan del programa.

### Plazo objetivo de lanzamiento

1 a 3 meses desde el cierre del marco teórico. **Bandera C-01:** este plazo es probablemente irreal bajo el perfil actual de un solo desarrollador con asistencia de IA y exigencia de robustez sobre velocidad. Renegociación interna con la alta gerencia pendiente.

### Multi-marca: BDCG y BDREX

El embajador queda adscrito a la marca específica donde adquirió su inmueble. Si un embajador es cliente de proyectos en ambas constructoras, mantiene perfiles separados o un perfil consolidado con bandera multi-marca, decisión técnica menor que se toma en arquitectura. Cuando un embajador refiere a alguien que termina comprando en la constructora hermana, **la recompensa se acredita en su totalidad sin penalización ni reducción**.

### Elegibilidad como embajador

- Clientes con contrato firmado.
- Clientes con apartamento ya entregado.
- Empleados de la constructora: excluidos en MVP. Solo pueden ser embajadores si son también clientes.
- Familiares directos del embajador como referidos: permitidos con verificación adicional, especialmente cuando comparten domicilio.

### Elegibilidad para auto-referencia

**No bajo ninguna circunstancia.** Un embajador no puede referirse a sí mismo para una segunda compra. Si la alta gerencia decide en el futuro implementar incentivos por adquisición múltiple, será un programa separado, no parte de Embajadores.

### Restricciones por proyecto del embajador

Un embajador solo puede referir en los proyectos donde es cliente. La justificación es preservar la legitimidad del programa: el embajador habla con conocimiento de causa sobre lo que él mismo experimentó.

### Pérdida de elegibilidad

Si un embajador deja de cumplir condiciones (cancelación de su contrato original, sanción por fraude confirmado), pierde todos los referidos pendientes que aún no hayan llegado a estado de consolidación. Los referidos ya consolidados con recompensa entregada no se afectan.

---

## A.2 · Modelo de Atribución

### Métodos válidos de identificación

El sistema acepta como métodos válidos de identificación de un referido cualquiera de los siguientes:

- Enlace único del embajador.
- Código QR único del embajador.
- Declaración formal del referido en formulario digital, indicando quién lo refirió, cuando llega sin enlace previo.

En el tercer caso, el registro queda marcado como "pendiente de revisión por administrador" y se evalúa caso por caso antes de validar la atribución.

### Consentimiento del referido

**Obligatorio y explícito.** El referido debe completar formulario de registro y aceptar términos antes de ser considerado lead válido del programa. La aceptación se registra con IP, timestamp y dispositivo conforme Ley 126-02 sobre Comercio Electrónico.

### Datos mínimos del referido

- Nombre completo.
- Cédula o documento de identidad.
- Correo electrónico.
- Teléfono de contacto (sin verificación SMS obligatoria en MVP).
- Proyecto de interés.

### Quién decide en disputas

**El referido decide al registrarse.** Cuando dos embajadores reclaman al mismo prospecto, prevalece la elección del referido en el momento del registro. Si la disputa surge después del registro y no se resuelve dentro del plazo de 7 días, se aplica criterio de **primer registro digital**, sin más análisis.

### Ventana de atribución

**Indefinida hasta el cierre.** No hay vencimiento automático de la atribución del embajador sobre su referido mientras el referido siga en pipeline activo.

### Lead frío preexistente

Si un prospecto ya estaba en la base de datos como lead inactivo y ahora llega referido por un embajador, **prevalece el origen original** salvo que hayan transcurrido al menos **90 días** desde el último contacto activo. Pasados los 90 días, el prospecto puede ser reasignado al embajador.

### Lead originado por campaña pagada

**La campaña gana siempre.** Si un lead llegó originalmente por una campaña de marketing pagado y luego un embajador lo refiere, la atribución permanece con la campaña. No se acredita recompensa al embajador.

### Embajador no atribuido en disputas (Muro de Influencia)

Cuando dos embajadores compartieron el enlace al mismo prospecto pero solo uno gana la atribución, **el otro recibe notificación de no atribución y queda contabilizado en el "Muro de Influencia"**, una contabilidad interna de impacto secundario. Esto sirve para gamificación, datos de marketing y reducir la percepción punitiva. **Se implementa desde la primera versión del sistema.**

### Convertir referido en embajador

Un referido que se convierte en cliente puede ser invitado al programa como embajador, **con invitación manual**, no automática. Esto permite filtrar perfiles antes de ampliar la red.

### Cancelación o cambio de embajador post-registro

Pendiente de definición específica. Permitido en principio para evitar coerción del embajador sobre el referido, pero el flujo de cambio se diseñará con cautela para evitar fraude. **Bandera B-09.**

---

## A.3 · Estructura Económica y Recompensas

### Catálogo de recompensas habilitadas en MVP

1. **Notas de crédito al estado de cuenta** del embajador (recompensa por defecto).
2. **Descuentos en cuotas pendientes** del plan de pagos del embajador.
3. **Bienes físicos** como electrodomésticos o servicios de instalación.

Todas las recompensas se definen en USD con conversión a DOP al momento de entrega.

### Recompensa fija sin elección

El embajador conoce el tipo y monto exacto de su recompensa desde el momento del registro. **No hay elección entre opciones equivalentes**, lo que simplifica la operación, contabilidad y comunicación del programa.

### Recompensa para el referido

Coexiste con la del embajador, pero el referido puede declinar la suya si lo prefiere. La elección no afecta la recompensa del embajador.

### Tabla de segmentación por proyecto

| Segmento            | Rango de recompensa al embajador |
| ------------------- | -------------------------------- |
| Vivienda asequible  | USD 1,000 a USD 1,500            |
| Segmento intermedio | USD 2,000 a USD 2,500            |
| Lujo o premium      | USD 4,000 a USD 5,000            |

Esta tabla es **referencial inicial** y será ratificada por alta gerencia. Se diseña como parámetro configurable. **Bandera B-01.**

### Hito de entrega efectiva

**Firma de contrato más 60 días sin cancelación.** Durante esos 60 días, la recompensa figura como "ganada pero pendiente de consolidación" en el portal del embajador. Si el referido cancela durante ese período, la recompensa se anula completamente sin entrega.

### Recompensas acumulables

Permitidas a solicitud del embajador. Puede combinar varias recompensas pequeñas en una sola entrega mayor dentro del mismo año fiscal. **No transferibles a terceros bajo ninguna circunstancia.**

### Sin garantía post-entrega

Una vez entregada la recompensa tras los 60 días de consolidación, **no hay período adicional de revisión**. La entrega es definitiva salvo evidencia de fraude que active recuperación legal específica.

### Reconocimiento no monetario en MVP

- **Badges digitales** en el portal del embajador.
- **Felicitación en eventos corporativos** de la constructora.
- **Muro de Influencia** como contabilización de impacto secundario.

### Recompensas para alta actividad sin cierres

Sin reconocimiento adicional en MVP. La filosofía es que el programa premia resultados, no esfuerzo.

---

## A.4 · Antifraude y Detección

### Patrones automáticos de alerta desde día uno

1. Múltiples registros desde la misma IP en corto tiempo.
2. Coincidencia de apellido entre embajador y referido sin verificación previa.
3. Coincidencia de domicilio entre embajador y referido.
4. Uso de correos desechables o dominios temporales.
5. Cancelaciones recurrentes de referidos del mismo embajador.

### Comportamiento del sistema ante alerta

**No bloqueante.** El sistema permite el registro pero lo marca como pendiente de revisión por administrador. La revisión humana decide si se valida, suspende o investiga.

### Logs auditables ante sospecha

- IP de cada acción.
- Timestamp exacto.
- Tipo de dispositivo y navegador.
- Historial completo de interacciones del embajador.
- Historial completo de interacciones del referido.

### Sanciones por fraude confirmado

- **Colusión confirmada:** suspensión definitiva del programa, sin posibilidad de reintegro.
- **Múltiples alertas sin fraude confirmado:** notificación de advertencia sin restricción operativa.

### No marcado de dispositivos por privacidad

Decisión actual del Product Owner. **Bandera B-08:** revisar con asesor legal si la alternativa de marcado técnico anónimo del dispositivo (sin vínculo persistente al perfil sancionado) sería compatible con Ley 172-13 y útil para defensa antifraude.

### Comunicación pública de sanciones

**No se comunican públicamente.** Solo notificación interna al equipo y al embajador sancionado, para evitar riesgo legal y reputacional.

---

## A.5 · Gobernanza y Disputas

### Comité administrador del programa

Conformado por:

- Responsable de marketing (Product Owner).
- Gerente comercial.
- Representante de finanzas.
- Representante de legal.
- Gerente general como árbitro final.

**Frecuencia de reunión:** reactiva, solo cuando haya casos pendientes. No hay calendario fijo.

### Decisiones que requieren comité completo

- Suspensión de embajador por sospecha de fraude.
- Aprobación de recompensa fuera de tabla estándar.
- Aprobación de excepciones a casos especiales.

### Umbral para decisión autónoma del administrador

Aproximadamente USD 1,000. Bajo ese umbral, el administrador del programa decide solo. Por encima, escala al comité.

### Apelaciones del embajador

Permitidas **solo cuando el embajador presenta nueva evidencia** no considerada en la decisión original. Plazo del embajador para apelar: 15 días desde notificación. Plazo de respuesta de la gerencia: 15 días desde recepción de la apelación. **La apelación es evaluada por gerencia general directamente.**

### Canal único de disputas

**Correo electrónico** a una dirección dedicada. La disputa debe acompañarse de:

- Identificación del referido en cuestión.
- Descripción detallada del conflicto.
- Evidencia digital (capturas, mensajes).

### Comportamiento de la recompensa durante disputa

**Congelada hasta resolución.** No se entrega ni al primero ni al segundo embajador hasta que el caso se cierre.

### Plazo de resolución de disputa

**7 días desde recepción.** Si no hay resolución, se aplica criterio de primer registro digital y se cierra el caso.

### Comunicación al embajador investigado

**Solo cuando la investigación arroje resultado.** **Bandera B-07:** revisar con asesor legal si esto cumple con derecho de réplica bajo Ley 172-13. Mi recomendación es que se incorpore notificación previa cuando la investigación supere cierto umbral de gravedad.

### Comunicación al referido en disputas

Solo si su decisión es relevante para la resolución del caso.

### Documentación de casos

**Base de conocimiento interna estructurada y searchable**, sin pretensión de generar reglas automáticas. Solo referencia para criterios futuros del comité. Las decisiones del comité **no requieren acta firmada formalmente** caso por caso.

---

## A.6 · Marco Legal (Decisiones Cerradas)

### Naturaleza jurídica del embajador

Definido como **"cliente con beneficio promocional sin vínculo comercial adicional"**. Los Términos y Condiciones incluirán cláusula estándar declarando que el embajador no es corredor inmobiliario, no es empleado, no es contratista y no es representante de la empresa.

### Firma electrónica conforme Ley 126-02

**Sí, siempre con IP, fecha y hora registradas.** El acto de aceptación de los T&C constituye firma electrónica vinculante.

### Base legal para tratamiento de datos

- **Embajador:** consentimiento expreso al aceptar T&C.
- **Referido:** consentimiento expreso al registrarse en la landing page.

### Visibilidad del referido en portal del embajador

El embajador puede ver únicamente **nombre del referido y estado actual del proceso**. No accede a cédula, teléfono ni correo electrónico del referido.

### Plazo de conservación de datos

**12 meses desde último contacto** si el referido nunca se convierte en cliente.

### Solicitudes ARCO

**Formulario dedicado en el portal con SLA de respuesta documentado.**

### Cláusulas obligatorias en T&C

- Prohibición de hacer promesas falsas o exageradas en nombre de la empresa (cláusula general).
- Prohibición absoluta y sancionable de publicidad pagada con la marca.
- Prohibición de uso del nombre del embajador en materiales del programa.
- Prohibición de uso de imágenes oficiales en comunicaciones personales del embajador (con excepción del banco de materiales aprobados).
- Reservas de derecho de la empresa para rescindir la relación con el embajador con causa justificada documentada.

### Friends and Family Pricing

**Descartado.** Para evitar conflicto con clientes existentes que pagaron precio normal. La política de no retroactividad queda documentada en T&C originales como base de defensa ante reclamos.

### Validación externa de T&C

**Requerida antes del lanzamiento.** Los T&C finales serán revisados por asesor legal externo además del departamento legal interno.

### Cambios futuros a T&C

Aplicación automática a embajadores existentes con notificación informativa. Si el embajador no acepta, mantiene estatus actual hasta liquidar referidos pendientes y luego sale del programa.

---

## A.7 · Arquitectura Tecnológica

### Stack confirmado

- **Frontend:** Next.js.
- **Backend:** Node.js.
- **Base de datos:** relacional (MySQL o PostgreSQL).
- **Hosting:** Cloudways en MVP, evaluable si surgen limitaciones.
- **CRM operacional:** HubSpot Free.
- **WhatsApp:** Monetiza App con WhatsApp Business API integrado.
- **Email transaccional y campañas:** Brevo.

### Equipo

**Un solo desarrollador-Product Owner (Victor Olivero) usando Claude Code CLI** y herramientas de Claude para todo el ciclo de desarrollo, despliegue y mantenimiento.

### Rol de HubSpot

**CRM operacional donde trabajan los asesores comerciales**, no fuente de verdad. La fuente de verdad de la atribución embajador-referido vive exclusivamente en la base de datos propia.

### Capa CRM reemplazable

Principio fundamental del diseño. La integración con HubSpot se construye como capa abstracta, de modo que migrar a otro CRM no requiera reescribir el sistema.

### Generación de enlaces y QR

- Enlaces dinámicos vía redirector propio para resistir cambios futuros de dominio.
- QR generados al momento del registro del embajador y guardados en base de datos.
- **Sin personalización visual** del QR en MVP.

### Tracking de actividad de enlaces

- Cantidad total de clics por enlace.
- Origen geográfico aproximado del clic.
- Tipo de dispositivo del clic.
- Conversión de clic a registro.
- Tiempo entre clic y registro.

### Autenticación

- **Embajadores:** correo y contraseña en MVP.
- **2FA opcional para embajadores en MVP.**
- **2FA obligatorio para administradores desde el día uno.** Esto es ajuste recomendado a la decisión original. **Bandera C-04.**

### Encriptación

Campos críticos (cédula, contacto) encriptados en reposo dentro de la base de datos.

### Backups y recuperación

**Mínimo backups semanales.** Recomendación adicional como bandera operativa: hacer pruebas trimestrales de restauración para validar que los backups son funcionales.

### Observabilidad

- Sistema de monitoreo con alertas automáticas a responsables ante fallas críticas.
- Dashboard técnico permanente para visibilidad interna del estado del sistema.
- Logs centralizados para todas las integraciones (Monetiza App, Brevo, HubSpot).

### Mantenimiento

**Reactivo a incidentes** según decisión del Product Owner. **Bandera C-02:** se recomienda reservar bloque semanal fijo de mantenimiento preventivo para evitar acumulación de deuda técnica.

### Proceso de release

**Formal con ambiente de staging y aprobación previa antes de producción.**

### Diseño mobile-first y PWA

Decisión recomendada y aceptada implícitamente: el portal del embajador debe diseñarse mobile-first desde MVP, lo que permite migración a PWA en fase 2 sin rediseño.

### Plan ante caída de Monetiza App

Continuidad vía correo electrónico y notificaciones en portal hasta restablecimiento. No se contempla proveedor secundario de WhatsApp en MVP.

### Sin integraciones en MVP

- Sin SMS para validaciones críticas.
- Sin integración con pasarela de pago para validar consolidación.
- Sin API pública para terceros.
- Sin validación automática de cédula contra base oficial (mejora futura).

---

## A.8 · Operación, KPIs y Mejora Continua

### Dedicación operativa del Product Owner

**Más de 20 horas semanales** una vez en producción.

### Atención de primera línea a embajadores

**Equipo de servicio al cliente existente con capacitación.** El Product Owner no atiende consultas operativas básicas de embajadores.

### SLA de respuesta

- **Embajador:** 24 a 48 horas hábiles.
- **Referido:** 24 a 48 horas hábiles.

### Sin delegación a coordinador junior en MVP

Decisión del Product Owner. **Bandera C-03:** crea single point of failure. Mitigación recomendada: documentación de runbooks operativos desde el día uno.

### Dashboard semanal del Product Owner

Métricas de visualización obligatoria cada semana:

- Cantidad de embajadores activos.
- Cantidad de referidos nuevos en la semana.
- Tasa de conversión clic a registro.
- Cantidad de cierres referidos en la semana.
- Embajadores con cero actividad en 30 días.
- Casos de fraude detectados o sospechados.

### Reporte mensual a alta gerencia

Métricas de reporte ejecutivo:

- ROI total del programa.
- NPS del embajador.
- NPS del referido.
- Top embajadores por volumen.
- Distribución de cierres por proyecto.

### Indicador único de salud del programa

**Cantidad de embajadores activos generando referidos.** **Bandera C-05:** complementar con segundo indicador de outcome (cierres consolidados) para evitar falsa señal verde por actividad sin resultados.

### Umbrales de éxito y fracaso a 6 meses

- **Mínimo aceptable:** 10 cierres referidos.
- **Señal de éxito:** 25 o más cierres referidos.
- **Salud mínima:** 15% de embajadores activos sobre total registrados.

### Tolerancia al CAC superior

Aceptable temporalmente si el volumen crece, con revisión periódica.

### Tolerancia al fraude

**Cero. Cualquier caso confirmado dispara revisión completa del programa.**

### Ciclos de revisión

- **Mensual:** reporte ejecutivo ligero al Product Owner y alta gerencia.
- **Trimestral:** revisión profunda con Product Owner, departamento financiero y departamento comercial.

### Identificación de oportunidades de mejora

- Encuestas a embajadores activos (no en MVP).
- Análisis de logs y patrones de uso.
- Sugerencias del equipo comercial.

### Experimentación

**Pruebas A/B aceptadas desde el primer trimestre** sobre recompensas, mensajes y elementos de UI.

### Mínimo de datos para cambios mayores

**3 meses de operación con datos limpios** antes de hacer ajustes mayores al diseño del programa.

### Hoja de ruta post lanzamiento

Lineamientos sin compromiso formal. El roadmap se ajustará trimestralmente con base en datos.

---

# BLOQUE B · DECISIONES PENDIENTES DE VALIDACIÓN EXTERNA

Este bloque contiene decisiones que ya tienen una posición preliminar pero requieren ratificación de actores externos. Cada bandera incluye responsable sugerido, contexto y propuesta a validar.

---

## B.1 · Pendientes con Departamento de Finanzas

### B-01 · Tabla definitiva de recompensas por segmento

**Posición preliminar:** asequible USD 1,000–1,500 / intermedio USD 2,000–2,500 / lujo USD 4,000–5,000.  
**A validar:** sostenibilidad financiera contra margen de proyecto y CAC objetivo. Posibilidad de afinamiento del rango.  
**Responsable sugerido:** Departamento de finanzas + alta gerencia.

### B-02 · Tope anual acumulado por embajador para evitar reclasificación fiscal

**Posición preliminar:** sin límite de cierres pero posible tope acumulado de USD 5,000 anuales (referencial).  
**A validar:** desde qué monto la DGII podría considerar al embajador como receptor de ingresos comerciales recurrentes en lugar de ganador de promoción ocasional.  
**Responsable sugerido:** Departamento de finanzas + asesor fiscal.

### B-03 · Tratamiento contable de notas de crédito

**Posición preliminar:** indefinida.  
**Opciones a evaluar:** descuento comercial al cliente, gasto de marketing y promoción, bonificación por referido.  
**Responsable sugerido:** Departamento de finanzas.

### B-04 · Tratamiento contable de bienes físicos

**Posición preliminar:** indefinida.  
**Opciones a evaluar:** gasto de marketing y promoción, beneficio en especie sujeto a retención, costo de adquisición del cliente.  
**Responsable sugerido:** Departamento de finanzas.

### B-05 · Comprobante fiscal por monto

**Posición preliminar:** indefinida.  
**A validar:** desde qué monto en USD se requiere emisión de comprobante fiscal a nombre del embajador.  
**Responsable sugerido:** Departamento de finanzas.

### B-06 · Retención fiscal en origen

**Posición preliminar:** indefinida.  
**A validar:** si la legislación dominicana obliga a retención sobre las recompensas y desde qué monto.  
**Responsable sugerido:** Departamento de finanzas.

---

## B.2 · Pendientes con Departamento Legal Interno

### B-07 · Notificación previa al embajador investigado

**Posición preliminar:** "solo cuando la investigación arroje resultado".  
**Recomendación:** evaluar si esto cumple con derecho de réplica bajo Ley 172-13. Posiblemente conviene notificación previa cuando la investigación supere cierto umbral de gravedad.  
**Responsable sugerido:** Departamento legal interno.

### B-08 · Marcado técnico anónimo de dispositivos antifraude

**Posición preliminar:** "no marcar dispositivos por privacidad".  
**Recomendación:** evaluar si marcado técnico anónimo (sin vínculo persistente al perfil sancionado) es compatible con Ley 172-13 y útil para defensa antifraude.  
**Responsable sugerido:** Departamento legal interno.

### B-09 · Cancelación o cambio de embajador post-registro

**Posición preliminar:** permitido en principio, mecánica por definir.  
**A validar:** flujo específico que permita la cancelación pero blinde contra fraude o coerción.  
**Responsable sugerido:** Departamento legal + Product Owner.

### B-10 · Aviso visible al referido sobre visibilidad de sus datos

**Posición preliminar:** "solo en política de privacidad general".  
**Recomendación firme:** agregar línea visible en el formulario de registro junto al checkbox: "Entiendo que [Nombre del Embajador] podrá ver mi nombre y el estado de mi proceso en su panel privado." Costo cero, blindaje significativo del consentimiento.  
**Responsable sugerido:** Departamento legal interno.

### B-11 · Disclaimer obligatorio sobre Bono Vivienda y CONFOTUR

**Posición preliminar:** "solo regla en T&C sin enforcement adicional".  
**Recomendación firme:** agregar disclaimer visible en la landing page del referido indicando que beneficios estatales como Bono Vivienda y CONFOTUR están sujetos a aprobación gubernamental y no son garantizados por la constructora. Costo cero, riesgo legal alto si se omite.  
**Responsable sugerido:** Departamento legal interno.

### B-12 · Acuse de recibo digital del embajador al recibir recompensa

**Posición preliminar:** indefinida.  
**A validar:** desde qué monto en USD requerir firma digital de acuse, qué tipo de evidencia legal y contable requiere finanzas y legal.  
**Responsable sugerido:** Departamento legal + finanzas.

### B-13 · Recuperación de recompensas en bienes físicos por sospecha de fraude

**Posición preliminar:** uso de penalidad de cancelación del referido como fuente secundaria.  
**Recomendación:** las penalidades de cancelación inmobiliaria están escritas para resarcir a la constructora por costos de oportunidad, no para subsidiar marketing. Evaluar si conviene tratarlas como fuente secundaria de recuperación en orden lógico (primero recuperación directa, luego imputación a penalidad).  
**Responsable sugerido:** Departamento legal + finanzas.

### B-14 · Inclusión explícita en T&C de responsabilidad fiscal del embajador

**Posición preliminar:** "solo si asesor legal lo recomienda".  
**A validar:** redacción específica recomendada por asesor legal externo.  
**Responsable sugerido:** Asesor legal externo.

---

## B.3 · Pendientes con Asesor Legal Externo

### B-15 · Validación final integral de los Términos y Condiciones

**Acción requerida:** revisión completa del documento T&C antes del lanzamiento, incorporando todas las decisiones del Bloque A y resolviendo las banderas B-07 a B-14.  
**Responsable sugerido:** Asesor legal externo especializado en contratación inmobiliaria y protección de datos en RD.

### B-16 · Designación funcional de responsable de privacidad

**Posición preliminar:** "no es prioritario en MVP".  
**Recomendación:** la Ley 172-13 obliga a tener canal claro para ejercer derechos ARCO. Aunque el rol no se publique como cargo formal, debe existir un responsable funcional documentado internamente. Puede ser el mismo Product Owner durante MVP.  
**Responsable sugerido:** Product Owner + asesor legal externo.

---

## B.4 · Pendientes con Alta Gerencia

### B-17 · Definición final de recompensas específicas

**Contexto:** la mecánica del programa está cerrada y diseñada como configurable. Las recompensas específicas (qué se entrega, en qué proyectos, en qué monto exacto) son decisión de alta gerencia.  
**Estado actual:** la alta gerencia aún no ha respondido con definición específica.  
**Estrategia:** el sistema se construye con tabla referencial cargada como parámetro. Cuando la alta gerencia decida, se actualiza el parámetro sin tocar código.  
**Responsable sugerido:** Alta gerencia BDCG y BDREX.

### B-18 · Renegociación de plazo de lanzamiento

**Contexto:** plazo objetivo de 1 a 3 meses con un solo desarrollador y exigencia de robustez.  
**Recomendación:** evaluar realismo del plazo y, si se sostiene, decidir explícitamente qué cede en alcance del MVP.  
**Responsable sugerido:** Product Owner + alta gerencia.

---

# BLOQUE C · BANDERAS OPERATIVAS Y DE GOBERNANZA

Este bloque contiene riesgos identificados, tensiones de diseño y disciplinas operativas que requieren atención del Product Owner antes y durante la operación del programa.

---

## C-01 · Plazo de lanzamiento probablemente irreal

**Riesgo:** la combinación de "1 a 3 meses para lanzar" + "robustez sobre velocidad" + "un solo desarrollador" + "exigencia de seguridad y observabilidad" no es realista.  
**Acción:** renegociar internamente con alta gerencia. Definir explícitamente qué cede: alcance del MVP, plazo o nivel de robustez.  
**Mitigación:** identificar funcionalidad mínima para lanzamiento controlado a un grupo cerrado de embajadores antes de apertura general.

## C-02 · Mantenimiento reactivo bajo único responsable

**Riesgo:** sin bloque preventivo de mantenimiento, la deuda técnica se acumula y los incidentes ocurren cuando el responsable no está disponible.  
**Acción:** reservar bloque semanal fijo de mantenimiento preventivo, aunque sea corto. Disciplina de calendario, no recursos.

## C-03 · Single point of failure operacional

**Riesgo:** Product Owner es único responsable técnico y operativo. Sin delegación a coordinador junior. Si se enferma, vacaciona o cambia de prioridad, el programa se detiene.  
**Acción:** documentar runbooks operativos desde el día uno: cómo procesar disputa, cómo aprobar cierre, cómo responder a incidente, cómo gestionar baja de embajador. Cualquier persona con acceso debe poder ejecutar la operación básica leyendo documentación.

## C-04 · Autenticación de administradores

**Riesgo:** sin 2FA obligatorio para administradores, una cuenta comprometida da acceso a todos los datos personales de embajadores y referidos. Bajo Ley 172-13 esto coloca a la empresa en posición vulnerable ante incidente.  
**Acción:** **2FA obligatorio para todos los roles administradores desde el día uno.** Implementación de bajo costo con Claude Code, defensa significativa.

## C-05 · Métrica única de actividad sin métrica de outcome

**Riesgo:** "embajadores activos generando referidos" mide actividad, no resultado. El indicador puede estar verde con muchos embajadores activos pero pocos cierres reales.  
**Acción:** complementar con segundo indicador: cierres consolidados en el mes. Reportar siempre los dos juntos. La actividad sin cierres es ruido caro.

## C-06 · Verificación documentada de límites reales de HubSpot Free

**Riesgo:** asumir capacidad ilimitada de HubSpot Free puede llevar a sorpresas operativas. El plan tiene límites estrictos en automatización, propiedades personalizadas, workflows y uso de API, aunque sea generoso en cantidad de contactos.  
**Acción:** verificar y documentar los límites exactos del plan actual antes de cerrar arquitectura. Decidir qué piezas dependen críticamente de HubSpot y cuáles no.

## C-07 · Diseño mobile-first como requerimiento no negociable

**Riesgo:** un portal pensado para escritorio pierde efectividad en dispositivos móviles, que es donde los embajadores van a trabajar la mayor parte del tiempo. Convertir después es costoso.  
**Acción:** mobile-first como requerimiento de diseño desde el primer wireframe. Esto facilita migración a PWA en fase 2.

## C-08 · Banco de materiales aprobados como activo crítico

**Riesgo:** la decisión de no permitir uso de imágenes oficiales libres reduce la efectividad del programa si no hay alternativa estructurada. El embajador necesita material para compartir.  
**Acción:** crear "banco de materiales aprobados" dentro del portal del embajador con renders, videos cortos y flyers diseñados específicamente para compartir. El embajador no usa imágenes libres, usa materiales del banco.

## C-09 · Trade-off aceptado: control de marca sobre viralidad

**Trade-off:** la decisión de no permitir uso del nombre del embajador en materiales corporativos protege la marca pero impide marketing tipo "Juan Pérez ya invitó a 5 amigos, ¿y tú?", que es uno de los motores virales más efectivos en programas de referidos.  
**Aceptado:** el Product Owner prioriza control sobre viralidad. Esta decisión se puede revisar en fase 2 si los datos lo justifican.

## C-10 · Pruebas trimestrales de restauración de backups

**Riesgo:** backups que no se prueban son backups que no existen. Restaurar por primera vez en una crisis es la receta para descubrir que el respaldo estaba corrupto.  
**Acción:** disciplina trimestral de prueba de restauración en ambiente de staging.

## C-11 · Ausencia de encuestas de satisfacción en MVP

**Riesgo:** sin NPS ni encuestas de satisfacción durante MVP, se pierde la fuente principal de feedback cualitativo del embajador y referido. El Product Owner depende exclusivamente de logs y de sugerencias del equipo comercial.  
**Acción:** considerar al menos una encuesta corta automatizada al cierre exitoso de un referido (al embajador) y al primer mes del referido en el sistema. Bajo costo de implementación, alto valor de información.

## C-12 · Changelog mínimo aunque no sea prioritario

**Riesgo:** sin changelog, los cambios al sistema y a las reglas no quedan trazados. Auditoría dificultada, comunicación al embajador inconsistente.  
**Acción:** mantener changelog interno mínimo (no necesariamente público) con cada cambio operativo o de reglas, fechas y motivo. Disciplina de documentación.

---

# Tensiones del Diseño y Trade-offs Aceptados

Esta sección documenta tensiones inherentes al diseño que el Product Owner ha resuelto explícitamente. No son banderas a resolver, son decisiones aceptadas con plena conciencia del costo asociado.

## Tensión 1 · Robustez sobre velocidad con equipo de uno

El Product Owner ha decidido priorizar robustez técnica sobre rapidez de lanzamiento, pese a ser único desarrollador con asistencia de IA. El costo aceptado es que el plazo de 1 a 3 meses muy probablemente se extiende a 4 a 6 meses para alcanzar el nivel de robustez exigido.

## Tensión 2 · Control de marca sobre viralidad

Las restricciones sobre uso del nombre del embajador y de imágenes oficiales protegen la marca a costo de sacrificar palancas virales conocidas. El Product Owner ha aceptado esta limitación. Si los datos del primer trimestre muestran tasa de difusión inferior a la esperada, esta decisión queda abierta a revisión.

## Tensión 3 · Recompensa fija sin elección sobre flexibilidad

La recompensa fija sin opciones de elección por parte del embajador simplifica drásticamente la operación, contabilidad y comunicación. El costo es que pierde la palanca motivacional de personalización. Aceptado por simplicidad operativa con un solo responsable.

## Tensión 4 · Indicador único de actividad sobre indicador compuesto

El Product Owner prefiere métrica única simple ("embajadores activos generando referidos") sobre indicador ponderado compuesto. Esto facilita comunicación a alta gerencia pero crea riesgo de falsa señal. Mitigación: bandera C-05 propone complementar con métrica de cierres consolidados.

## Tensión 5 · Mantenimiento reactivo sobre mantenimiento preventivo

El Product Owner ha decidido reservar capacidad solo cuando aparezcan incidentes. La disciplina de mantenimiento preventivo queda como bandera C-02 a discreción del Product Owner.

## Tensión 6 · Sin escalamiento operativo en MVP

La decisión de no delegar operación a coordinador junior mantiene control total pero crea single point of failure. El Product Owner asume el riesgo de cuello de botella personal a cambio de visión completa de la operación.

---

# Riesgos Identificados con Mitigación Propuesta

| ID   | Riesgo                                          | Probabilidad | Impacto | Mitigación                                               |
| ---- | ----------------------------------------------- | ------------ | ------- | -------------------------------------------------------- |
| R-01 | Plazo de lanzamiento incumplido                 | Alta         | Medio   | Renegociar alcance MVP con alta gerencia                 |
| R-02 | Comprometido un administrador                   | Media        | Alto    | 2FA obligatorio + monitoreo de accesos                   |
| R-03 | HubSpot alcanza límite no anticipado            | Media        | Medio   | Capa CRM reemplazable + verificación previa de límites   |
| R-04 | Demanda de protección de datos                  | Baja         | Alto    | Validación legal externa + aviso visible al referido     |
| R-05 | Demanda por publicidad engañosa (Bono Vivienda) | Media        | Alto    | Disclaimer en landing + cláusula clara en T&C            |
| R-06 | Reclasificación fiscal de embajadores           | Media        | Alto    | Tope anual definido por finanzas                         |
| R-07 | Caída prolongada de Monetiza App                | Baja         | Medio   | Continuidad vía email + portal                           |
| R-08 | Pérdida de datos sin backup funcional           | Baja         | Crítico | Pruebas trimestrales de restauración                     |
| R-09 | Embajador único responsable indisponible        | Media        | Alto    | Runbooks operativos documentados                         |
| R-10 | Fraude por colusión no detectada                | Media        | Medio   | Cinco patrones automáticos + revisión humana             |
| R-11 | Disputa legal entre embajadores                 | Baja         | Medio   | Comité con plazos claros + criterio de tiebreaker        |
| R-12 | Programa sin tracción a 6 meses                 | Media        | Alto    | Umbrales claros (10 cierres mínimo) + análisis de causas |

---

# Próximos Pasos Inmediatos

## Paso 1 · Validación del Marco Teórico

Revisión de este documento por:

- Departamento legal interno: foco en banderas B-07 a B-14.
- Departamento de finanzas: foco en banderas B-01 a B-06.
- Alta gerencia BDCG y BDREX: foco en banderas B-17 y B-18.
- Asesor legal externo: revisión integral pre-lanzamiento (bandera B-15).

**Plazo sugerido:** 2 a 3 semanas en paralelo.

## Paso 2 · Rediseño de Journeys

Con el marco teórico validado, se procede a rediseñar los cinco Journeys originales del documento `Propuesta_Journey_Proyecto_Embajadores.pdf`, alineándolos con todas las decisiones de los Bloques A y B. Algunos cambios anticipados:

- Journey 1 (Lanzamiento): incorporar consentimiento expreso explícito y firma electrónica con metadata.
- Journey 2 (Embajador): incorporar Muro de Influencia, badges, banco de materiales aprobados, vista limitada del referido.
- Journey 3 (Referido): incorporar disclaimer de Bono Vivienda, aviso de visibilidad de datos al embajador, mecanismo de elección del embajador en disputas.
- Journey 4 (Asesor Comercial): mantener en HubSpot con etiquetas claras, definir flujo de actualización de estado.
- Journey 5 (Administración): incorporar dashboard de alertas antifraude, flujo de aprobación de cierres, gestión de comité.

**Plazo sugerido:** 1 a 2 semanas.

## Paso 3 · Definición de Arquitectura Técnica Detallada

Con journeys cerrados, se especifica:

- Modelo de datos relacional.
- Endpoints API internos.
- Flujos de integración con HubSpot, Monetiza App y Brevo.
- Diseño mobile-first del portal.
- Esquema de seguridad (2FA admins, encriptación, logs auditables).
- Plan de observabilidad y alertas.
- Plan de backups y recuperación.

**Plazo sugerido:** 2 a 3 semanas.

## Paso 4 · Redacción de Términos y Condiciones

Con journeys y arquitectura cerrados, se redactan los T&C definitivos incorporando todas las cláusulas del Bloque A.6 y las que resulten de las validaciones del Bloque B. Se envían a asesor legal externo para revisión.

**Plazo sugerido:** 2 semanas + 2 semanas de revisión legal.

## Paso 5 · Desarrollo del MVP

Construcción del sistema con asistencia de Claude Code, siguiendo el proceso formal de release con staging.

**Plazo sugerido:** depende del alcance final del MVP renegociado con alta gerencia.

---

## Glosario Mínimo

**Embajador:** cliente con contrato firmado o apartamento entregado que se inscribe voluntariamente al programa para referir a su círculo cercano.

**Referido:** prospecto introducido al pipeline comercial mediante el enlace, QR o declaración formal de un embajador.

**Atribución:** vínculo formal entre embajador y referido registrado en la base de datos de la aplicación propia.

**Consolidación:** estado en que la recompensa pasa de "ganada" a "pagable" tras cumplirse 60 días desde firma de contrato del referido sin cancelación.

**Muro de Influencia:** contabilización interna de embajadores no atribuidos en disputas, para gamificación y datos de marketing.

**Comité:** grupo conformado por marketing, comercial, finanzas, legal y gerencia general que decide sobre casos no rutinarios y aprobaciones especiales.

**Single point of failure:** dependencia operacional de una sola persona o sistema cuya indisponibilidad detiene la operación completa.

**Runbook:** documentación operativa paso a paso que permite a una persona ejecutar un procedimiento sin conocimiento previo del sistema.

**Mobile-first:** principio de diseño que prioriza la experiencia en dispositivos móviles desde la primera versión.

---

**Fin del Documento Maestro · Versión 1.0**

_Este documento será actualizado conforme se cierren las banderas del Bloque B y se incorporen las decisiones de la fase de rediseño de Journeys._
