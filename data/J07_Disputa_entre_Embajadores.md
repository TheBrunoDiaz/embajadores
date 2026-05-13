# Journey J07 · Disputa entre Embajadores

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Resolución de conflictos por atribución  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo se resuelve formalmente el conflicto cuando dos o más embajadores reclaman al mismo referido y la mecánica automática de elección al registrar (J03) no fue suficiente, no se aplicó, o aparece reclamo posterior. Cubre desde la presentación formal de la disputa hasta la decisión final, con plazos, criterios y comunicaciones claras a todas las partes.

## Actores Involucrados

- **Embajador reclamante:** quien presenta formalmente la disputa.
- **Embajador atribuido:** quien tiene actualmente la atribución del referido.
- **Embajadores terceros:** otros embajadores con potencial reclamo si aparecen.
- **Referido:** opcional como autoridad de decisión (Marco A.5: solo se consulta si su decisión es relevante).
- **Administrador del programa:** primera línea de evaluación.
- **Comité administrador:** cuando el caso supera capacidad del administrador.
- **Sistema:** congela recompensas, registra evidencia, dispara comunicaciones.

## Pre-condiciones

- Existe al menos un embajador reclamante con evidencia mínima.
- El referido en disputa está en pipeline activo (no necesariamente con cierre aún).
- Canal de correo electrónico para disputas habilitado y comunicado a embajadores en T&C.
- Comité administrador conformado y disponible.

---

## Flujo Paso a Paso

### Paso 1 · Origen de la Disputa

Una disputa puede originarse de tres maneras:

1. **Alerta automática del sistema en J03:** cuando se detecta múltiples toques al referido (ya cubierto en J03 paso 7 con mecánica de elección al registrar). En este caso la disputa se resuelve automáticamente y no entra a este journey.
2. **Reclamo posterior del embajador no atribuido:** un embajador descubre que un referido suyo aparece atribuido a otro embajador y considera que tiene mejor derecho.
3. **Reclamo retroactivo:** un embajador no recibió recompensa por un cierre que considera suyo y reclama atribución posterior al cierre.

Los casos 2 y 3 son los que disparan este journey.

### Paso 2 · Presentación Formal de la Disputa

El embajador reclamante envía correo electrónico a la dirección dedicada del programa (Marco A.5). El correo debe incluir:

- **Identificación del referido** en cuestión: nombre completo, idealmente cédula o correo.
- **Descripción detallada del conflicto:** cómo conoció al referido, cuándo le compartió el enlace, qué evidencia tiene.
- **Evidencia digital:** capturas de WhatsApp, mensajes, fechas de envío del enlace.
- **Identificación del embajador reclamante:** sus datos para contacto.

El sistema (o el administrador manualmente) registra la disputa en el panel administrativo y le asigna un caso ID único.

### Paso 3 · Acuse de Recibo y Apertura del Caso

El sistema dispara confirmación automática al embajador reclamante:

> "Hemos recibido tu reclamo sobre el referido [Nombre]. Tu caso es [ID-XXXX]. Investigaremos y te responderemos en un máximo de 7 días hábiles. Durante este tiempo, cualquier recompensa relacionada queda congelada hasta resolución."

Simultáneamente:

1. El sistema **congela cualquier recompensa pendiente** asociada al referido en disputa (Marco A.5).
2. El sistema **notifica al embajador atribuido** que hay una disputa abierta:
   > "Hay una situación administrativa pendiente respecto al referido [Nombre]. El equipo está evaluando. Te avisaremos en cuanto tengamos resolución."
3. El caso entra a la bandeja de disputas en el panel administrativo.

**Importante:** la notificación al embajador atribuido NO incluye la identidad del reclamante para evitar conflictos personales. El programa actúa como intermediario neutral.

### Paso 4 · Evaluación Inicial del Administrador

El administrador revisa el caso dentro de 1-2 días hábiles desde la apertura. Su evaluación inicial busca determinar:

- **Trazabilidad digital del referido:**
  - ¿Hubo clic en el enlace del embajador reclamante?
  - ¿Cuándo? ¿Antes o después del clic en el enlace del embajador atribuido?
  - ¿La elección del referido al registrarse fue clara?
- **Evidencia presentada:**
  - ¿Las capturas son válidas y consistentes?
  - ¿Las fechas coinciden con los logs del sistema?
- **Validez del reclamo:**
  - ¿El embajador reclamante estaba activo cuando supuestamente compartió el enlace?
  - ¿No hay señales de fraude por su parte?

### Paso 5 · Caminos de Resolución

#### Camino A · Caso claro a favor del atribuido actual

Si la evidencia confirma que el embajador atribuido tiene mejor derecho (registro digital previo, elección explícita del referido, etc.), el administrador cierra el caso a favor del atribuido sin escalar.

Notificaciones:

- Al **reclamante**: "Hemos revisado tu caso. La atribución actual de [Nombre del referido] al embajador correspondiente es válida según la evidencia digital. Quedas registrado en nuestro Muro de Influencia por tu impacto en este caso. Gracias por tu participación."
- Al **atribuido**: "La situación administrativa sobre el referido [Nombre] ha sido resuelta. Tu atribución se mantiene sin cambios."

El reclamante queda registrado en su **Muro de Influencia** (Marco A.2), y la recompensa del atribuido se descongela.

#### Camino B · Caso claro a favor del reclamante

Si la evidencia muestra que el atribuido obtuvo la atribución por error técnico, manipulación o desconocimiento, y el reclamante tiene mejor derecho, el administrador puede cambiar la atribución.

**Importante:** este camino requiere certeza. Si hay duda, escala al comité (Camino C).

Notificaciones:

- Al **atribuido**: "Hemos revisado la situación sobre el referido [Nombre]. La atribución ha sido reasignada a otro embajador. Te incluimos en nuestro Muro de Influencia por tu impacto. Si consideras que hay un error, puedes apelar dentro de los próximos 15 días con nueva evidencia."
- Al **reclamante**: "Tu reclamo ha sido validado. La atribución del referido [Nombre] ahora te corresponde. Cualquier recompensa asociada será procesada según los plazos del programa."

#### Camino C · Caso ambiguo o evidencia equivalente

Si ambos embajadores tienen evidencia válida y el caso no es claro, el administrador escala al comité. El caso pasa a paso 6.

#### Camino D · Consulta al referido (Marco A.5)

Si las evidencias están empatadas Y el referido aún no firmó contrato, el administrador puede consultar al referido directamente:

> "Hola [Nombre], notamos que dos personas te recomendaron nuestros proyectos. Para procesar correctamente la información, ¿puedes confirmarnos quién te invitó originalmente o quién consideras tu referente principal?"

La respuesta del referido es vinculante (Marco A.5). El administrador documenta y cierra el caso.

**Restricción:** esta consulta debe hacerse con cuidado para no incomodar al referido ni hacerlo sentir presionado. Es opcional, no obligatoria.

### Paso 6 · Escalamiento al Comité

Si el administrador escala al comité, el caso entra a la bandeja del comité con plazo objetivo de 5 días hábiles para deliberación (dentro del límite total de 7 días desde apertura del caso).

El comité revisa:

- Toda la evidencia presentada.
- Logs del sistema.
- Resultado de consulta al referido si se hizo.
- Antecedentes de los embajadores involucrados (otros conflictos, sanciones previas, etc.).

El comité toma decisión por mayoría simple. Si hay empate, la gerencia general como árbitro final decide (Marco A.5).

### Paso 7 · Aplicación del Tiebreaker por Plazo Vencido

Si el caso no se resuelve dentro del plazo de **7 días desde apertura** (Marco A.5), se aplica criterio automático de **primer registro digital sin más análisis**.

Es decir: gana el embajador cuyo enlace fue tocado primero por el referido, según logs del sistema. No hay otra consideración.

Este tiebreaker es importante porque:

- Es objetivo y no admite ambigüedad.
- Cierra casos que podrían quedar abiertos indefinidamente.
- Establece disciplina de respuesta del comité.

### Paso 8 · Comunicación de la Decisión

La decisión final se comunica a ambos embajadores con claridad:

- **Resultado:** quién gana la atribución.
- **Razón fundamentada:** evidencia que sustentó la decisión.
- **Próximos pasos:** descongelamiento de recompensa, registro en Muro de Influencia para el no ganador.
- **Derecho a apelación:** plazo de 15 días con nueva evidencia (Marco A.5).

### Paso 9 · Apelación (si aplica)

Si el embajador no ganador presenta nueva evidencia dentro de 15 días, se abre apelación. Esto NO es nueva disputa, es revisión sobre la base de evidencia adicional (Marco A.5).

La apelación es evaluada por **gerencia general directamente** con plazo de respuesta de **15 días** (Marco A.5).

Outcome de la apelación:

- **Mantener decisión original:** el caso se cierra definitivamente sin más recursos.
- **Revertir decisión:** la atribución cambia, se aplican consecuencias retroactivas si la recompensa ya se entregó.

### Paso 10 · Cierre Definitivo del Caso

Una vez resuelta la disputa (con o sin apelación), el sistema:

1. Marca el caso como cerrado en la bandeja administrativa.
2. Descongela la recompensa según corresponda.
3. Actualiza el Muro de Influencia del embajador no ganador.
4. Documenta el caso en la base de conocimiento interna (Marco A.5) como referencia para casos futuros.
5. Si la decisión generó precedente útil, se anota explícitamente para criterios futuros del comité.

---

## Estados del Sistema y Transiciones

| Estado del Caso                         | Acción que dispara la transición              | Estado siguiente           |
| --------------------------------------- | --------------------------------------------- | -------------------------- |
| Sin disputa                             | Embajador presenta reclamo formal             | Disputa abierta            |
| Disputa abierta                         | Administrador evalúa y cierra rápido          | Resuelta por administrador |
| Disputa abierta                         | Administrador escala                          | Pendiente de comité        |
| Disputa abierta                         | Plazo de 7 días vencido                       | Resuelta por tiebreaker    |
| Pendiente de comité                     | Comité decide                                 | Resuelta por comité        |
| Resuelta (cualquiera)                   | Embajador presenta nueva evidencia en 15 días | En apelación               |
| En apelación                            | Gerencia general decide                       | Resuelta definitivamente   |
| Resuelta sin apelación o post-apelación | Sin más acción                                | Cerrada                    |

---

## Comunicaciones del Journey

| Momento                         | Canal             | Destinatario | Plantilla                                |
| ------------------------------- | ----------------- | ------------ | ---------------------------------------- |
| Recepción del reclamo           | Correo (Brevo)    | Reclamante   | Acuse de recibo con caso ID              |
| Apertura de la disputa          | Correo + Portal   | Atribuido    | Aviso neutral de revisión                |
| Consulta al referido (opcional) | WhatsApp + Correo | Referido     | Pregunta cordial                         |
| Decisión a favor del atribuido  | Correo + Portal   | Reclamante   | Cierre con Muro de Influencia            |
| Decisión a favor del atribuido  | Correo + Portal   | Atribuido    | Confirmación, sin detalle del reclamante |
| Decisión a favor del reclamante | Correo + Portal   | Atribuido    | Reasignación con derecho a apelar        |
| Decisión a favor del reclamante | Correo + Portal   | Reclamante   | Reclamo validado                         |
| Aplicación de tiebreaker        | Correo + Portal   | Ambos        | Resolución por primer registro digital   |
| Apelación recibida              | Correo (Brevo)    | Apelante     | Acuse de recibo de apelación             |
| Decisión de apelación           | Correo + Portal   | Ambos        | Resolución definitiva                    |

---

## Reglas del Marco Teórico Aplicables

- **A.5 Canal único de disputas:** correo electrónico exclusivamente.
- **A.5 Información mínima de la disputa:** identificación del referido, descripción, evidencia.
- **A.5 Recompensa congelada durante disputa:** no se entrega ni al primero ni al segundo hasta resolución.
- **A.5 Plazo de resolución:** 7 días hábiles desde recepción.
- **A.5 Tiebreaker por plazo vencido:** criterio de primer registro digital.
- **A.5 Consulta al referido opcional:** solo si su decisión es relevante.
- **A.5 Apelación:** solo con nueva evidencia, plazo 15 días, evaluada por gerencia general en 15 días.
- **A.5 Comité reactivo:** se activa para casos escalados, no calendarizado.
- **A.2 Muro de Influencia:** registro automático del embajador no ganador.

---

## Métricas y Eventos a Trackear

- **Cantidad de disputas abiertas por mes.**
- **Tasa de disputas resueltas por administrador autónomo** vs escaladas al comité.
- **Tiempo promedio de resolución de disputa.**
- **Tasa de aplicación del tiebreaker** (casos no resueltos en plazo).
- **Tasa de apelaciones presentadas** vs decisiones tomadas.
- **Tasa de apelaciones que cambian la decisión original.**
- **Distribución de razones de disputa** (categorías documentadas).
- **Tasa de consulta al referido** y cuántas veces fue determinante.
- **Embajadores recurrentes en disputas** (alerta de patrón).

---

## Casos Especiales y Excepciones

### Disputa con embajador suspendido o sancionado

Si uno de los embajadores en disputa fue suspendido por fraude (J08) durante o después del flujo, su reclamo o atribución queda automáticamente desestimado. La atribución pasa al otro embajador o queda como lead orgánico si ambos fueron suspendidos.

### Disputa post-cierre con recompensa ya entregada

Si la disputa se presenta después de que la recompensa ya se entregó al embajador atribuido, el caso es más complejo. El comité evalúa:

- Si el reclamo es válido y el embajador no ganador tiene derecho retroactivo, se compensa con recompensa equivalente al reclamante (consume presupuesto adicional).
- La recompensa ya entregada al atribuido NO se revierte salvo evidencia clara de fraude.
- El caso se documenta como precedente para fortalecer mecanismo de detección temprana.

### Múltiples reclamantes simultáneos

Si tres o más embajadores reclaman el mismo referido, el caso se escala automáticamente al comité sin paso por administrador (complejidad alta). El comité aplica los mismos criterios pero con todas las evidencias en simultáneo. La consulta al referido se vuelve más relevante.

### Reclamante con historial de reclamos infundados

Si un embajador ha presentado múltiples reclamos sin sustento (3 o más en un período corto), el sistema marca el patrón. El administrador puede:

- Solicitar evidencia más rigurosa antes de abrir nuevo caso.
- Escalar al comité por sospecha de mala fe.
- En casos extremos, considerar sanción al embajador reclamante por uso indebido del canal de disputas.

### Disputa sobre referido que canceló

Si la disputa abre sobre un referido que ya canceló (no hay recompensa que se vaya a entregar), el caso pierde urgencia operativa. Se documenta y resuelve a ritmo normal, principalmente para registros del Muro de Influencia y para precedente futuro.

### Falta de respuesta del referido en consulta opcional

Si el administrador consulta al referido (paso 5 camino D) y el referido no responde en plazo razonable (sugerido 3 días hábiles), se procede sin su input. El comité o el administrador decide con la evidencia disponible.

### Disputa entre familiares directos

Si los dos embajadores en disputa son familiares (cónyuges, padres-hijos, hermanos), el comité evalúa con cuidado especial. Puede ser caso legítimo (cada uno conoce a parte del círculo del referido) o intento de manipulación (compartir recompensas familiarmente). El comité documenta el caso con detalle.

---

## Banderas del Marco Vinculadas

- **B-07:** notificación previa al embajador investigado. En disputas, la notificación al embajador atribuido es estándar (no investigado, sino informado de revisión administrativa). No requiere ajuste especial.
- **C-03:** runbooks operativos. Documentar paso a paso cómo procesar una disputa para que cualquier persona pueda hacerlo si el Product Owner no está disponible.
- **C-12:** changelog mínimo. Cualquier cambio en el procedimiento de disputas se anota.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[EMBAJADOR PRESENTA RECLAMO POR CORREO]
                │
                ▼
┌──────────────────────────────────────┐
│ ACUSE AUTOMÁTICO + APERTURA          │
│ Caso ID: DISP-2026-001               │
│ Recompensa congelada                 │
│ Notificación neutral al atribuido    │
└──────────────┬───────────────────────┘
               │
        Día 1-2: Evaluación
               │
        ┌──────┼───────┬──────────┐
        │      │       │          │
        ▼      ▼       ▼          ▼
    Caso    Caso    Caso       Caso
    claro   claro   ambiguo    consulta
    a favor a favor escalar    al referido
    atribu- recla-  a comité
    ido     mante
        │      │       │          │
        │      │       ▼          │
        │      │   Día 3-7        │
        │      │   Comité         │
        │      │   delibera        │
        │      │       │          │
        │      │       ▼          │
        │      │   Decisión        │
        │      │   o tiebreaker   │
        │      │       │          │
        └──────┴───────┴──────────┘
                       │
                       ▼
        ┌──────────────────────────┐
        │ COMUNICACIÓN A AMBOS      │
        │ + Muro de Influencia      │
        │ + Descongelamiento        │
        └──────────────┬───────────┘
                       │
        15 días: ventana de apelación
                       │
        ┌──────────────┼──────────────┐
        │              │              │
        ▼              ▼              ▼
    Sin apela- Apelación con   Apelación sin
    ción       nueva evidencia evidencia
        │              │              │
        ▼              ▼              ▼
    CERRADA    Gerencia gral   RECHAZADA
               decide en 15d
                       │
                       ▼
               CERRADA DEFINITIVA
```

---

**Fin de Journey J07**
