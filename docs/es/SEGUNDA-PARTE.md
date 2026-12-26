# Segunda parte: el mapa

**Pulsa en un sitio para ir a él**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta. Los que salen en negro no tienen dibujo en el juego.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:96px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-b"><div class="plano" style="width:1168px;height:1220px">
<svg width="1168" height="1220"><line x1="246" y1="214" x2="414" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="214" x2="414" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="366" x2="78" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="518" x2="246" y2="518" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="518" x2="78" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="670" x2="78" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="974" x2="246" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="1126" x2="246" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="822" x2="918" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="822" x2="750" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="1086" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="918" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="366" x2="582" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="366" x2="582" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="366" x2="750" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="918" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="518" x2="582" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="518" x2="414" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="518" x2="582" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="670" x2="582" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="670" x2="246" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="670" x2="750" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="670" x2="918" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="670" x2="1086" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="670" x2="918" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="670" x2="246" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="822" x2="246" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="822" x2="246" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="62" x2="750" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="62" x2="750" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="62" x2="918" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="214" x2="918" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="214" x2="918" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="366" x2="918" y2="518" stroke="#6a6aa8" stroke-width="3"/></svg>
<a href="#b1" style="left:182px;top:166px"><img src="../imagenes/loc_b_01.png" alt="Las ovejas">1. Las ovejas</a>
<a href="#b2" style="left:350px;top:166px"><img src="../imagenes/loc_b_02.png" alt="El carro">2. El carro</a>
<a href="#b3" style="left:14px;top:318px"><img src="../imagenes/loc_b_03.png" alt="Tierras áridas">3. Tierras áridas</a>
<a href="#b4" style="left:14px;top:470px"><img src="../imagenes/loc_b_04.png" alt="El molino de fuera">4. El molino de fuera</a>
<a href="#b5" style="left:14px;top:622px"><img src="../imagenes/loc_b_05.png" alt="Camino de carros">5. Camino de carros</a>
<a href="#b11" style="left:182px;top:470px"><img src="../imagenes/loc_b_11.png" alt="Dentro del molino">11. Dentro del molino</a>
<a href="#b12" style="left:14px;top:926px"><img src="../imagenes/loc_b_12.png" alt="La casa">12. La casa</a>
<a href="#b13" style="left:182px;top:1078px"><img src="../imagenes/loc_b_13.png" alt="La barbería">13. La barbería</a>
<a href="#b14" style="left:686px;top:774px"><img src="../imagenes/loc_b_14.png" alt="La posada">14. La posada</a>
<a href="#b15" style="left:854px;top:774px"><img src="../imagenes/loc_b_15.png" alt="Las tres puertas">15. Las tres puertas</a>
<a href="#b16" style="left:1022px;top:774px"><img src="../imagenes/loc_b_16.png" alt="Dormitorio">16. Dormitorio</a>
<a href="#b17" style="left:854px;top:926px"><img src="../imagenes/loc_b_17.png" alt="El otro dormitorio">17. El otro dormitorio</a>
<a href="#b21" style="left:350px;top:318px"><img src="../imagenes/loc_b_21.png" alt="Bosque de encinas">21. Bosque de encinas</a>
<a href="#b22" style="left:518px;top:318px"><img src="../imagenes/loc_b_22.png" alt="Bosque espléndido">22. Bosque espléndido</a>
<a href="#b23" style="left:686px;top:318px"><img src="../imagenes/loc_b_23.png" alt="Frontera del monte">23. Frontera del monte</a>
<a href="#b24" style="left:350px;top:470px"><img src="../imagenes/loc_b_24.png" alt="El romero">24. El romero</a>
<a href="#b25" style="left:518px;top:470px"><img src="../imagenes/loc_b_25.png" alt="Las moras">25. Las moras</a>
<a href="#b26" style="left:350px;top:622px"><img src="../imagenes/loc_b_26.png" alt="Vista del pueblo">26. Vista del pueblo</a>
<a href="#b27" style="left:518px;top:622px"><img src="../imagenes/loc_b_27.png" alt="Bosque y más bosque">27. Bosque y más bosque</a>
<a href="#b28" style="left:686px;top:622px"><img src="../imagenes/loc_b_28.png" alt="Puerta de la posada">28. Puerta de la posada</a>
<a href="#b29" style="left:854px;top:622px"><img src="../imagenes/loc_b_29.png" alt="El naranjo">29. El naranjo</a>
<a href="#b31" style="left:182px;top:622px"><img src="../imagenes/loc_b_31.png" alt="Calle sombría">31. Calle sombría</a>
<a href="#b32" style="left:14px;top:774px"><img src="../imagenes/loc_b_32.png" alt="Almagro">32. Almagro</a>
<a href="#b33" style="left:182px;top:774px"><img src="../imagenes/loc_b_33.png" alt="La plaza mayor">33. La plaza mayor</a>
<a href="#b34" style="left:182px;top:926px"><img src="../imagenes/loc_b_34.png" alt="El callejón">34. El callejón</a>
<a href="#b41" style="left:518px;top:14px"><img src="../imagenes/loc_b_41.png" alt="La cueva">41. La cueva</a>
<a href="#b42" style="left:686px;top:14px"><img src="../imagenes/loc_b_42.png" alt="El león">42. El león</a>
<a href="#b43" style="left:854px;top:14px"><img src="../imagenes/loc_b_43.png" alt="La cima">43. La cima</a>
<a href="#b44" style="left:686px;top:166px"><img src="../imagenes/loc_b_44.png" alt="Las piedras">44. Las piedras</a>
<a href="#b45" style="left:854px;top:166px"><img src="../imagenes/loc_b_45.png" alt="El sendero">45. El sendero</a>
<a href="#b46" style="left:854px;top:318px"><img src="../imagenes/loc_b_46.png" alt="La colina">46. La colina</a>
<a href="#b47" style="left:854px;top:470px"><img src="../imagenes/loc_b_47.png" alt="Pie de las colinas">47. Pie de las colinas</a>
<a href="#b60" style="left:1022px;top:622px"><img src="../imagenes/loc_b_60.png" alt="La copa del naranjo">60. La copa del naranjo</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b1"><p><strong>1. Las ovejas</strong></p>
<p><img src="../imagenes/loc_b_01.png" alt="Las ovejas"></p>
<p>BONITOS ESTOS PARAJES DE LA MANCHA. AHORA LAS OVEJAS TE IMPIDEN EL ACCESO HACIA EL OESTE. EL CAMINO SIGUE HACIA EL ESTE.</p>
<p>Aquí hay: una botella de vino, una espada y una camisa (los llevas al empezar).</p>
<p class="salidas"><a href="#b2">Este: El carro</a></p>
</div>
<div class="sitio" id="b2"><p><strong>2. El carro</strong></p>
<p><img src="../imagenes/loc_b_02.png" alt="El carro"></p>
<p>UN CARRO GUARDADO POR UNOS MONJES ESTA HACIENDO UN ALTO EN EL CAMINO. EL CAMINO VA DE OESTE A SUR.</p>
<p>Aquí hay: un papiro (con ESPERAR).</p>
<p class="salidas"><a href="#b21">Sur: Bosque de encinas</a> <em>(cuando el carro se aparta: ESPERAR)</em><br><a href="#b1">Oeste: Las ovejas</a></p>
</div>
<div class="sitio" id="b3"><p><strong>3. Tierras áridas</strong></p>
<p><img src="../imagenes/loc_b_03.png" alt="Tierras áridas"></p>
<p>QUE ARIDAS SON LAS TIERRAS EN ESTOS PARAJES MANCHEGOS. EL CAMINO SE ACABA AQUI. PARA VOLVER VES AL SUR.</p>
<p>Aquí hay: una pala.</p>
<p class="salidas"><a href="#b4">Sur: El molino de fuera</a></p>
</div>
<div class="sitio" id="b4"><p><strong>4. El molino de fuera</strong></p>
<p><img src="../imagenes/loc_b_04.png" alt="El molino de fuera"></p>
<p>DESDE ESTE LUGAR DE LA MANCHA PUEDES OBSERVAR HACIA EL ESTE UN TIPICO MOLINO. UN CAMINO VA DE SUR A NORTE.</p>
<p class="salidas"><a href="#b11">Entrar en el molino con cuidado: Dentro del molino</a> <em>(ENTRAR MOLINO CUIDADO; sin CUIDADO, te matas)</em><br><a href="#b5">Sur: Camino de carros</a><br><a href="#b3">Norte: Tierras áridas</a></p>
</div>
<div class="sitio" id="b5"><p><strong>5. Camino de carros</strong></p>
<p><img src="../imagenes/loc_b_05.png" alt="Camino de carros"></p>
<p>ESTE CAMINO DE CARROS EN EL QUE TE HALLAS CONDUCE AL NORTE. EL PUEBLO QUEDA A TUS ESPALDAS AL SUR.</p>
<p class="salidas"><a href="#b32">Sur: Almagro</a><br><a href="#b4">Norte: El molino de fuera</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. Dentro del molino</strong></p>
<p><img src="../imagenes/loc_b_11.png" alt="Dentro del molino"></p>
<p>HAS ENTRADO EN EL MOLINO. EN EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA HACIA EL OESTE.</p>
<p>Aquí hay: un poco de sal (con EXAMINAR SACOS), una barra de pan (con COGER PAN).</p>
<p class="salidas"><a href="#b4">Oeste: El molino de fuera</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. La casa</strong></p>
<p><img src="../imagenes/loc_b_12.png" alt="La casa"></p>
<p>BONITA Y ACOGEDORA ESTA HABITACION DE ALMAGRO. ESTA CASA TE RECUERDA A UNA MUY ESPECIAL. LA PUERTA ESTA AL ESTE.</p>
<p>Aquí hay: una botella de aceite, un trozo de bacalao (con COGER BACALAO).</p>
<p class="salidas"><a href="#b34">Este: El callejón</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. La barbería</strong></p>
<p><img src="../imagenes/loc_b_13.png" alt="La barbería"></p>
<p>HAS ENTRADO AL INTERIOR DE LA BARBERIA. UN ESPEJO GOBIERNA LA PARED IZQUIERDA DE ESTA HABITACION. LA PUERTA DE SALIDA QUEDA AL NORTE.</p>
<p>Aquí hay: una bacía (con CANTAR).</p>
<p class="salidas"><a href="#b34">Norte: El callejón</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. La posada</strong></p>
<p><img src="../imagenes/loc_b_14.png" alt="La posada"></p>
<p>ESTAS EN LA ENTRADA DE LA POSADA. UN HOMBRE VIGILA UNA PUERTA SITUADA HACIA EL ESTE. UN CARTEL CUELGA DE LA PARED. LA PUERTA DE SALIDA ESTA HACIA EL NORTE.</p>
<p class="salidas"><a href="#b15">Este: Las tres puertas</a> <em>(con la bacía puesta: PONER BACÍA)</em><br><a href="#b28">Norte: Puerta de la posada</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Las tres puertas</strong></p>
<p><img src="../imagenes/loc_b_15.png" alt="Las tres puertas"></p>
<p>UNA TENUE LUZ TE DEJA DIVISAR TRES PUERTAS:UNA HACIA EL ESTE OTRA AL SUR Y OTRA AL OESTE.POCA COSA MAS DE INTERES.</p>
<p class="salidas"><a href="#b14">Oeste: La posada</a><br><a href="#b16">Este: Dormitorio</a><br><a href="#b17">Sur: El otro dormitorio</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. Dormitorio</strong></p>
<p><img src="../imagenes/loc_b_16.png" alt="Dormitorio"></p>
<p>ESTAS EN UN DORMITORIO DE LA POSADA. UNA VENTANA ES LO UNICO QUE ROMPE CON LA REGULARIDAD DE LA PARED. PUEDES IR AL OESTE.</p>
<p>Aquí hay: una llave (con HACER CAMA).</p>
<p class="salidas"><a href="#b15">Oeste: Las tres puertas</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. El otro dormitorio</strong></p>
<p><img src="../imagenes/loc_b_17.png" alt="El otro dormitorio"></p>
<p>UNA DE LAS DOS HABITACIONES DE LA POSADA. A TRAVES DE LA VENTANA PUEDES VER EL BONITO PAISAJE. PUEDES IR AL NORTE.</p>
<p class="salidas"><a href="#b15">Norte: Las tres puertas</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. Bosque de encinas</strong></p>
<p><img src="../imagenes/loc_b_21.png" alt="Bosque de encinas"></p>
<p>VAS POR UN CAMINO RODEANDO EL BOSQUE DE ENCINAS. ESTE LABERINTICO CAMINO SIGUE HACIA EL ESTE Y AL NORTE.</p>
<p>Aquí hay: dos docenas de bellotas (con GOLPEAR ARBOLES).</p>
<p class="salidas"><a href="#b22">Este: Bosque espléndido</a><br><a href="#b2">Norte: El carro</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. Bosque espléndido</strong></p>
<p><img src="../imagenes/loc_b_22.png" alt="Bosque espléndido"></p>
<p>SIGUES EN ESTE ESPLENDIDO BOSQUE CUYOS ARBOLES DEJAN PASAR ALGUN QUE OTRO RAYO DE SOL. PUEDES IR AL SUR ESTE Y OESTE.</p>
<p class="salidas"><a href="#b25">Sur: Las moras</a><br><a href="#b23">Este: Frontera del monte</a><br><a href="#b21">Oeste: Bosque de encinas</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. Frontera del monte</strong></p>
<p><img src="../imagenes/loc_b_23.png" alt="Frontera del monte"></p>
<p>LA FRONTERA ENTRE EL BOSQUE Y EL MONTE. TU ELIGES PUEDES IR AL ESTE O AL OESTE.</p>
<p class="salidas"><a href="#b46">Este: La colina</a><br><a href="#b22">Oeste: Bosque espléndido</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. El romero</strong></p>
<p><img src="../imagenes/loc_b_24.png" alt="El romero"></p>
<p>ESTAS SUMERGIDO EN EL BOSQUE. LAS HOJA SECAS QUE HAN CAIDO DE LOS ARBOLES HACEN UNA ALFOMBRA EN EL SUELO. ESTE Y SUR SON TUS SALIDAS.</p>
<p>Aquí hay: un poco de romero (con COGER ROMERO).</p>
<p class="salidas"><a href="#b25">Este: Las moras</a><br><a href="#b26">Sur: Vista del pueblo</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. Las moras</strong></p>
<p><img src="../imagenes/loc_b_25.png" alt="Las moras"></p>
<p>ESTE CAMINO EN PLENO BOSQUE DE LA MANCHA SE DIVIDE EN TRES. UNO VA AL SUR. OTRO AL NORTE Y EL ULTIMO AL OESTE.</p>
<p>Aquí hay: unas cuantas moras (con COGER MORAS).</p>
<p class="salidas"><a href="#b24">Oeste: El romero</a><br><a href="#b27">Sur: Bosque y más bosque</a><br><a href="#b22">Norte: Bosque espléndido</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. Vista del pueblo</strong></p>
<p><img src="../imagenes/loc_b_26.png" alt="Vista del pueblo"></p>
<p>DESDE ESTA ZONA DEL BOSQUE PUEDES DIVISAR NO MUY LEJOS EN DIRECCION OESTE UN PUEBLECILLO. EL BOSQUE PROSIGUE HACIA EL NORTE Y ESTE.</p>
<p class="salidas"><a href="#b24">Norte: El romero</a><br><a href="#b27">Este: Bosque y más bosque</a><br><a href="#b31">Oeste: Calle sombría</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. Bosque y más bosque</strong></p>
<p><img src="../imagenes/loc_b_27.png" alt="Bosque y más bosque"></p>
<p>BOSQUE Y MAS BOSQUE. TODOS LOS CAMINOS LLEVAN AL BOSQUE. PUEDES ELEGIR ENTRE ESTE OESTE Y NORTE.</p>
<p class="salidas"><a href="#b25">Norte: Las moras</a><br><a href="#b28">Este: Puerta de la posada</a><br><a href="#b26">Oeste: Vista del pueblo</a></p>
</div>
<div class="sitio" id="b28"><p><strong>28. Puerta de la posada</strong></p>
<p><img src="../imagenes/loc_b_28.png" alt="Puerta de la posada"></p>
<p>SIGUES UN CAMINILLO POR EL BOSQUE. UNA PUERTA DE UNA POSADA SE HALLA HACIA EL SUR. TAMBIEN PUEDES IR AL ESTE Y OESTE.</p>
<p class="salidas"><a href="#b29">Este: El naranjo</a><br><a href="#b27">Oeste: Bosque y más bosque</a><br><a href="#b14">Sur: La posada</a></p>
</div>
<div class="sitio" id="b29"><p><strong>29. El naranjo</strong></p>
<p><img src="../imagenes/loc_b_29.png" alt="El naranjo"></p>
<p>UN NARANJO EN LA MANCHA!TAN RARO COMO UN MANZANO! ESTO PARECE IMPOSIBLE PERO ES CIERTO. UN CAMINO VA DE NORTE A OESTE.</p>
<p class="salidas"><a href="#b60">Subir: La copa del naranjo</a><br><a href="#b47">Norte: Pie de las colinas</a><br><a href="#b28">Oeste: Puerta de la posada</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Calle sombría</strong></p>
<p><img src="../imagenes/loc_b_31.png" alt="Calle sombría"></p>
<p>SOMBRIA Y TENEBROSA ESTA CALLE DE ALMAGRO. UNA CALLE VA DE ESTE A SUR.</p>
<p class="salidas"><a href="#b26">Este: Vista del pueblo</a><br><a href="#b33">Sur: La plaza mayor</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. Almagro</strong></p>
<p><img src="../imagenes/loc_b_32.png" alt="Almagro"></p>
<p>AL NORTE PUEDES VER EN LA LEJANIA UN MOLINO. MIENTRAS DESDE ESTA HERMOSA CALLE DE ALMAGRO PUEDES IR AL ESTE.</p>
<p class="salidas"><a href="#b5">Norte: Camino de carros</a><br><a href="#b33">Este: La plaza mayor</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. La plaza mayor</strong></p>
<p><img src="../imagenes/loc_b_33.png" alt="La plaza mayor"></p>
<p>ESTAS EN LA PLAZA MAYOR. TRES SON LAS CALLES QUE NACEN EN ESTA PLAZA: UNA AL NORTE OTRA AL SUR Y UNA TERCERA AL OESTE.</p>
<p class="salidas"><a href="#b32">Oeste: Almagro</a><br><a href="#b34">Sur: El callejón</a><br><a href="#b31">Norte: Calle sombría</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. El callejón</strong></p>
<p><img src="../imagenes/loc_b_34.png" alt="El callejón"></p>
<p>ESTE CALLEJON SE ACABA AQUI. ESTO NO TIENE SALIDA AUNQUE QUIZAS ESA PUERTA HACIA EL SUR O ESA HACIA EL OESTE TE ABRAN NUEVOS MUNDOS. YO IRIA AL SUR.</p>
<p class="salidas"><a href="#b12">Oeste: La casa</a> <em>(con la casa abierta: ABRIR PUERTA teniendo la llave)</em><br><a href="#b33">Norte: La plaza mayor</a><br><a href="#b13">Sur: La barbería</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. La cueva</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="La cueva"></p>
<p>ESTAS EN EL INTERIOR DE UNA OSCURA CUEVA. EL SUELO ESTA FORMADO POR UNA TIERRA REMOVIDA. LA SALIDA DE LA CUEVA ESTA HACIA EL ESTE.</p>
<p>Aquí hay: una botella transparente (con DEJAR VINO), una botella vacía (con DEJAR ACEITE), un caldero (con CAVAR).</p>
<p class="salidas"><a href="#b42">Este: El león</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. El león</strong></p>
<p><img src="../imagenes/loc_b_42.png" alt="El león"></p>
<p>HAS LLEGADO AL FINAL DEL CAMINO. PUEDES VER LA ENTRADA DE UNA CUEVA EN EL OESTE. UN LEON VIGILA ESTOS PARAJES. TAMBIEN PUEDES IR AL SUR.</p>
<p class="salidas"><a href="#b41">Oeste: La cueva</a> <em>(con el león amansado: CANTAR; si no, te mata)</em><br><a href="#b44">Sur: Las piedras</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. La cima</strong></p>
<p><img src="../imagenes/loc_b_43.png" alt="La cima"></p>
<p>HAS LLEGADO A LA CIMA DEL MONTE. DESDE AQUI PUEDES VER UNA BELLISIMA VISTA DE LA MANCHA PUEDES IR AL SUR.</p>
<p>Aquí hay: un clavo.</p>
<p class="salidas"><a href="#b45">Sur: El sendero</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. Las piedras</strong></p>
<p><img src="../imagenes/loc_b_44.png" alt="Las piedras"></p>
<p>MIENTRA CAMINAS POR ESTE CAMINO QUE VA DE ESTE A NORTE LAS PIEDRAS VAN RODANDO HACIA ABAJO. YO NO MIRARIA ABAJO.</p>
<p class="salidas"><a href="#b42">Norte: El león</a><br><a href="#b45">Este: El sendero</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. El sendero</strong></p>
<p><img src="../imagenes/loc_b_45.png" alt="El sendero"></p>
<p>UN ESTRECHISIMO SENDERO SE DIVIDE EN TRES CAMINOS A CUAL PEOR. UNO VA AL ESTE OTRO AL NORTE Y UN TERCERO AL SUR.</p>
<p class="salidas"><a href="#b43">Norte: La cima</a><br><a href="#b46">Sur: La colina</a><br><a href="#b44">Oeste: Las piedras</a></p>
</div>
<div class="sitio" id="b46"><p><strong>46. La colina</strong></p>
<p><img src="../imagenes/loc_b_46.png" alt="La colina"></p>
<p>DESDE ESTE PUNTO DE LA COLINA PUEDES IR HACIA EL BOSQUE AL OESTE O SEGUIR EN EL MONTE AL NORTE O AL SUR.</p>
<p class="salidas"><a href="#b45">Norte: El sendero</a><br><a href="#b47">Sur: Pie de las colinas</a><br><a href="#b23">Oeste: Frontera del monte</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. Pie de las colinas</strong></p>
<p><img src="../imagenes/loc_b_47.png" alt="Pie de las colinas"></p>
<p>ESTAS AL PIE DE LAS COLINAS. UN EMPINADISIMO SENDERO VA HACIA EL NORTE. SI TIENES VERTIGO MAS VALE QUE VAYAS AL SUR.</p>
<p class="salidas"><a href="#b46">Norte: La colina</a><br><a href="#b29">Sur: El naranjo</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. La copa del naranjo</strong></p>
<p><img src="../imagenes/loc_b_60.png" alt="La copa del naranjo"></p>
<p>ESTAS EN LA COPA DE UN NARANJO. ESTE ARBOL NO TIENE FRUTOS. ANTES DE QUE TE PUEDAS CAER BAJA.</p>
<p>Aquí hay: una ramita.</p>
<p class="salidas"><a href="#b29">Bajar: El naranjo</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b1',false);
})();
</script>

## Escenas

![el carro de los monjes](../imagenes/dibuja_carro.gif)

![los molinos](../imagenes/dibuja_molinos.gif)

![luchar con ellos](../imagenes/muerte_molino.gif)

![el barbero](../imagenes/partida_barbero.gif)

![la cueva](../imagenes/dibuja_cueva.gif)

![el bálsamo](../imagenes/partida_balsamo.gif)

*A estas escenas se llega escribiendo en la memoria el sitio y lo que se lleva.*

El mapa entero en una imagen:

[![el mapa de la segunda parte](../imagenes/mapa_parte2_peq.png)](../imagenes/mapa_parte2.png)
