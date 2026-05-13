# Journey J09 · Cancelación del Referido y Manejo de Recompensa

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Manejo de cancelación post-cierre  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo se procesa la cancelación de un referido que ya firmó contrato (lo que disparó el inicio de la consolidación de la recompensa al embajador) y cómo se gestiona la recompensa asociada según la etapa en que ocurra la cancelación. Cubre tanto la cancelación durante el período de consolidación de 60 días como la cancelación posterior a la entrega de la recompensa, con criterios diferenciados.

## Actores Involucrados

- **Referido:** quien decide cancelar su contrato.
- **Asesor comercial:** primer receptor de la cancelación, responsable de documentar.
- **Departamento de finanzas:** procesa implicaciones contables y, si aplica, la penalidad de cancelación.
- **Departamento legal:** consulta para casos sospechosos o complejos.
- **Embajador:** receptor de la comunicación sobre la situación de su recompensa.
- **Administrador del programa:** evalúa caso y decide tratamiento.
- **Comité administrador:** interviene en casos sospechosos de fraude por cancelación.

## Pre-condiciones

- Referido firmó contrato y el sistema está procesando la recompensa (estado "En consolidación 60 días" o "Entregada").
- Asesor comercial recibe la notificación de cancelación y la documenta en HubSpot.
- Mecanismo de recuperación de recompensas en bienes físicos definido (bandera B-13 cerrada).

---

## Flujo Paso a Paso

### Paso 1 · Notificación de Cancelación

El referido comunica al asesor comercial su decisión de cancelar. Esto puede ocurrir por:

- Llamada telefónica al asesor.
- WhatsApp al asesor.
- Visita presencial.
- Correo formal.
- En casos formales, comunicación escrita firmada (cuando hay penalidad legal involucrada).

El asesor recibe la cancelación, documenta el motivo y procede según procedimiento comercial estándar de la constructora (que es independiente del programa Embajadores).

### Paso 2 · Cambio de Estado en HubSpot

El asesor mueve el lead a estado **"Cancelado o no procede"** en HubSpot, con campo de razón documentado:

Categorías sugeridas de razón de cancelación:

- Cambio de situación financiera del referido.
- Cambio de planes personales (mudanza, cambio de prioridades).
- Insatisfacción con el proyecto o la atención.
- Encontró mejor opción en otra constructora.
- Razones familiares.
- Otra (con detalle libre).

### Paso 3 · Sincronización Inmediata con Aplicación Propia

A diferencia de cambios de estado rutinarios que se sincronizan semanalmente, **la cancelación post-firma de contrato es un evento crítico que dispara sincronización inmediata** (Marco A.5).

La aplicación propia recibe el evento y:

1. Identifica que el referido tiene recompensa asociada al embajador.
2. Determina la etapa actual de la recompensa: "En consolidación", "Lista para entrega", "Entregada", "Cerrada".
3. Activa el flujo correspondiente según la etapa.
4. Notifica al administrador del programa.

### Paso 4 · Ramificación Según Etapa de la Recompensa

#### Camino A · Cancelación Durante Consolidación (Día 1 al 60 desde firma)

Este es el camino más simple y el más alineado con el marco teórico.

**Acciones inmediatas:**

1. La recompensa pasa de estado "En consolidación" a estado **"Anulada por cancelación del referido"**.
2. **No se entrega ninguna recompensa** (Marco A.3: anulación completa sin entrega durante consolidación).
3. Se notifica al embajador con comunicación empática:
   > "Hola [Embajador]. Lamentablemente [Nombre del Referido] decidió cancelar su contrato durante el período de consolidación. Por las reglas del programa, la recompensa asociada no se entregará. Sigue compartiendo con otros amigos, ¡tenemos confianza en ti!"
4. Se actualiza el estado en el portal del embajador: el referido pasa a sección "Referidos no concretados" y la recompensa se marca como anulada.
5. Se documenta el caso para análisis de patrones.

**Validación antifraude paralela:** el sistema verifica si este patrón es recurrente para el embajador. Si es la tercera o más cancelación de referidos del mismo embajador en plazo corto, se activa alerta antifraude (Marco A.4) y el caso pasa a J08.

#### Camino B · Cancelación Después del Día 60 Pero Antes de Entrega Efectiva

Si la cancelación ocurre tras los 60 días pero la recompensa aún no se entregó (porque finanzas estaba procesando la orden), el caso es operativamente similar al Camino A pero técnicamente delicado.

**Análisis:** según el Marco A.3, una vez completados los 60 días sin cancelación, la recompensa pasa a "Lista para entrega". El marco no contempla explícitamente este caso intermedio.

**Decisión recomendada:** si la cancelación ocurre antes de que la entrega se haya ejecutado, se aplica la misma regla del Camino A: anulación completa. El argumento es que la recompensa aún no se entregó efectivamente.

**Excepción:** si el embajador ya recibió notificación formal de "Recompensa lista para entrega" y razonablemente esperaba recibirla, se evalúa caso por caso. Si la cancelación parece de buena fe del referido (no fraude), el comité puede decidir entregar la recompensa por equidad. Si hay sospecha de fraude, se anula y se investiga.

#### Camino C · Cancelación Después de Entrega de la Recompensa

Este es el camino más complejo y donde el riesgo de fraude por colusión es mayor. El Marco A.3 establece que **una vez entregada, la recompensa es definitiva salvo evidencia de fraude**.

**Evaluación inicial del administrador:**

- ¿Cuánto tiempo pasó entre la entrega y la cancelación?
- ¿La razón de cancelación es plausible y documentada?
- ¿Hay indicios de colusión entre embajador y referido?
- ¿El patrón se repite con este embajador?

**Outcomes posibles:**

**C.1 · Cancelación Legítima (sin fraude)**
La recompensa se mantiene. No hay reversión. Se documenta el caso.

Comunicación al embajador:

> "Hola [Embajador]. [Referido] decidió cancelar su contrato. Como tu recompensa ya fue entregada y procesada, no se afecta. Lamentamos la situación pero no impacta tu participación en el programa."

**C.2 · Cancelación Sospechosa de Fraude**
Si hay indicios de colusión, el caso se eleva a investigación formal (J08). La recompensa entregada queda en estado **"En investigación"** hasta resolución.

**C.3 · Fraude Confirmado**
Si la investigación de J08 confirma fraude, se activa el flujo de recuperación según bandera B-13:

- Solicitud formal de devolución al embajador.
- Si la recompensa fue nota de crédito o descuento de cuotas, se revierte contablemente al estado de cuenta del embajador.
- Si fue bien físico, se solicita devolución o se evalúa compensación con penalidad de cancelación del referido.
- Sanción al embajador según J08 (suspensión definitiva por colusión).

### Paso 5 · Manejo de la Penalidad de Cancelación del Referido

Independientemente del programa Embajadores, las constructoras tienen políticas internas de penalidad por cancelación de contrato. Esta penalidad **no es parte del programa Embajadores**, pertenece al departamento comercial y financiero del proyecto.

**Sin embargo (Marco bandera B-13):** se exploró la idea de usar la penalidad para cubrir costos del embajador en caso de fraude. La nota del marco aclara:

> Las penalidades de cancelación inmobiliaria están escritas para resarcir a la constructora por costos de oportunidad, no para subsidiar marketing. Se recomienda tratarlas como fuente secundaria de recuperación en orden lógico: primero recuperación directa, luego imputación a penalidad si hay autorización legal y financiera.

**Implementación recomendada:** si en el caso C.3 la recuperación directa al embajador falla y los montos son significativos, el comité puede solicitar al departamento financiero evaluar imputación contra la penalidad del referido, siempre con autorización del departamento legal.

### Paso 6 · Comunicación al Embajador

Las comunicaciones varían según el camino:

**Camino A (consolidación):** mensaje empático, sin entrega de recompensa, motivación a seguir.

**Camino B (post-60 días pero pre-entrega):** mensaje claro con razón, decisión documentada.

**Camino C.1 (post-entrega legítima):** mensaje informativo, sin reversión.

**Camino C.2 (post-entrega sospechosa):** mensaje formal:

> "Estimado [Embajador], hemos detectado una situación con el referido [Nombre] que requiere revisión. La recompensa entregada queda temporalmente en estado de revisión administrativa. Te contactaremos con más información en los próximos días."

**Camino C.3 (fraude confirmado):** se conecta con J08 y la comunicación se hace según ese journey.

### Paso 7 · Actualización del Portal del Embajador

En todos los casos, el portal se actualiza:

- El referido cancelado pasa a sección "Referidos no concretados" con razón documentada (sin detalle privado del referido).
- La recompensa asociada cambia de estado según el camino.
- Si fue Camino C.3 con reversión, el monto entregado se descuenta del acumulado del embajador.

### Paso 8 · Análisis de Patrones

El sistema agrega métricas de cancelación para identificar patrones:

- Tasa de cancelación post-firma por embajador (alerta si supera promedio significativamente).
- Tiempo promedio entre firma y cancelación.
- Razones más frecuentes de cancelación.
- Correlación entre razón de cancelación y embajador (alerta si un embajador tiene múltiples referidos cancelando por la misma razón sospechosa).

Estas métricas alimentan el dashboard del Product Owner y se reportan trimestralmente al comité.

### Paso 9 · Cierre del Caso

Una vez procesada la cancelación y la decisión sobre la recompensa, el caso se cierra:

- Estado final del referido: "Cancelado".
- Estado final de la recompensa: "Anulada", "Mantenida" o "Revertida" según camino.
- Documentación en base de conocimiento si el caso fue significativo.
- Métricas actualizadas.

---

## Estados del Sistema y Transiciones

| Estado de la Recompensa                  | Acción que dispara la transición    | Estado siguiente                         |
| ---------------------------------------- | ----------------------------------- | ---------------------------------------- |
| En consolidación 60 días                 | Referido cancela en este período    | Anulada por cancelación                  |
| Lista para entrega                       | Referido cancela antes de ejecución | Anulada o entregada según evaluación     |
| Entregada o Cerrada                      | Referido cancela posteriormente     | En revisión por cancelación post-entrega |
| En revisión por cancelación post-entrega | Cancelación legítima                | Mantenida (sin cambio)                   |
| En revisión por cancelación post-entrega | Cancelación sospechosa              | En investigación (J08)                   |
| En investigación (J08)                   | Fraude confirmado                   | Revertida según bandera B-13             |
| En investigación (J08)                   | Sin evidencia de fraude             | Mantenida                                |

---

## Comunicaciones del Journey

| Momento                                | Canal           | Destinatario | Plantilla                                |
| -------------------------------------- | --------------- | ------------ | ---------------------------------------- |
| Cancelación durante consolidación      | Correo + Portal | Embajador    | Empática con motivación a seguir         |
| Cancelación pre-entrega                | Correo + Portal | Embajador    | Informativa con justificación            |
| Cancelación post-entrega legítima      | Portal          | Embajador    | Informativa breve                        |
| Cancelación post-entrega sospechosa    | Correo formal   | Embajador    | Aviso de revisión                        |
| Fraude confirmado y reversión          | Correo formal   | Embajador    | Notificación con detalle (vincula a J08) |
| Solicitud de devolución de bien físico | Correo formal   | Embajador    | Detalle de procedimiento                 |

---

## Reglas del Marco Teórico Aplicables

- **A.3 Hito de consolidación:** firma de contrato + 60 días sin cancelación.
- **A.3 Anulación durante consolidación:** completa sin entrega.
- **A.3 Sin garantía post-entrega:** una vez entregada, definitiva salvo fraude.
- **A.4 Patrón de cancelaciones recurrentes:** alerta antifraude del marco.
- **A.5 Sincronización inmediata para eventos críticos:** firma de contrato y cancelación post-firma.
- **A.5 Recompensa congelada durante investigación.**
- **B-13 Recuperación de recompensas en bienes físicos:** mecanismo a definir con legal y finanzas.

---

## Métricas y Eventos a Trackear

- **Cantidad de cancelaciones post-firma por mes.**
- **Tasa de cancelación post-firma** vs cierres totales.
- **Tiempo promedio entre firma y cancelación.**
- **Distribución por etapa de cancelación:**
  - Durante consolidación.
  - Pre-entrega.
  - Post-entrega.
- **Razones documentadas** y distribución.
- **Tasa de cancelación sospechosa** (que se eleva a J08).
- **Tasa de fraude confirmado** sobre cancelaciones post-entrega.
- **Recompensas anuladas durante consolidación** (impacto presupuestario evitado).
- **Recompensas revertidas post-entrega** (costo de fraude).

---

## Casos Especiales y Excepciones

### Cancelación por causa externa comprobada (fallecimiento, enfermedad grave, fuerza mayor)

Si la razón de cancelación está fuera del control del referido y es documentable (fallecimiento, enfermedad grave, mudanza forzada por trabajo), el comité puede evaluar mantener la recompensa al embajador como gesto de buena fe, especialmente si está en consolidación.

**Esto es excepción al marco general,** que establece anulación durante consolidación. Requiere autorización del comité y documentación detallada del caso. No genera precedente automático.

### Cancelación parcial (downsizing del contrato)

Si el referido no cancela completamente sino que reduce su compromiso (cambia a un apartamento más pequeño, modifica el plan de pagos), no se considera cancelación. La recompensa al embajador puede ajustarse proporcionalmente o mantenerse según el caso, decisión del comité.

### Cancelación mutua (referido y constructora deciden cancelar)

Si la constructora decide cancelar el contrato del referido por razones de la constructora (problema legal del proyecto, etc.), no es cancelación del referido. La recompensa al embajador se mantiene si estaba consolidada o entregada. Si estaba en consolidación, el comité evalúa.

### Múltiples cancelaciones del mismo embajador en corto plazo

Si un embajador tiene 3 o más cancelaciones de sus referidos en un mes, el sistema activa alerta antifraude automáticamente. El caso se eleva a investigación J08 aunque cada cancelación individual parezca legítima. Los patrones agregados son señal de colusión sistemática.

### Referido que reactiva su contrato después de cancelar

Si el referido cancela y luego decide reactivar el contrato dentro de un plazo razonable (ej. 30 días), el caso se evalúa:

- Si la recompensa al embajador ya fue anulada, ¿se reactiva?
- Si nunca se entregó, ¿se reinicia el período de consolidación o se respeta la línea original?

**Recomendación:** se reactiva la recompensa con nuevo período de consolidación de 60 días desde la nueva firma, no desde la original. El comité puede definir excepciones.

### Embajador suspendido durante el período de consolidación de un referido

Si el embajador es suspendido por fraude (J08) durante la consolidación de un referido que no es parte de la investigación, la recompensa se anula automáticamente al confirmarse la suspensión. El referido sigue su curso comercial normal.

### Cancelación del referido post-entrega cuando el embajador ya está suspendido por otra razón

Si el embajador ya fue suspendido (por otro caso) y aparece cancelación post-entrega de un referido legítimo, la recompensa entregada se mantiene. La suspensión del embajador no se revierte por esta cancelación, ya que la causa de suspensión es independiente.

### Cancelación que coincide con disputa abierta sobre el referido

Si hay disputa abierta (J07) y el referido cancela, la disputa pierde objeto. La recompensa se anula sin necesidad de resolver la disputa. Los embajadores en disputa reciben notificación cerrando ambos procesos simultáneamente.

---

## Banderas del Marco Vinculadas

- **B-04:** tratamiento contable de bienes físicos. Crítico para el flujo de reversión en Camino C.3.
- **B-13:** recuperación de recompensas en bienes físicos. Mecanismo principal del Camino C.3.
- **A.3 y A.4:** reglas centrales de consolidación y antifraude.
- **C-03:** runbooks operativos para procesar cancelaciones cuando el Product Owner no está disponible.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[REFERIDO COMUNICA CANCELACIÓN AL ASESOR]
                │
                ▼
[ASESOR DOCUMENTA EN HUBSPOT]
                │
                ▼
[SINCRONIZACIÓN INMEDIATA A APP PROPIA]
                │
                ▼
   ¿En qué etapa está la recompensa?
                │
   ┌────────────┼────────────┬───────────────┐
   │            │            │               │
   ▼            ▼            ▼               ▼
En            Lista        Entregada      Cerrada
consoli-      para         (no aún        (cerrada
dación        entrega      cerrada)       hace tiempo)
               │
   │           │            │               │
   ▼           ▼            ▼               ▼
ANULACIÓN   Evaluación    Evaluación     Evaluación
COMPLETA    administra-   de fraude       de fraude
            tiva
   │           │            │               │
   │           │      ┌─────┼──────┐
   │           │      │     │      │
   │           │      ▼     ▼      ▼
   │           │   Legíti- Sospe-  Confir-
   │           │   ma      chosa   mado
   │           │      │     │      │
   │           │      ▼     ▼      ▼
   │           │   Mante-  J08    J08 →
   │           │   nida    Inves- Reversión
   │           │           tiga-  + Bandera
   │           │           ción   B-13
   │           │
   ▼           ▼
COMUNICACIÓN AL EMBAJADOR
SEGÚN CAMINO
   │
   ▼
ACTUALIZACIÓN DE PORTAL
+ MÉTRICAS DEL DASHBOARD
   │
   ▼
ANÁLISIS DE PATRONES
(Alerta si embajador
 acumula 3+ cancelaciones)
   │
   ▼
CIERRE DEL CASO
```

---

**Fin de Journey J09**
