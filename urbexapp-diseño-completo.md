# UrbexApp — Documento de Diseño Completo

**Versión Pencil:** 2.11  
**Canvas:** 15 frames en dos filas  
**Resolución por pantalla:** 390×844px (Android estándar)

## Resumen de pantallas

### Fila 1 — Onboarding
| Frame | Descripción |
|---|---|
| Android – Urbex App | frame bi8Au en (0,0) |
| S1 – Welcome | frame VCR93 en (430,0) |
| S2 – Tipo Explorador | frame U3b0q en (860,0) |
| S3 – Lugares Favoritos | frame NLRrE en (1290,0) |
| S4 – Frecuencia | frame EM9eB en (1720,0) |
| S5 – Solo o Grupo | frame xyZMV en (2150,0) |
| S6 – Motivación | frame F0Eip en (2580,0) |
| S7 – Crear Cuenta | frame Cnrpl en (3010,0) |

### Fila 2 — App principal
| Frame | Descripción |
|---|---|
| Flow Note | frame 6wIhC en (3010,860) |
| Chats – Mensajes | frame HbnSU en (0,884) |
| Chats – Bots | frame CasdR en (430,884) |
| Chats – Foros | frame JCUSF en (860,884) |
| Android – Mapa | frame dq7y4 en (1290,884) |
| Android – Tienda | frame NGdDr en (1720,884) |
| Android – Perfil | frame YbIgl en (2150,884) |

---

## Android – Urbex App (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "BG Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] "Time" → "9:41"
  [frame] "Spacer" (fill_container×1)
  [icon_font] "battery" (18×18)
  [icon_font] "wifi" (18×18)
[frame] "Header" (390×80)
  [text] "App Title" → "UrbexApp"
  [text] "Dot Accent" → "."
  [frame] "TitleSpacer" (fill_container×1)
  [frame] "Search Btn" (40×40)
    [icon_font] "icon" (20×20)
[frame] "Feed Scroll" (390×630)
  [frame] "Stories" (fill_container×100)
    [frame] "s1" (68×80)
      [frame] "s1_ring" (68×68)
        [frame] "s1_img" (fill_container×fill_container)
      [text] → "Tu historia"
    [frame] "s2" (68×80)
      [frame] "s2_ring" (68×68)
        [frame] "s2_img" (fill_container×fill_container)
      [text] → "Cris23"
    [frame] "s3" (68×80)
      [frame] "s3_ring" (68×68)
        [frame] "s3_img" (fill_container×fill_container)
      [text] → "URBN_X"
    [frame] "s4" (68×80)
      [frame] "s4_ring" (68×68)
        [frame] "s4_img" (fill_container×fill_container)
      [text] → "Ghost"
    [frame] "s5" (68×80)
      [frame] "s5_ring" (68×68)
        [frame] "s5_img" (fill_container×fill_container)
      [text] → "Lara"
  [frame] "Post 1"
    [frame] "p1top" (fill_container×40)
      [frame] (40×40)
        [text] → "PG"
      [frame] "p1n"
        [text] → "Paula González"
        [text] → "Hace 2 horas • Madrid"
      [icon_font] (20×20)
    [text] → "Por fin logramos entrar a la sala de calderas de la antigua fábrica. La luz antrando por los ventanales rotos era increíble. 🏭✨" (322×62)
    [frame] "p1img" (fill_container×200)
    [frame] "p1bot" (fill_container×24)
      [frame] "b1"
        [icon_font] (18×18)
        [text] → "124"
      [frame] "b2"
        [icon_font] (18×18)
        [text] → "12"
      [frame] "b3" (fill_container×24)
        [icon_font] (18×18)
  [frame] "Post 2"
    [frame] "p2top" (fill_container×40)
      [frame] (40×40)
        [text] → "SM"
      [frame] "p2n"
        [text] → "Sara Mendez"
        [text] → "Hace 5 horas • Barcelona"
      [icon_font] (20×20)
    [text] → "Ayer visitamos el antiguo sanatorio. El ambiente estaba muy tenso pero las fotos valieron la pena. 📸🏚️" (326×31)
    [frame] "p2img" (fill_container×200)
    [frame] "p2bot" (fill_container×24)
      [frame] "b21"
        [icon_font] (18×18)
        [text] → "89"
      [frame] "b22"
        [icon_font] (18×18)
        [text] → "5"
      [frame] "b23" (fill_container×24)
        [icon_font] (18×18)
  [frame] "Post 3"
    [frame] "p3top" (fill_container×40)
      [frame] (40×40)
        [text] → "JR"
      [frame] "p3n"
        [text] → "Javi Ruiz"
        [text] → "Ayer • Valencia"
      [icon_font] (20×20)
    [text] → "Dejo unas fotos del tren abandonado que encontramos en mitad de la nada. Naturaleza recuperando su espacio 🌿🚂"
    [frame] "p3img" (fill_container×200)
    [frame] "p3bot" (fill_container×24)
      [frame] "b31"
        [icon_font] (18×18)
        [text] → "210"
      [frame] "b32"
        [icon_font] (18×18)
        [text] → "24"
      [frame] "b33" (fill_container×24)
        [icon_font] (18×18)
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "Tab Casa ACTIVE" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "pn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "pn3" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "pn4" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "pn5" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **UrbexApp** — 32px / weight:800 / color:#FFFFFF
- **.** — 32px / weight:800 / color:#5B9EF0
- **Tu historia** — 11px / weight:normal / color:#FFFFFF
- **Cris23** — 11px / weight:500 / color:#FFFFFF
- **URBN_X** — 11px / weight:500 / color:#FFFFFF
- **Ghost** — 11px / weight:500 / color:#FFFFFF80
- **Lara** — 11px / weight:500 / color:#FFFFFF80
- **PG** — 14px / weight:700 / color:#FFFFFF
- **Paula González** — 14px / weight:700 / color:#FFFFFF
- **Hace 2 horas • Madrid** — 12px / weight:normal / color:#FFFFFF80
- **Por fin logramos entrar a la sala de calderas de la antigua fábrica. La luz antrando por los ventanales rotos era increíble. 🏭✨** — 14px / weight:normal / color:#FFFFFFE6
- **124** — 13px / weight:600 / color:#FFFFFF
- **12** — 13px / weight:600 / color:#FFFFFF80
- **SM** — 14px / weight:700 / color:#FFFFFF
- **Sara Mendez** — 14px / weight:700 / color:#FFFFFF
- **Hace 5 horas • Barcelona** — 12px / weight:normal / color:#FFFFFF80
- **Ayer visitamos el antiguo sanatorio. El ambiente estaba muy tenso pero las fotos valieron la pena. 📸🏚️** — 14px / weight:normal / color:#FFFFFFE6
- **89** — 13px / weight:600 / color:#FFFFFF80
- **5** — 13px / weight:600 / color:#FFFFFF80
- **JR** — 14px / weight:700 / color:#FFFFFF
- **Javi Ruiz** — 14px / weight:700 / color:#FFFFFF
- **Ayer • Valencia** — 12px / weight:normal / color:#FFFFFF80
- **Dejo unas fotos del tren abandonado que encontramos en mitad de la nada. Naturaleza recuperando su espacio 🌿🚂** — 14px / weight:normal / color:#FFFFFFE6
- **210** — 13px / weight:600 / color:#FFFFFF80
- **24** — 13px / weight:600 / color:#FFFFFF80
- **CASA** — 9px / weight:700 / color:#FFFFFF
- **CHATS** — 9px / weight:500 / color:#FFFFFF50
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18) — "battery"
- `wifi` (18×18) — "wifi"
- `search` (20×20) — "icon"
- `more_horiz` (20×20)
- `favorite` (18×18)
- `chat_bubble` (18×18)
- `bookmark` (18×18)
- `home` (22×22)
- `map` (22×22)
- `storefront` (22×22)
- `person` (22×22)

---

## S1 – Welcome (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Logo Area" (390×120)
  [icon_font] "logo icon" (52×52)
  [text] "Logo Text" → "URBEXAPP"
[text] "Tagline" → "Explora lo inexplorado."
[frame] "Feature Pills" (390×44)
  [frame] "pill1"
    [icon_font] "pill1icon" (14×14)
    [text] "pill1text" → "Fotografía"
  [frame] "pill2"
    [icon_font] "pill2icon" (14×14)
    [text] "pill2text" → "Mapas"
  [frame] "pill3"
    [icon_font] "pill3icon" (14×14)
    [text] "pill3text" → "Comunidad"
[frame] "CTA Button" (350×60)
  [text] "CTA Text" → "Comenzar aventura"
  [icon_font] "s1ctaIcon" (20×20)
[text] "Login Link" → "Ya tengo una cuenta  →"
```

### Textos y contenido

- **URBEXAPP** — 42px / weight:800 / color:#FFFFFF
- **Explora lo inexplorado.** — 16px / weight:300 / color:#FFFFFF99
- **Fotografía** — 12px / weight:normal / color:#FFFFFF
- **Mapas** — 12px / weight:normal / color:#FFFFFF
- **Comunidad** — 12px / weight:normal / color:#FFFFFF
- **Comenzar aventura** — 16px / weight:700 / color:#FFFFFF
- **Ya tengo una cuenta  →** — 14px / weight:normal / color:#FFFFFF66

### Iconos (Material Symbols Rounded)

- `explore` (52×52) — "logo icon"
- `photo_camera` (14×14) — "pill1icon"
- `map` (14×14) — "pill2icon"
- `group` (14×14) — "pill3icon"
- `arrow_forward` (20×20) — "s1ctaIcon"

---

## S2 – Tipo Explorador (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Step Bar" (350×4)
  [frame] "step1 active" (fill_container×4)
  [frame] "step2" (fill_container×4)
  [frame] "step3" (fill_container×4)
  [frame] "step4" (fill_container×4)
  [frame] "step5" (fill_container×4)
[frame] "Header"
  [text] "Step Label" → "PREGUNTA 1 DE 5"
  [text] "Title" → "¿Qué tipo de explorador eres?"
  [text] "Sub" → "Esto nos ayuda a personalizar tu experiencia."
[frame] "Options"
  [frame] "Opt Principiante" (fill_container×82)
    [frame] "IconBG" (44×44)
      [icon_font] "c1ic" (22×22)
    [frame] "text"
      [text] "c1title" → "Principiante"
      [text] "c1desc" → "Explorando mis primeras ruinas"
  [frame] "Opt Intermedio" (fill_container×82)
    [frame] "IconBG" (44×44)
      [icon_font] "c2ic" (22×22)
    [frame] "text"
      [text] "c2title" → "Intermedio"
      [text] "c2desc" → "Tengo muchas salidas a mis espaldas"
  [frame] "Opt Experto SELECTED" (fill_container×82)
    [frame] "IconBG" (44×44)
      [icon_font] "c3ic" (22×22)
    [frame] "text"
      [text] "c3title" → "Experto"
      [text] "c3desc" → "Años de experiencia en exploración"
    [frame] "Check" (24×24)
      [icon_font] "c3checkIcon" (14×14)
  [frame] "Opt Leyenda" (fill_container×82)
    [frame] "IconBG" (44×44)
      [icon_font] "c4ic" (22×22)
    [frame] "text"
      [text] "c4title" → "Leyenda"
      [text] "c4desc" → "Urbex es mi estilo de vida"
[frame] "Next Button" (350×58)
  [text] "s2nextText" → "Siguiente"
  [icon_font] "s2nextIcon" (20×20)
```

### Textos y contenido

- **PREGUNTA 1 DE 5** — 10px / weight:700 / color:#5B9EF0
- **¿Qué tipo de explorador eres?** — 24px / weight:800 / color:#FFFFFF
- **Esto nos ayuda a personalizar tu experiencia.** — 14px / weight:normal / color:#FFFFFF66
- **Principiante** — 16px / weight:700 / color:#FFFFFF
- **Explorando mis primeras ruinas** — 12px / weight:normal / color:#FFFFFF66
- **Intermedio** — 16px / weight:700 / color:#FFFFFF
- **Tengo muchas salidas a mis espaldas** — 12px / weight:normal / color:#FFFFFF66
- **Experto** — 16px / weight:700 / color:#5B9EF0
- **Años de experiencia en exploración** — 12px / weight:normal / color:#FFFFFF99
- **Leyenda** — 16px / weight:700 / color:#FFFFFF
- **Urbex es mi estilo de vida** — 12px / weight:normal / color:#FFFFFF66
- **Siguiente** — 16px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `directions_walk` (22×22) — "c1ic"
- `hiking` (22×22) — "c2ic"
- `military_tech` (22×22) — "c3ic"
- `check` (14×14) — "c3checkIcon"
- `auto_awesome` (22×22) — "c4ic"
- `arrow_forward` (20×20) — "s2nextIcon"

---

## S3 – Lugares Favoritos (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Step Bar" (350×4)
  [frame] "sb31" (fill_container×4)
  [frame] "sb32" (fill_container×4)
  [frame] "sb33" (fill_container×4)
  [frame] "sb34" (fill_container×4)
  [frame] "sb35" (fill_container×4)
[frame] "Header"
  [text] "s3lbl" → "PREGUNTA 2 DE 5"
  [text] "s3title" → "¿Qué lugares te apasionan?"
  [text] "s3sub" → "Selecciona todos los que quieras."
[frame] "Places Grid"
  [frame] "Row1" (fill_container×100)
    [frame] "Fábricas SEL" (fill_container×fill_container)
      [frame] "ov" (fill_container(0)×fill_container(0))
      [frame] "border" (fill_container(0)×fill_container(0))
      [text] "label" → "🏭  Fábricas" (fill_container(0)×fill_container(0))
    [frame] "Hospitales SEL" (fill_container×fill_container)
      [frame] "ov" (fill_container(0)×fill_container(0))
      [frame] "border" (fill_container(0)×fill_container(0))
      [text] "label" → "🏥  Hospitales" (fill_container(0)×fill_container(0))
  [frame] "Row2" (fill_container×100)
    [frame] "Iglesias" (fill_container×fill_container)
      [frame] "ov" (113×100)
      [text] "label" → "⛪  Iglesias"
    [frame] "Bunkers SEL" (fill_container×fill_container)
      [frame] "ov" (113×100)
      [frame] "border" (113×100)
      [text] "label" → "⚔️  Bunkers"
  [frame] "Row3" (fill_container×100)
    [frame] "Escuelas" (fill_container×fill_container)
      [frame] "ov" (113×100)
      [text] "label" → "🏫  Escuelas"
    [frame] "Mansiones" (fill_container×fill_container)
      [frame] "ov" (113×100)
      [text] "label" → "🏰  Mansiones"
[frame] "Next Button" (350×58)
  [text] "s3nextTxt" → "Siguiente"
  [icon_font] "s3nextIc" (20×20)
```

### Textos y contenido

- **PREGUNTA 2 DE 5** — 10px / weight:700 / color:#5B9EF0
- **¿Qué lugares te apasionan?** — 24px / weight:800 / color:#FFFFFF
- **Selecciona todos los que quieras.** — 14px / weight:normal / color:#FFFFFF66
- **🏭  Fábricas** — 13px / weight:700 / color:#FFFFFF
- **🏥  Hospitales** — 13px / weight:700 / color:#FFFFFF
- **⛪  Iglesias** — 13px / weight:700 / color:#FFFFFF
- **⚔️  Bunkers** — 13px / weight:700 / color:#FFFFFF
- **🏫  Escuelas** — 13px / weight:700 / color:#FFFFFF
- **🏰  Mansiones** — 13px / weight:700 / color:#FFFFFF
- **Siguiente** — 16px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `arrow_forward` (20×20) — "s3nextIc"

---

## S4 – Frecuencia (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Step Bar" (350×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
[frame] "Header"
  [text] "s4lbl" → "PREGUNTA 3 DE 5"
  [text] "s4ttl" → "¿Con qué frecuencia exploras?"
  [text] "s4sub" → "Sin presión, ¡aquí no juzgamos a nadie!"
[frame] "Options"
  [frame] "Primera vez" (fill_container×76)
    [frame] "f1Ic" (44×44)
      [icon_font] "f1Ico" (22×22)
    [frame] "f1T"
      [text] "f1T1" → "Primera vez"
      [text] "f1T2" → "Esto es completamente nuevo para mí"
  [frame] "Ocasionalmente" (fill_container×76)
    [frame] "f2Ic" (44×44)
      [icon_font] "f2Ico" (22×22)
    [frame] "f2T"
      [text] "f2T1" → "Ocasionalmente"
      [text] "f2T2" → "Unas pocas veces al año"
  [frame] "Regularmente SEL" (fill_container×76)
    [frame] "f3Ic" (44×44)
      [icon_font] "f3Ico" (22×22)
    [frame] "f3T"
      [text] "f3T1" → "Regularmente"
      [text] "f3T2" → "Casi todos los fines de semana"
    [frame] "f3chk" (24×24)
      [icon_font] "f3chkIc" (14×14)
  [frame] "Obsesionado" (fill_container×76)
    [frame] "f4Ic" (44×44)
      [icon_font] "f4Ico" (22×22)
    [frame] "f4T"
      [text] "f4T1" → "Obsesionado"
      [text] "f4T2" → "Urbex es mi estilo de vida completo"
[frame] "Next Button" (350×58)
  [text] "s4nextTxt" → "Siguiente"
  [icon_font] "s4nextIc" (20×20)
```

### Textos y contenido

- **PREGUNTA 3 DE 5** — 10px / weight:700 / color:#5B9EF0
- **¿Con qué frecuencia exploras?** — 24px / weight:800 / color:#FFFFFF
- **Sin presión, ¡aquí no juzgamos a nadie!** — 14px / weight:normal / color:#FFFFFF66
- **Primera vez** — 15px / weight:700 / color:#FFFFFF
- **Esto es completamente nuevo para mí** — 12px / weight:normal / color:#FFFFFF60
- **Ocasionalmente** — 15px / weight:700 / color:#FFFFFF
- **Unas pocas veces al año** — 12px / weight:normal / color:#FFFFFF60
- **Regularmente** — 15px / weight:700 / color:#5B9EF0
- **Casi todos los fines de semana** — 12px / weight:normal / color:#FFFFFF99
- **Obsesionado** — 15px / weight:700 / color:#FFFFFF
- **Urbex es mi estilo de vida completo** — 12px / weight:normal / color:#FFFFFF60
- **Siguiente** — 16px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `spa` (22×22) — "f1Ico"
- `calendar_month` (22×22) — "f2Ico"
- `event_repeat` (22×22) — "f3Ico"
- `check` (14×14) — "f3chkIc"
- `local_fire_department` (22×22) — "f4Ico"
- `arrow_forward` (20×20) — "s4nextIc"

---

## S5 – Solo o Grupo (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Step Bar" (350×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
[frame] "Header"
  [text] "s5lbl" → "PREGUNTA 4 DE 5"
  [text] "s5ttl" → "¿Cómo prefieres explorar?"
  [text] "s5sub" → "Encuentra compañeros con tus mismas preferencias."
[frame] "Options"
  [frame] "Solo" (fill_container×80)
    [frame] "g1Ic" (44×44)
      [icon_font] "g1Ico" (22×22)
    [frame] "g1T"
      [text] "g1T1" → "En solitario"
      [text] "g1T2" → "Libertad total, mis propios ritmos"
  [frame] "En pareja SEL" (fill_container×80)
    [frame] "g2Ic" (44×44)
      [icon_font] "g2Ico" (22×22)
    [frame] "g2T"
      [text] "g2T1" → "En pareja"
      [text] "g2T2" → "Más seguro y divertido con dos"
    [frame] "g2chk" (24×24)
      [icon_font] "g2chkIc" (14×14)
  [frame] "Grupo pequeño" (fill_container×80)
    [frame] "g3Ic" (44×44)
      [icon_font] "g3Ico" (22×22)
    [frame] "g3T"
      [text] "g3T1" → "Grupo pequeño"
      [text] "g3T2" → "3 a 5 personas, la combinación perfecta"
  [frame] "Expedición" (fill_container×80)
    [frame] "g4Ic" (44×44)
      [icon_font] "g4Ico" (22×22)
    [frame] "g4T"
      [text] "g4T1" → "Gran expedición"
      [text] "g4T2" → "Cuantos más, mejor. Gran equipo"
[frame] "Next Button" (350×58)
  [text] "s5nextTxt" → "Siguiente"
  [icon_font] "s5nextIc" (20×20)
```

### Textos y contenido

- **PREGUNTA 4 DE 5** — 10px / weight:700 / color:#5B9EF0
- **¿Cómo prefieres explorar?** — 24px / weight:800 / color:#FFFFFF
- **Encuentra compañeros con tus mismas preferencias.** — 14px / weight:normal / color:#FFFFFF66
- **En solitario** — 15px / weight:700 / color:#FFFFFF
- **Libertad total, mis propios ritmos** — 12px / weight:normal / color:#FFFFFF60
- **En pareja** — 15px / weight:700 / color:#5B9EF0
- **Más seguro y divertido con dos** — 12px / weight:normal / color:#FFFFFF99
- **Grupo pequeño** — 15px / weight:700 / color:#FFFFFF
- **3 a 5 personas, la combinación perfecta** — 12px / weight:normal / color:#FFFFFF60
- **Gran expedición** — 15px / weight:700 / color:#FFFFFF
- **Cuantos más, mejor. Gran equipo** — 12px / weight:normal / color:#FFFFFF60
- **Siguiente** — 16px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `person` (22×22) — "g1Ico"
- `favorite` (22×22) — "g2Ico"
- `check` (14×14) — "g2chkIc"
- `group` (22×22) — "g3Ico"
- `groups` (22×22) — "g4Ico"
- `arrow_forward` (20×20) — "s5nextIc"

---

## S6 – Motivación (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Step Bar" (350×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
  [frame] (fill_container×4)
[frame] "Header"
  [text] "s6lbl" → "PREGUNTA 5 DE 5"
  [text] "s6ttl" → "¿Qué te motiva a explorar?"
  [text] "s6sub" → "Puedes elegir más de una opción."
[frame] "Motivations"
  [frame] "Fotografía SEL" (fill_container×72)
    [frame] "m1Ic" (44×44)
      [icon_font] "m1Ico" (22×22)
    [frame] "m1T"
      [text] "m1T1" → "Fotografía"
      [text] "m1T2" → "Capturar belleza en lo abandonado"
    [frame] "m1sel" (22×22)
      [icon_font] "m1selIc" (13×13)
  [frame] "Historia" (fill_container×72)
    [frame] "m2Ic" (44×44)
      [icon_font] "m2Ico" (22×22)
    [frame] "m2T"
      [text] "m2T1" → "Historia y Patrimonio"
      [text] "m2T2" → "Rescatar historias del olvido"
  [frame] "Adrenalina SEL" (fill_container×72)
    [frame] "m3Ic" (44×44)
      [icon_font] "m3Ico" (22×22)
    [frame] "m3T"
      [text] "m3T1" → "Adrenalina"
      [text] "m3T2" → "Superar mis propios límites"
    [frame] "m3sel" (22×22)
      [icon_font] "m3selIc" (13×13)
  [frame] "Arte urbano" (fill_container×72)
    [frame] "m4Ic" (44×44)
      [icon_font] "m4Ico" (22×22)
    [frame] "m4T"
      [text] "m4T1" → "Arte Urbano"
      [text] "m4T2" → "Graffiti, instalaciones y expresión libre"
  [frame] "Documentar" (fill_container×72)
    [frame] "m5Ic" (44×44)
      [icon_font] "m5Ico" (22×22)
    [frame] "m5T"
      [text] "m5T1" → "Documentar"
      [text] "m5T2" → "Video, relatos y reportajes"
[frame] "Finish Button" (350×58)
  [text] "s6finTxt" → "¡Crear mi cuenta!"
  [icon_font] "s6finIc" (20×20)
```

### Textos y contenido

- **PREGUNTA 5 DE 5** — 10px / weight:700 / color:#5B9EF0
- **¿Qué te motiva a explorar?** — 24px / weight:800 / color:#FFFFFF
- **Puedes elegir más de una opción.** — 14px / weight:normal / color:#FFFFFF66
- **Fotografía** — 15px / weight:700 / color:#5B9EF0
- **Capturar belleza en lo abandonado** — 12px / weight:normal / color:#FFFFFF99
- **Historia y Patrimonio** — 15px / weight:700 / color:#FFFFFF
- **Rescatar historias del olvido** — 12px / weight:normal / color:#FFFFFF60
- **Adrenalina** — 15px / weight:700 / color:#5B9EF0
- **Superar mis propios límites** — 12px / weight:normal / color:#FFFFFF99
- **Arte Urbano** — 15px / weight:700 / color:#FFFFFF
- **Graffiti, instalaciones y expresión libre** — 12px / weight:normal / color:#FFFFFF60
- **Documentar** — 15px / weight:700 / color:#FFFFFF
- **Video, relatos y reportajes** — 12px / weight:normal / color:#FFFFFF60
- **¡Crear mi cuenta!** — 16px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `photo_camera` (22×22) — "m1Ico"
- `check` (13×13) — "m1selIc"
- `history_edu` (22×22) — "m2Ico"
- `bolt` (22×22) — "m3Ico"
- `palette` (22×22) — "m4Ico"
- `video_camera_back` (22×22) — "m5Ico"
- `arrow_forward` (20×20) — "s6finIc"

---

## S7 – Crear Cuenta (390×844px)

### Estructura de componentes
```
[frame] "BG" (390×844)
[frame] "Overlay" (390×844)
[frame] "Top Area" (390×120)
  [frame] "Badge" (60×60)
    [icon_font] "s7badgeIc" (30×30)
  [text] "s7topTitle" → "Casi listo,  explorador"
  [text] "s7topSub" → "Crea tu cuenta para guardar tu perfil"
[frame] "Form"
  [frame] "Name Field" (fill_container×56)
    [icon_font] "nameIc" (20×20)
    [text] "namePh" → "Nombre de explorador"
  [frame] "Email Field" (fill_container×56)
    [icon_font] "emailIc" (20×20)
    [text] "emailPh" → "correo@email.com"
  [frame] "Pass Field ACTIVE" (fill_container×56)
    [icon_font] "passIc" (20×20)
    [frame] "PassContent"
      [text] "passPh" → "Contraseña segura"
      [icon_font] "passShowIc" (20×20)
  [frame] "Pass Hint" (fill_container×36)
    [icon_font] "passHintIc" (14×14)
    [text] "passHintTxt" → "Min. 8 caracteres con número y símbolo"
  [frame] "OR Divider" (fill_container×20)
    [frame] "Line1" (fill_container×1)
    [text] "divTxt" → "o"
    [frame] "Line2" (fill_container×1)
  [frame] "Google Button" (fill_container×52)
    [icon_font] "s7googleIc" (20×20)
    [text] "s7googleTxt" → "Continuar con Google"
  [text] "TOS" → "Al registrarte aceptas los Términos de Uso y la Política de Privacidad de Urbex."
[frame] "Primary CTA" (350×58)
  [text] "s7primaryTxt" → "Crear cuenta gratuita"
  [icon_font] "s7primaryIc" (20×20)
[text] "Login Link" → "¿Ya tienes cuenta?  Inicia sesión →"
```

### Textos y contenido

- **Casi listo,  explorador** — 22px / weight:800 / color:#FFFFFF
- **Crea tu cuenta para guardar tu perfil** — 14px / weight:normal / color:#FFFFFF66
- **Nombre de explorador** — 15px / weight:normal / color:#FFFFFF50
- **correo@email.com** — 15px / weight:normal / color:#FFFFFF50
- **Contraseña segura** — 15px / weight:normal / color:#FFFFFF50
- **Min. 8 caracteres con número y símbolo** — 11px / weight:normal / color:#FFFFFF70
- **o** — 13px / weight:normal / color:#FFFFFF40
- **Continuar con Google** — 15px / weight:600 / color:#FFFFFF
- **Al registrarte aceptas los Términos de Uso y la Política de Privacidad de Urbex.** — 11px / weight:normal / color:#FFFFFF40
- **Crear cuenta gratuita** — 16px / weight:700 / color:#FFFFFF
- **¿Ya tienes cuenta?  Inicia sesión →** — 13px / weight:normal / color:#FFFFFF60

### Iconos (Material Symbols Rounded)

- `explore` (30×30) — "s7badgeIc"
- `person` (20×20) — "nameIc"
- `mail` (20×20) — "emailIc"
- `lock` (20×20) — "passIc"
- `visibility_off` (20×20) — "passShowIc"
- `info` (14×14) — "passHintIc"
- `language` (20×20) — "s7googleIc"
- `rocket_launch` (20×20) — "s7primaryIc"

---

## Flow Note (390×40px)

### Estructura de componentes
```
```

---

## Chats – Mensajes (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] "cs_time" → "9:41"
  [frame] "cs_sp" (fill_container×1)
  [icon_font] "cs_bat" (18×18)
  [icon_font] "cs_wifi" (18×18)
[frame] "Header" (390×64)
  [text] "cs_title" → "Chats"
  [frame] "cs_hdrSp" (fill_container×1)
  [frame] "Compose Btn" (38×38)
    [icon_font] "cs_composeIc" (20×20)
  [frame] "Search Btn" (38×38)
    [icon_font] "cs_searchIc" (20×20)
[frame] "Tab Selector" (350×44)
  [frame] "Tab Mensajes ACTIVE" (fill_container×fill_container)
    [icon_font] "tab_msg_ic" (16×16)
    [text] "tab_msg_txt" → "Mensajes"
  [frame] "Tab Bots" (fill_container×fill_container)
    [icon_font] "tab_bot_ic" (16×16)
    [text] "tab_bot_txt" → "Bots"
  [frame] "Tab Foros" (fill_container×fill_container)
    [icon_font] "tab_foro_ic" (16×16)
    [text] "tab_foro_txt" → "Foros"
[frame] "Chat List"
  [frame] "Chat – Alex" (fill_container×76)
    [frame] "Avatar" (50×50)
      [text] "av1txt" → "AV"
    [frame] "Info"
      [frame] "Top"
        [text] "row1name" → "Alex Vargas"
        [frame] "row1sp" (fill_container×1)
        [text] "row1time" → "18:04"
      [frame] "Bottom"
        [text] "row1msg" → "¿Vamos el sábado a la fábrica?"
        [frame] "row1sp2" (fill_container×1)
        [frame] "Badge" (20×20)
          [text] "row1badgeTxt" → "3"
  [frame] "Separator" (fill_container×1)
  [frame] "Chat – Sara" (fill_container×76)
    [frame] "Avatar" (50×50)
      [text] "av2txt" → "SM"
    [frame] "Info"
      [frame] "Top"
        [text] "row2name" → "Sara Mendez"
        [frame] "r2sp" (fill_container×1)
        [text] "row2time" → "Ayer"
      [frame] "Bottom"
        [text] "row2msg" → "Las fotos del hospital quedaron brutales"
  [frame] "Separator" (fill_container×1)
  [frame] "Chat – Grupo Explorers" (fill_container×76)
    [frame] "Avatar" (50×50)
      [icon_font] "av3txt" (24×24)
    [frame] "Info"
      [frame] "Top"
        [text] "row3name" → "Explorers Madrid 🗺️"
        [frame] "r3sp" (fill_container×1)
        [text] "row3time" → "Lun"
      [frame] "Bottom"
        [text] "row3msg" → "Carlos: nuevo spot en Vallecas 🔥"
        [frame] "r3sp2" (fill_container×1)
        [frame] "Badge" (22×20)
          [text] "row3badgeTxt" → "12"
  [frame] "Sep" (fill_container×1)
  [frame] "Chat – Paula" (fill_container×76)
    [frame] "Avatar" (50×50)
      [text] "av4txt" → "PG"
    [frame] "Info"
      [frame] "Top"
        [text] "row4name" → "Paula González"
        [frame] "r4sp" (fill_container×1)
        [text] "row4time" → "Dom"
      [frame] "Bottom"
        [text] "row4msg" → "📸 img_iglesia_gotika.jpg"
  [frame] "Sep" (fill_container×1)
  [frame] "Chat – Javi" (fill_container×76)
    [frame] "Avatar" (50×50)
      [text] "av5txt" → "JR"
    [frame] "Info"
      [frame] "Top"
        [text] "row5name" → "Javi Ruiz"
        [frame] "r5sp" (fill_container×1)
        [text] "row5time" → "Vie"
      [frame] "Bottom"
        [text] "row5msg" → "Confirmado, entramos por la parte del..."
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "Tab Casa" (fill_container×fill_container)
      [icon_font] "nav_casa_ic" (22×22)
      [text] "nav_casa_lbl" → "CASA"
    [frame] "Tab Chats ACTIVE" (fill_container×fill_container)
      [icon_font] "nav_chats_ic" (22×22)
      [text] "nav_chats_lbl" → "CHATS"
    [frame] "Tab Mapa" (fill_container×fill_container)
      [icon_font] "nav_mapa_ic" (22×22)
      [text] "nav_mapa_lbl" → "MAPA"
    [frame] "Tab Tienda" (fill_container×fill_container)
      [icon_font] "nav_tienda_ic" (22×22)
      [text] "nav_tienda_lbl" → "TIENDA"
    [frame] "Tab Perfil" (fill_container×fill_container)
      [icon_font] "nav_perfil_ic" (22×22)
      [text] "nav_perfil_lbl" → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **Chats** — 28px / weight:800 / color:#FFFFFF
- **Mensajes** — 13px / weight:700 / color:#FFFFFF
- **Bots** — 13px / weight:500 / color:#FFFFFF70
- **Foros** — 13px / weight:500 / color:#FFFFFF70
- **AV** — 16px / weight:700 / color:#FFFFFF
- **Alex Vargas** — 15px / weight:700 / color:#FFFFFF
- **18:04** — 12px / weight:normal / color:#FFFFFF50
- **¿Vamos el sábado a la fábrica?** — 13px / weight:normal / color:#FFFFFF60
- **3** — 11px / weight:700 / color:#FFFFFF
- **SM** — 16px / weight:700 / color:#FFFFFF
- **Sara Mendez** — 15px / weight:700 / color:#FFFFFF
- **Ayer** — 12px / weight:normal / color:#FFFFFF50
- **Las fotos del hospital quedaron brutales** — 13px / weight:normal / color:#FFFFFF60
- **Explorers Madrid 🗺️** — 15px / weight:700 / color:#FFFFFF
- **Lun** — 12px / weight:normal / color:#FFFFFF50
- **Carlos: nuevo spot en Vallecas 🔥** — 13px / weight:normal / color:#FFFFFF60
- **12** — 11px / weight:700 / color:#FFFFFF
- **PG** — 16px / weight:700 / color:#FFFFFF
- **Paula González** — 15px / weight:700 / color:#FFFFFF
- **Dom** — 12px / weight:normal / color:#FFFFFF50
- **📸 img_iglesia_gotika.jpg** — 13px / weight:normal / color:#FFFFFF60
- **JR** — 16px / weight:700 / color:#FFFFFF
- **Javi Ruiz** — 15px / weight:700 / color:#FFFFFF
- **Vie** — 12px / weight:normal / color:#FFFFFF50
- **Confirmado, entramos por la parte del...** — 13px / weight:normal / color:#FFFFFF60
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:700 / color:#FFFFFF
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18) — "cs_bat"
- `wifi` (18×18) — "cs_wifi"
- `edit_square` (20×20) — "cs_composeIc"
- `search` (20×20) — "cs_searchIc"
- `chat_bubble` (16×16) — "tab_msg_ic"
- `smart_toy` (16×16) — "tab_bot_ic"
- `forum` (16×16) — "tab_foro_ic"
- `group` (24×24) — "av3txt"
- `home` (22×22) — "nav_casa_ic"
- `map` (22×22) — "nav_mapa_ic"
- `storefront` (22×22) — "nav_tienda_ic"
- `person` (22×22) — "nav_perfil_ic"

---

## Chats – Bots (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] "b_time" → "9:41"
  [frame] "b_sp" (fill_container×1)
  [icon_font] "b_bat" (18×18)
  [icon_font] "b_wifi" (18×18)
[frame] "Header" (390×64)
  [text] "b_title" → "Chats"
  [frame] "b_hSp" (fill_container×1)
  [frame] "b_composeBtn" (38×38)
    [icon_font] "b_composeIc" (20×20)
[frame] "Tab Selector" (350×44)
  [frame] "Tab Msgs" (fill_container×fill_container)
    [icon_font] "b_tabMsgIc" (16×16)
    [text] "b_tabMsgTxt" → "Mensajes"
  [frame] "Tab Bots ACTIVE" (fill_container×fill_container)
    [icon_font] "b_tabBotsIc" (16×16)
    [text] "b_tabBotsTxt" → "Bots"
  [frame] "Tab Foros" (fill_container×fill_container)
    [icon_font] "b_tabForosIc" (16×16)
    [text] "b_tabForosTxt" → "Foros"
[text] "Section Label" → "ASISTENTES IA"
[frame] "Bots List"
  [frame] "UrbexAI FEATURED" (fill_container×96)
    [frame] "bot1av" (54×54)
      [icon_font] "bot1ic" (28×28)
    [frame] "bot1info"
      [text] "bot1name" → "UrbexAI Assistant"
      [text] "bot1desc" → "Tu guía inteligente. Busca spots, evalúa riesgos y planifica rutas."
    [frame] "badge"
      [text] "bot1badgeTxt" → "PRO"
  [frame] "Mapa Bot" (fill_container×76)
    [frame] "bot2av" (46×46)
      [icon_font] "bot2ic" (22×22)
    [frame] "bot2info"
      [text] "bot2name" → "Mapa Bot"
      [text] "bot2desc" → "Encuentra y valida spots cercanos a ti"
  [frame] "Safety Bot" (fill_container×76)
    [frame] "bot3av" (46×46)
      [icon_font] "bot3ic" (22×22)
    [frame] "bot3info"
      [text] "bot3name" → "Safety Bot"
      [text] "bot3desc" → "Consejos de seguridad antes de explorar"
  [frame] "Historia Bot" (fill_container×76)
    [frame] "bot4av" (46×46)
      [icon_font] "bot4ic" (22×22)
    [frame] "bot4info"
      [text] "bot4name" → "Historia Bot"
      [text] "bot4desc" → "Investiga el pasado de cada lugar"
  [frame] "Photo Bot" (fill_container×76)
    [frame] "bot5av" (46×46)
      [icon_font] "bot5ic" (22×22)
    [frame] "bot5info"
      [text] "bot5name" → "Photo Bot"
      [text] "bot5desc" → "Edita y mejora tus fotos de exploración"
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "bn1" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "bn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "bn3" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "bn4" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "bn5" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **Chats** — 28px / weight:800 / color:#FFFFFF
- **Mensajes** — 13px / weight:500 / color:#FFFFFF70
- **Bots** — 13px / weight:700 / color:#FFFFFF
- **Foros** — 13px / weight:500 / color:#FFFFFF70
- **ASISTENTES IA** — 10px / weight:700 / color:#FFFFFF40
- **UrbexAI Assistant** — 15px / weight:700 / color:#FFFFFF
- **Tu guía inteligente. Busca spots, evalúa riesgos y planifica rutas.** — 12px / weight:normal / color:#FFFFFF70
- **PRO** — 10px / weight:700 / color:#FFFFFF
- **Mapa Bot** — 14px / weight:700 / color:#FFFFFF
- **Encuentra y valida spots cercanos a ti** — 12px / weight:normal / color:#FFFFFF55
- **Safety Bot** — 14px / weight:700 / color:#FFFFFF
- **Consejos de seguridad antes de explorar** — 12px / weight:normal / color:#FFFFFF55
- **Historia Bot** — 14px / weight:700 / color:#FFFFFF
- **Investiga el pasado de cada lugar** — 12px / weight:normal / color:#FFFFFF55
- **Photo Bot** — 14px / weight:700 / color:#FFFFFF
- **Edita y mejora tus fotos de exploración** — 12px / weight:normal / color:#FFFFFF55
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:700 / color:#FFFFFF
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18) — "b_bat"
- `wifi` (18×18) — "b_wifi"
- `search` (20×20) — "b_composeIc"
- `chat_bubble` (16×16) — "b_tabMsgIc"
- `smart_toy` (16×16) — "b_tabBotsIc"
- `forum` (16×16) — "b_tabForosIc"
- `map` (22×22) — "bot2ic"
- `shield` (22×22) — "bot3ic"
- `history_edu` (22×22) — "bot4ic"
- `photo_camera` (22×22) — "bot5ic"
- `home` (22×22)
- `storefront` (22×22)
- `person` (22×22)

---

## Chats – Foros (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] → "9:41"
  [frame] "fsp" (fill_container×1)
  [icon_font] (18×18)
  [icon_font] (18×18)
[frame] "Header" (390×64)
  [text] → "Chats"
  [frame] "f_hSp" (fill_container×1)
  [frame] "f_searchBtn" (38×38)
    [icon_font] (20×20)
[frame] "Tab Selector" (350×44)
  [frame] "f_tabMsg" (fill_container×fill_container)
    [icon_font] (16×16)
    [text] → "Mensajes"
  [frame] "f_tabBots" (fill_container×fill_container)
    [icon_font] (16×16)
    [text] → "Bots"
  [frame] "Tab Foros ACTIVE" (fill_container×fill_container)
    [icon_font] (16×16)
    [text] → "Foros"
[frame] "Category Chips" (350×34)
  [frame] "cat all"
    [text] → "Todo"
  [frame] "cat2"
    [text] → "Rutas"
  [frame] "cat3"
    [text] → "Seguridad"
  [frame] "cat4"
    [text] → "Técnica"
[frame] "Forum List"
  [frame] "Thread 1"
    [frame] "t1top"
      [frame] "t1cat"
        [text] → "RUTAS"
      [frame] "t1sp" (fill_container×1)
      [text] "t1time" → "2h"
    [text] "t1title" → "Fábrica Ford en Leganés — entrada segura por el norte ✅"
    [frame] "t1meta"
      [frame] "t1av" (22×22)
        [text] → "AV"
      [text] → "Alex Vargas"
      [frame] "t1metaSp" (fill_container×1)
      [frame] "t1likes"
        [icon_font] (13×13)
        [text] → "48"
      [frame] "t1comments"
        [icon_font] (13×13)
        [text] → "23"
  [frame] "sep_f1" (fill_container×1)
  [frame] "Thread 2"
    [frame] "t2top"
      [frame] "t2cat"
        [text] → "SEGURIDAD"
      [frame] "t2sp" (fill_container×1)
      [text] → "5h"
    [text] → "⚠️ Policía regularmente en Hospital Sur — evitad los martes"
    [frame] "t2meta"
      [frame] "t2av" (22×22)
        [text] → "SM"
      [text] → "Sara Mendez"
      [frame] "t2sp2" (fill_container×1)
      [frame] "t2lik"
        [icon_font] (13×13)
        [text] → "87"
      [frame] "t2cm"
        [icon_font] (13×13)
        [text] → "41"
  [frame] "sep2" (fill_container×1)
  [frame] "Thread 3"
    [frame] "t3top"
      [frame] "t3cat"
        [text] → "TÉCNICA"
      [frame] "t3sp" (fill_container×1)
      [text] → "Ayer"
    [text] → "Guía completa: cómo fotografiar sin flash en interiores oscuros"
    [frame] "t3meta"
      [frame] "t3av" (22×22)
        [text] → "JR"
      [text] → "Javi Ruiz"
      [frame] "t3sp2" (fill_container×1)
      [frame] "t3lik"
        [icon_font] (13×13)
        [text] → "124"
      [frame] "t3cm"
        [icon_font] (13×13)
        [text] → "67"
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "fn1" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "fn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "fn3" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "fn4" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "fn5" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **Chats** — 28px / weight:800 / color:#FFFFFF
- **Mensajes** — 13px / weight:500 / color:#FFFFFF70
- **Bots** — 13px / weight:500 / color:#FFFFFF70
- **Foros** — 13px / weight:700 / color:#FFFFFF
- **Todo** — 12px / weight:700 / color:#5B9EF0
- **Rutas** — 12px / weight:normal / color:#FFFFFF60
- **Seguridad** — 12px / weight:normal / color:#FFFFFF60
- **Técnica** — 12px / weight:normal / color:#FFFFFF60
- **RUTAS** — 10px / weight:700 / color:#5B9EF0
- **2h** — 11px / weight:normal / color:#FFFFFF40
- **Fábrica Ford en Leganés — entrada segura por el norte ✅** — 14px / weight:700 / color:#FFFFFF
- **AV** — 9px / weight:700 / color:#FFFFFF
- **Alex Vargas** — 12px / weight:normal / color:#FFFFFF50
- **48** — 12px / weight:normal / color:#FFFFFF40
- **23** — 12px / weight:normal / color:#FFFFFF40
- **SEGURIDAD** — 10px / weight:700 / color:#FF6B6B
- **5h** — 11px / weight:normal / color:#FFFFFF40
- **⚠️ Policía regularmente en Hospital Sur — evitad los martes** — 14px / weight:700 / color:#FFFFFF
- **SM** — 9px / weight:700 / color:#FFFFFF
- **Sara Mendez** — 12px / weight:normal / color:#FFFFFF50
- **87** — 12px / weight:normal / color:#FFFFFF40
- **41** — 12px / weight:normal / color:#FFFFFF40
- **TÉCNICA** — 10px / weight:700 / color:#FFB84D
- **Ayer** — 11px / weight:normal / color:#FFFFFF40
- **Guía completa: cómo fotografiar sin flash en interiores oscuros** — 14px / weight:700 / color:#FFFFFF
- **JR** — 9px / weight:700 / color:#FFFFFF
- **Javi Ruiz** — 12px / weight:normal / color:#FFFFFF50
- **124** — 12px / weight:normal / color:#FFFFFF40
- **67** — 12px / weight:normal / color:#FFFFFF40
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:700 / color:#FFFFFF
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18)
- `wifi` (18×18)
- `search` (20×20)
- `chat_bubble` (16×16)
- `smart_toy` (16×16)
- `forum` (16×16)
- `thumb_up` (13×13)
- `home` (22×22)
- `map` (22×22)
- `storefront` (22×22)
- `person` (22×22)

---

## Android – Mapa (390×844px)

### Estructura de componentes
```
[frame] "Map BG Image" (390×844)
[frame] "Map Overlay TopBottom" (390×844)
[frame] "Status Bar" (390×44)
  [text] "m_time" → "9:41"
  [frame] "m_sp" (fill_container×1)
  [icon_font] "m_bat" (18×18)
  [icon_font] "m_wifi" (18×18)
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "mn1" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "mn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "Tab Mapa ACTIVE" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "mn4" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "mn5" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
[frame] "Top Controls"
  [frame] "Search Bar" (fill_container×52)
    [icon_font] (22×22)
    [text] → "Buscar ciudades, spots o coords..."
    [frame] (fill_container×1)
    [icon_font] (22×22)
  [frame] "Filter Chips" (fill_container×36)
    [frame] "f1"
      [icon_font] (14×14)
      [text] → "Satélite"
    [frame] "f2"
      [text] → "Industrial"
    [frame] "f3"
      [text] → "Hospitales"
    [frame] "f4"
      [icon_font] (16×16)
[frame] "Location Btn" (52×52)
  [icon_font] (24×24)
[icon_font] "Pin 1 Urbex" (40×40)
[icon_font] "Pin 2 Safe" (32×32)
[icon_font] "Pin 3 Alert" (36×36)
[frame] "Selected Spot Card"
  [frame] "sc_top"
    [frame] (12×12)
    [frame] "sc_titleInfo"
      [text] → "Fábrica Textil Abandonada"
      [text] → "A 2.4 km • Dificultad Media"
    [frame] "sc_close" (28×28)
      [icon_font] (16×16)
  [frame] "sc_mid"
    [frame] "sc_img1" (80×60)
    [frame] "sc_img2" (80×60)
    [frame] "sc_img3" (fill_container×60)
      [text] → "+12 fotos"
  [frame] "sc_bot"
    [frame] "sc_btn1" (fill_container×40)
      [icon_font] (18×18)
      [text] → "Ruta segura"
    [frame] "sc_btn2" (fill_container×40)
      [icon_font] (18×18)
      [text] → "Guardar"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:500 / color:#FFFFFF50
- **MAPA** — 9px / weight:700 / color:#FFFFFF
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50
- **Buscar ciudades, spots o coords...** — 14px / weight:normal / color:#FFFFFF60
- **Satélite** — 12px / weight:600 / color:#4ECBA0
- **Industrial** — 12px / weight:normal / color:#FFFFFF
- **Hospitales** — 12px / weight:normal / color:#FFFFFF
- **Fábrica Textil Abandonada** — 16px / weight:700 / color:#FFFFFF
- **A 2.4 km • Dificultad Media** — 12px / weight:normal / color:#FFFFFF60
- **+12 fotos** — 12px / weight:600 / color:#5B9EF0
- **Ruta segura** — 13px / weight:600 / color:#FFFFFF
- **Guardar** — 13px / weight:600 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18) — "m_bat"
- `wifi` (18×18) — "m_wifi"
- `home` (22×22)
- `chat_bubble` (22×22)
- `map` (22×22)
- `storefront` (22×22)
- `person` (22×22)
- `search` (22×22)
- `mic` (22×22)
- `tune` (16×16)
- `my_location` (24×24)
- `location_on` (40×40) — "Pin 1 Urbex"
- `close` (16×16)
- `directions` (18×18)
- `bookmark` (18×18)

---

## Android – Tienda (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] → "9:41"
  [frame] "t_sp" (fill_container×1)
  [icon_font] (18×18)
  [icon_font] (18×18)
[frame] "Header" (390×64)
  [text] → "Tienda"
  [frame] (fill_container×1)
  [frame] "t_favIco" (38×38)
    [icon_font] (20×20)
  [frame] "t_cart" (38×38)
    [icon_font] (20×20)
[frame] "Scroll Content" (390×646)
  [frame] "Top Section"
    [frame] "Search Bar" (fill_container×52)
      [icon_font] (22×22)
      [text] → "Buscar equipo, mapas, guías..."
    [frame] "Filters Area"
      [text] → "Filtrar por"
      [frame] "Chips Row" (fill_container×36)
        [frame] "f_dif"
          [icon_font] (14×14)
          [text] → "Dificultad"
          [icon_font] (14×14)
        [frame] "f_pel"
          [icon_font] (14×14)
          [text] → "Peligro"
          [icon_font] (14×14)
        [frame] "f_pre"
          [text] → "Precio"
          [icon_font] (14×14)
  [frame] "Product Feed"
    [frame] "Column 1"
      [frame] "item1" (fill_container×260)
        [frame] "i1img" (fill_container×170)
          [frame] "i1fav" (28×28)
            [icon_font] (16×16)
        [frame] "i1info" (fill_container×90)
          [text] → "Chaqueta Táctica Ghost"
          [frame] "i1bot"
            [text] → "€ 120.00"
            [icon_font] (18×18)
      [frame] "item3" (fill_container×200)
        [frame] "i3img" (fill_container×110)
          [frame] "i3fav" (28×28)
            [icon_font] (16×16)
        [frame] "i3info" (fill_container×90)
          [text] → "Linterna Pro 5000lm"
          [frame] "i3bot"
            [text] → "€ 45.99"
            [icon_font] (18×18)
      [frame] "item5" (fill_container×230)
        [frame] "i5img" (fill_container×140)
          [frame] "i5fav" (28×28)
            [icon_font] (16×16)
        [frame] "i5info" (fill_container×90)
          [text] → "Guantes Anticorte Lvl5"
          [frame] "i5bot"
            [text] → "€ 24.50"
            [icon_font] (18×18)
      [frame] "item3" (fill_container×200)
        [frame] "i3img" (fill_container×110)
          [frame] "i3fav" (28×28)
            [icon_font] (16×16)
        [frame] "i3info" (fill_container×90)
          [text] → "Linterna Pro 5000lm"
          [frame] "i3bot"
            [text] → "€ 45.99"
            [icon_font] (18×18)
      [frame] "item5" (fill_container×230)
        [frame] "i5img" (fill_container×140)
          [frame] "i5fav" (28×28)
            [icon_font] (16×16)
        [frame] "i5info" (fill_container×90)
          [text] → "Guantes Anticorte Lvl5"
          [frame] "i5bot"
            [text] → "€ 24.50"
            [icon_font] (18×18)
    [frame] "Column 2"
      [frame] "item2" (fill_container×220)
        [frame] "i2img" (fill_container×130)
          [frame] "i2fav" (28×28)
            [icon_font] (16×16)
        [frame] "i2info" (fill_container×90)
          [text] → "Pantalón Cargo Urbex"
          [frame] "i2bot"
            [text] → "€ 85.50"
            [icon_font] (18×18)
      [frame] "item4" (fill_container×260)
        [frame] "i4img" (fill_container×170)
          [frame] "i4fav" (28×28)
            [icon_font] (16×16)
        [frame] "i4info" (fill_container×90)
          [text] → "Botas Trekking Titan"
          [frame] "i4bot"
            [text] → "€ 149.00"
            [icon_font] (18×18)
      [frame] "item6" (fill_container×210)
        [frame] "i6img" (fill_container×120)
          [frame] "i6fav" (28×28)
            [icon_font] (16×16)
        [frame] "i6info" (fill_container×90)
          [text] → "Mochila Explorer 40L"
          [frame] "i6bot"
            [text] → "€ 89.90"
            [icon_font] (18×18)
      [frame] "item4" (fill_container×260)
        [frame] "i4img" (fill_container×170)
          [frame] "i4fav" (28×28)
            [icon_font] (16×16)
        [frame] "i4info" (fill_container×90)
          [text] → "Botas Trekking Titan"
          [frame] "i4bot"
            [text] → "€ 149.00"
            [icon_font] (18×18)
      [frame] "item6" (fill_container×210)
        [frame] "i6img" (fill_container×120)
          [frame] "i6fav" (28×28)
            [icon_font] (16×16)
        [frame] "i6info" (fill_container×90)
          [text] → "Mochila Explorer 40L"
          [frame] "i6bot"
            [text] → "€ 89.90"
            [icon_font] (18×18)
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "tn1" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "tn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "tn3" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "Tab Tienda ACTIVE" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "tn5" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **Tienda** — 28px / weight:800 / color:#FFFFFF
- **Buscar equipo, mapas, guías...** — 14px / weight:normal / color:#FFFFFF60
- **Filtrar por** — 12px / weight:600 / color:#FFFFFF80
- **Dificultad** — 12px / weight:600 / color:#FFB84D
- **Peligro** — 12px / weight:600 / color:#FF6B6B
- **Precio** — 12px / weight:normal / color:#FFFFFFB2
- **Chaqueta Táctica Ghost** — 13px / weight:600 / color:#FFFFFF
- **€ 120.00** — 14px / weight:700 / color:#5B9EF0
- **Linterna Pro 5000lm** — 13px / weight:600 / color:#FFFFFF
- **€ 45.99** — 14px / weight:700 / color:#5B9EF0
- **Guantes Anticorte Lvl5** — 13px / weight:600 / color:#FFFFFF
- **€ 24.50** — 14px / weight:700 / color:#5B9EF0
- **Linterna Pro 5000lm** — 13px / weight:600 / color:#FFFFFF
- **€ 45.99** — 14px / weight:700 / color:#5B9EF0
- **Guantes Anticorte Lvl5** — 13px / weight:600 / color:#FFFFFF
- **€ 24.50** — 14px / weight:700 / color:#5B9EF0
- **Pantalón Cargo Urbex** — 13px / weight:600 / color:#FFFFFF
- **€ 85.50** — 14px / weight:700 / color:#5B9EF0
- **Botas Trekking Titan** — 13px / weight:600 / color:#FFFFFF
- **€ 149.00** — 14px / weight:700 / color:#5B9EF0
- **Mochila Explorer 40L** — 13px / weight:600 / color:#FFFFFF
- **€ 89.90** — 14px / weight:700 / color:#5B9EF0
- **Botas Trekking Titan** — 13px / weight:600 / color:#FFFFFF
- **€ 149.00** — 14px / weight:700 / color:#5B9EF0
- **Mochila Explorer 40L** — 13px / weight:600 / color:#FFFFFF
- **€ 89.90** — 14px / weight:700 / color:#5B9EF0
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:500 / color:#FFFFFF50
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:700 / color:#FFFFFF
- **PERFIL** — 9px / weight:500 / color:#FFFFFF50

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18)
- `wifi` (18×18)
- `bookmark` (20×20)
- `shopping_cart` (20×20)
- `search` (22×22)
- `terrain` (14×14)
- `keyboard_arrow_down` (14×14)
- `warning` (14×14)
- `favorite` (16×16)
- `add_shopping_cart` (18×18)
- `home` (22×22)
- `chat_bubble` (22×22)
- `map` (22×22)
- `storefront` (22×22)
- `person` (22×22)

---

## Android – Perfil (390×844px)

### Estructura de componentes
```
[frame] "BG Image" (390×844)
[frame] "Overlay" (390×844)
[frame] "Status Bar" (390×44)
  [text] → "9:41"
  [frame] "p_sp" (fill_container×1)
  [icon_font] (18×18)
  [icon_font] (18×18)
[frame] "Header" (390×64)
  [text] → "Perfil"
  [frame] (fill_container×1)
  [frame] "p_set" (38×38)
    [icon_font] (20×20)
[frame] "Scroll Content" (390×646)
  [frame] "User Info Card"
    [frame] "u_row" (fill_container×64)
      [frame] "u_av" (64×64)
        [text] → "X"
      [frame] "u_names"
        [text] → "Xabier C."
        [text] → "@xabic_urbex"
      [frame] (fill_container×1)
      [frame] "u_rank"
        [icon_font] (14×14)
        [text] → "Leyenda"
    [frame] "u_stats" (fill_container×44)
      [frame] "s1" (fill_container×fill_container)
        [text] → "124"
        [text] → "Spots"
      [frame] "s2" (fill_container×fill_container)
        [text] → "14"
        [text] → "Posts"
      [frame] "s3" (fill_container×fill_container)
        [text] → "2.1K"
        [text] → "Rept."
  [frame] "Detalles Onboarding"
    [text] → "Perfil de Explorador"
    [frame] "p_chipsRow"
      [frame] "c1"
        [text] → "Experto"
      [frame] "c2"
        [text] → "Hospitales abandonados"
      [frame] "c3"
        [text] → "Regularmente"
      [frame] "c4"
        [text] → "Grupo pequeño"
  [frame] "Recompensas"
    [frame] "w_rwHdr"
      [text] → "Recompensas y Logos"
      [text] → "Ver todas"
    [frame] "p_rwList" (fill_container×80)
      [frame] "rw1" (76×80)
        [icon_font] (24×24)
        [text] → "Leyenda"
      [frame] "rw2" (76×80)
        [icon_font] (24×24)
        [text] → "Pro Foto"
      [frame] "rw3" (76×80)
        [icon_font] (24×24)
        [text] → "Pionero"
      [frame] "rw4" (76×80)
        [icon_font] (24×24)
        [text] → "Misterio"
  [frame] "Publicaciones"
    [frame] "w_poHdr"
      [text] → "Tus Fotos y Visitas"
      [frame] "p_upBtn"
        [icon_font] (16×16)
        [text] → "Subir nuevo"
    [frame] "Post Grid"
      [frame] "p1" (165×165)
        [icon_font] "i1" (18×18)
      [frame] "p2" (165×165)
        [icon_font] "i2" (18×18)
      [frame] "p3" (165×165)
      [frame] "p4" (165×165)
  [frame] "Publicaciones"
    [frame] "w_poHdr"
      [text] → "Tus Fotos y Visitas"
      [frame] "p_upBtn"
        [icon_font] (16×16)
        [text] → "Subir nuevo"
    [frame] "Post Grid"
      [frame] "p1" (165×165)
        [icon_font] "i1" (18×18)
      [frame] "p2" (165×165)
        [icon_font] "i2" (18×18)
      [frame] "p3" (165×165)
        [icon_font] "i3" (18×18)
      [frame] "p4" (165×165)
        [icon_font] "i4" (18×18)
[frame] "Nav Wrapper" (390×90)
  [frame] "Glass Pill" (fill_container×70)
    [frame] "pn1" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CASA"
    [frame] "pn2" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "CHATS"
    [frame] "pn3" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "MAPA"
    [frame] "pn4" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "TIENDA"
    [frame] "Tab Perfil ACTIVE" (fill_container×fill_container)
      [icon_font] (22×22)
      [text] → "PERFIL"
```

### Textos y contenido

- **9:41** — 14px / weight:600 / color:#FFFFFF
- **Perfil** — 28px / weight:800 / color:#FFFFFF
- **X** — 26px / weight:700 / color:#FFFFFF
- **Xabier C.** — 18px / weight:700 / color:#FFFFFF
- **@xabic_urbex** — 13px / weight:normal / color:#FFFFFF80
- **Leyenda** — 12px / weight:700 / color:#FFB84D
- **124** — 14px / weight:700 / color:#FFFFFF
- **Spots** — 10px / weight:500 / color:#FFFFFF80
- **14** — 14px / weight:700 / color:#FFFFFF
- **Posts** — 10px / weight:500 / color:#FFFFFF80
- **2.1K** — 14px / weight:700 / color:#FFFFFF
- **Rept.** — 10px / weight:500 / color:#FFFFFF80
- **Perfil de Explorador** — 14px / weight:700 / color:#FFFFFF
- **Experto** — 10px / weight:600 / color:#5B9EF0
- **Hospitales abandonados** — 10px / weight:normal / color:#FFFFFFB2
- **Regularmente** — 10px / weight:normal / color:#FFFFFFB2
- **Grupo pequeño** — 10px / weight:normal / color:#FFFFFFB2
- **Recompensas y Logos** — 18px / weight:700 / color:#FFFFFF
- **Ver todas** — 12px / weight:600 / color:#5B9EF0
- **Leyenda** — 10px / weight:700 / color:#FFB84D
- **Pro Foto** — 10px / weight:600 / color:#FFFFFFB2
- **Pionero** — 10px / weight:600 / color:#FFFFFFB2
- **Misterio** — 10px / weight:600 / color:#FFFFFF40
- **Tus Fotos y Visitas** — 18px / weight:700 / color:#FFFFFF
- **Subir nuevo** — 12px / weight:600 / color:#FFFFFF
- **Tus Fotos y Visitas** — 18px / weight:700 / color:#FFFFFF
- **Subir nuevo** — 12px / weight:600 / color:#FFFFFF
- **CASA** — 9px / weight:500 / color:#FFFFFF50
- **CHATS** — 9px / weight:500 / color:#FFFFFF50
- **MAPA** — 9px / weight:500 / color:#FFFFFF50
- **TIENDA** — 9px / weight:500 / color:#FFFFFF50
- **PERFIL** — 9px / weight:700 / color:#FFFFFF

### Iconos (Material Symbols Rounded)

- `battery_full` (18×18)
- `wifi` (18×18)
- `settings` (20×20)
- `local_fire_department` (14×14)
- `photo_camera` (24×24)
- `map` (24×24)
- `lock` (24×24)
- `add_circle` (16×16)
- `photo_library` (18×18) — "i1"
- `location_on` (18×18) — "i2"
- `home` (22×22)
- `chat_bubble` (22×22)
- `storefront` (22×22)
- `person` (22×22)

---

