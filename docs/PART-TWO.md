# Part two: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. Those in black have no picture in the game. The original text comes first, then the translation.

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
<a href="#b1" style="left:182px;top:166px"><img src="imagenes/loc_b_01.png" alt="The sheep">1. The sheep</a>
<a href="#b2" style="left:350px;top:166px"><img src="imagenes/loc_b_02.png" alt="The cart">2. The cart</a>
<a href="#b3" style="left:14px;top:318px"><img src="imagenes/loc_b_03.png" alt="Arid land">3. Arid land</a>
<a href="#b4" style="left:14px;top:470px"><img src="imagenes/loc_b_04.png" alt="Outside the mill">4. Outside the mill</a>
<a href="#b5" style="left:14px;top:622px"><img src="imagenes/loc_b_05.png" alt="Cart track">5. Cart track</a>
<a href="#b11" style="left:182px;top:470px"><img src="imagenes/loc_b_11.png" alt="Inside the mill">11. Inside the mill</a>
<a href="#b12" style="left:14px;top:926px"><img src="imagenes/loc_b_12.png" alt="The house">12. The house</a>
<a href="#b13" style="left:182px;top:1078px"><img src="imagenes/loc_b_13.png" alt="The barber&#x27;s">13. The barber&#x27;s</a>
<a href="#b14" style="left:686px;top:774px"><img src="imagenes/loc_b_14.png" alt="The inn">14. The inn</a>
<a href="#b15" style="left:854px;top:774px"><img src="imagenes/loc_b_15.png" alt="Three doors">15. Three doors</a>
<a href="#b16" style="left:1022px;top:774px"><img src="imagenes/loc_b_16.png" alt="Bedroom">16. Bedroom</a>
<a href="#b17" style="left:854px;top:926px"><img src="imagenes/loc_b_17.png" alt="The other bedroom">17. The other bedroom</a>
<a href="#b21" style="left:350px;top:318px"><img src="imagenes/loc_b_21.png" alt="Holm oak wood">21. Holm oak wood</a>
<a href="#b22" style="left:518px;top:318px"><img src="imagenes/loc_b_22.png" alt="Splendid wood">22. Splendid wood</a>
<a href="#b23" style="left:686px;top:318px"><img src="imagenes/loc_b_23.png" alt="Edge of the hills">23. Edge of the hills</a>
<a href="#b24" style="left:350px;top:470px"><img src="imagenes/loc_b_24.png" alt="The rosemary">24. The rosemary</a>
<a href="#b25" style="left:518px;top:470px"><img src="imagenes/loc_b_25.png" alt="The blackberries">25. The blackberries</a>
<a href="#b26" style="left:350px;top:622px"><img src="imagenes/loc_b_26.png" alt="View of the village">26. View of the village</a>
<a href="#b27" style="left:518px;top:622px"><img src="imagenes/loc_b_27.png" alt="Forest and more forest">27. Forest and more forest</a>
<a href="#b28" style="left:686px;top:622px"><img src="imagenes/loc_b_28.png" alt="The inn&#x27;s door">28. The inn&#x27;s door</a>
<a href="#b29" style="left:854px;top:622px"><img src="imagenes/loc_b_29.png" alt="The orange tree">29. The orange tree</a>
<a href="#b31" style="left:182px;top:622px"><img src="imagenes/loc_b_31.png" alt="Gloomy street">31. Gloomy street</a>
<a href="#b32" style="left:14px;top:774px"><img src="imagenes/loc_b_32.png" alt="Almagro">32. Almagro</a>
<a href="#b33" style="left:182px;top:774px"><img src="imagenes/loc_b_33.png" alt="The main square">33. The main square</a>
<a href="#b34" style="left:182px;top:926px"><img src="imagenes/loc_b_34.png" alt="The alley">34. The alley</a>
<a href="#b41" style="left:518px;top:14px"><img src="imagenes/loc_b_41.png" alt="The cave">41. The cave</a>
<a href="#b42" style="left:686px;top:14px"><img src="imagenes/loc_b_42.png" alt="The lion">42. The lion</a>
<a href="#b43" style="left:854px;top:14px"><img src="imagenes/loc_b_43.png" alt="The summit">43. The summit</a>
<a href="#b44" style="left:686px;top:166px"><img src="imagenes/loc_b_44.png" alt="The stones">44. The stones</a>
<a href="#b45" style="left:854px;top:166px"><img src="imagenes/loc_b_45.png" alt="The path">45. The path</a>
<a href="#b46" style="left:854px;top:318px"><img src="imagenes/loc_b_46.png" alt="The hill">46. The hill</a>
<a href="#b47" style="left:854px;top:470px"><img src="imagenes/loc_b_47.png" alt="Foot of the hills">47. Foot of the hills</a>
<a href="#b60" style="left:1022px;top:622px"><img src="imagenes/loc_b_60.png" alt="Up the orange tree">60. Up the orange tree</a>
</div></div>
<p><button id="todas-b" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-b">
<div class="sitio" id="b1"><p><strong>1. The sheep</strong></p>
<p><img src="imagenes/loc_b_01.png" alt="The sheep"></p>
<p>BONITOS ESTOS PARAJES DE LA MANCHA. AHORA LAS OVEJAS TE IMPIDEN EL ACCESO HACIA EL OESTE. EL CAMINO SIGUE HACIA EL ESTE.</p>
<p class="trad">Lovely, these parts of La Mancha. Now the sheep block your way west. The path goes on east.</p>
<p>Here you find: a bottle of wine, a sword and a shirt (you start with them).</p>
<p class="salidas"><a href="#b2">East: The cart</a></p>
</div>
<div class="sitio" id="b2"><p><strong>2. The cart</strong></p>
<p><img src="imagenes/loc_b_02.png" alt="The cart"></p>
<p>UN CARRO GUARDADO POR UNOS MONJES ESTA HACIENDO UN ALTO EN EL CAMINO. EL CAMINO VA DE OESTE A SUR.</p>
<p class="trad">A cart guarded by some monks is making a stop on the road. The road runs from west to south.</p>
<p>Here you find: a papyrus (with ESPERAR).</p>
<p class="salidas"><a href="#b21">South: Holm oak wood</a> <em>(once the cart moves aside: ESPERAR (wait))</em><br><a href="#b1">West: The sheep</a></p>
</div>
<div class="sitio" id="b3"><p><strong>3. Arid land</strong></p>
<p><img src="imagenes/loc_b_03.png" alt="Arid land"></p>
<p>QUE ARIDAS SON LAS TIERRAS EN ESTOS PARAJES MANCHEGOS. EL CAMINO SE ACABA AQUI. PARA VOLVER VES AL SUR.</p>
<p class="trad">How arid the land is in these parts of La Mancha. The path ends here. To go back, go south.</p>
<p>Here you find: a spade.</p>
<p class="salidas"><a href="#b4">South: Outside the mill</a></p>
</div>
<div class="sitio" id="b4"><p><strong>4. Outside the mill</strong></p>
<p><img src="imagenes/loc_b_04.png" alt="Outside the mill"></p>
<p>DESDE ESTE LUGAR DE LA MANCHA PUEDES OBSERVAR HACIA EL ESTE UN TIPICO MOLINO. UN CAMINO VA DE SUR A NORTE.</p>
<p class="trad">From this spot in La Mancha you can see a typical windmill to the east. A path runs from south to north.</p>
<p class="salidas"><a href="#b11">Enter the mill carefully: Inside the mill</a> <em>(ENTRAR MOLINO CUIDADO; without CUIDADO, you die)</em><br><a href="#b5">South: Cart track</a><br><a href="#b3">North: Arid land</a></p>
</div>
<div class="sitio" id="b5"><p><strong>5. Cart track</strong></p>
<p><img src="imagenes/loc_b_05.png" alt="Cart track"></p>
<p>ESTE CAMINO DE CARROS EN EL QUE TE HALLAS CONDUCE AL NORTE. EL PUEBLO QUEDA A TUS ESPALDAS AL SUR.</p>
<p class="trad">The cart track you are on leads north. The village is behind you, to the south.</p>
<p class="salidas"><a href="#b32">South: Almagro</a><br><a href="#b4">North: Outside the mill</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. Inside the mill</strong></p>
<p><img src="imagenes/loc_b_11.png" alt="Inside the mill"></p>
<p>HAS ENTRADO EN EL MOLINO. EN EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA HACIA EL OESTE.</p>
<p class="trad">You have entered the windmill. In the middle of the room there are a few sacks. The way out is to the west.</p>
<p>Here you find: some salt (with EXAMINAR SACOS), a loaf of bread (with COGER PAN).</p>
<p class="salidas"><a href="#b4">West: Outside the mill</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. The house</strong></p>
<p><img src="imagenes/loc_b_12.png" alt="The house"></p>
<p>BONITA Y ACOGEDORA ESTA HABITACION DE ALMAGRO. ESTA CASA TE RECUERDA A UNA MUY ESPECIAL. LA PUERTA ESTA AL ESTE.</p>
<p class="trad">Nice and cosy, this room in Almagro. This house reminds you of a very special one. The door is to the east.</p>
<p>Here you find: a bottle of oil, a piece of cod (with COGER BACALAO).</p>
<p class="salidas"><a href="#b34">East: The alley</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. The barber&#x27;s</strong></p>
<p><img src="imagenes/loc_b_13.png" alt="The barber&#x27;s"></p>
<p>HAS ENTRADO AL INTERIOR DE LA BARBERIA. UN ESPEJO GOBIERNA LA PARED IZQUIERDA DE ESTA HABITACION. LA PUERTA DE SALIDA QUEDA AL NORTE.</p>
<p class="trad">You have entered the barber&#x27;s shop. A mirror rules the left wall of this room. The way out is to the north.</p>
<p>Here you find: a basin (with CANTAR).</p>
<p class="salidas"><a href="#b34">North: The alley</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. The inn</strong></p>
<p><img src="imagenes/loc_b_14.png" alt="The inn"></p>
<p>ESTAS EN LA ENTRADA DE LA POSADA. UN HOMBRE VIGILA UNA PUERTA SITUADA HACIA EL ESTE. UN CARTEL CUELGA DE LA PARED. LA PUERTA DE SALIDA ESTA HACIA EL NORTE.</p>
<p class="trad">You are at the entrance of the inn. A man guards a door to the east. A sign hangs on the wall. The way out is to the north.</p>
<p class="salidas"><a href="#b15">East: Three doors</a> <em>(wearing the basin: PONER BACIA)</em><br><a href="#b28">North: The inn&#x27;s door</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Three doors</strong></p>
<p><img src="imagenes/loc_b_15.png" alt="Three doors"></p>
<p>UNA TENUE LUZ TE DEJA DIVISAR TRES PUERTAS:UNA HACIA EL ESTE OTRA AL SUR Y OTRA AL OESTE.POCA COSA MAS DE INTERES.</p>
<p class="trad">A faint light lets you make out three doors: one to the east, another to the south and another to the west. Little else of interest.</p>
<p class="salidas"><a href="#b14">West: The inn</a><br><a href="#b16">East: Bedroom</a><br><a href="#b17">South: The other bedroom</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. Bedroom</strong></p>
<p><img src="imagenes/loc_b_16.png" alt="Bedroom"></p>
<p>ESTAS EN UN DORMITORIO DE LA POSADA. UNA VENTANA ES LO UNICO QUE ROMPE CON LA REGULARIDAD DE LA PARED. PUEDES IR AL OESTE.</p>
<p class="trad">You are in a bedroom of the inn. A window is the only thing that breaks the evenness of the wall. You can go west.</p>
<p>Here you find: a key (with HACER CAMA).</p>
<p class="salidas"><a href="#b15">West: Three doors</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. The other bedroom</strong></p>
<p><img src="imagenes/loc_b_17.png" alt="The other bedroom"></p>
<p>UNA DE LAS DOS HABITACIONES DE LA POSADA. A TRAVES DE LA VENTANA PUEDES VER EL BONITO PAISAJE. PUEDES IR AL NORTE.</p>
<p class="trad">One of the two rooms of the inn. Through the window you can see the lovely landscape. You can go north.</p>
<p class="salidas"><a href="#b15">North: Three doors</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. Holm oak wood</strong></p>
<p><img src="imagenes/loc_b_21.png" alt="Holm oak wood"></p>
<p>VAS POR UN CAMINO RODEANDO EL BOSQUE DE ENCINAS. ESTE LABERINTICO CAMINO SIGUE HACIA EL ESTE Y AL NORTE.</p>
<p class="trad">You follow a path around the holm oak wood. This maze-like path goes on east and north.</p>
<p>Here you find: two dozen acorns (with GOLPEAR ARBOLES).</p>
<p class="salidas"><a href="#b22">East: Splendid wood</a><br><a href="#b2">North: The cart</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. Splendid wood</strong></p>
<p><img src="imagenes/loc_b_22.png" alt="Splendid wood"></p>
<p>SIGUES EN ESTE ESPLENDIDO BOSQUE CUYOS ARBOLES DEJAN PASAR ALGUN QUE OTRO RAYO DE SOL. PUEDES IR AL SUR ESTE Y OESTE.</p>
<p class="trad">You are still in this splendid forest whose trees let through the odd ray of sun. You can go south, east and west.</p>
<p class="salidas"><a href="#b25">South: The blackberries</a><br><a href="#b23">East: Edge of the hills</a><br><a href="#b21">West: Holm oak wood</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. Edge of the hills</strong></p>
<p><img src="imagenes/loc_b_23.png" alt="Edge of the hills"></p>
<p>LA FRONTERA ENTRE EL BOSQUE Y EL MONTE. TU ELIGES PUEDES IR AL ESTE O AL OESTE.</p>
<p class="trad">The border between the forest and the hills. You choose: you can go east or west.</p>
<p class="salidas"><a href="#b46">East: The hill</a><br><a href="#b22">West: Splendid wood</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. The rosemary</strong></p>
<p><img src="imagenes/loc_b_24.png" alt="The rosemary"></p>
<p>ESTAS SUMERGIDO EN EL BOSQUE. LAS HOJA SECAS QUE HAN CAIDO DE LOS ARBOLES HACEN UNA ALFOMBRA EN EL SUELO. ESTE Y SUR SON TUS SALIDAS.</p>
<p class="trad">You are deep in the forest. The dry leaves fallen from the trees make a carpet on the ground. East and south are your ways out.</p>
<p>Here you find: some rosemary (with COGER ROMERO).</p>
<p class="salidas"><a href="#b25">East: The blackberries</a><br><a href="#b26">South: View of the village</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. The blackberries</strong></p>
<p><img src="imagenes/loc_b_25.png" alt="The blackberries"></p>
<p>ESTE CAMINO EN PLENO BOSQUE DE LA MANCHA SE DIVIDE EN TRES. UNO VA AL SUR. OTRO AL NORTE Y EL ULTIMO AL OESTE.</p>
<p class="trad">This path in the heart of the forest of La Mancha splits in three. One goes south, another north and the last one west.</p>
<p>Here you find: a few blackberries (with COGER MORAS).</p>
<p class="salidas"><a href="#b24">West: The rosemary</a><br><a href="#b27">South: Forest and more forest</a><br><a href="#b22">North: Splendid wood</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. View of the village</strong></p>
<p><img src="imagenes/loc_b_26.png" alt="View of the village"></p>
<p>DESDE ESTA ZONA DEL BOSQUE PUEDES DIVISAR NO MUY LEJOS EN DIRECCION OESTE UN PUEBLECILLO. EL BOSQUE PROSIGUE HACIA EL NORTE Y ESTE.</p>
<p class="trad">From this part of the forest you can make out, not far to the west, a little village. The forest continues north and east.</p>
<p class="salidas"><a href="#b24">North: The rosemary</a><br><a href="#b27">East: Forest and more forest</a><br><a href="#b31">West: Gloomy street</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. Forest and more forest</strong></p>
<p><img src="imagenes/loc_b_27.png" alt="Forest and more forest"></p>
<p>BOSQUE Y MAS BOSQUE. TODOS LOS CAMINOS LLEVAN AL BOSQUE. PUEDES ELEGIR ENTRE ESTE OESTE Y NORTE.</p>
<p class="trad">Forest and more forest. All roads lead to the forest. You can choose between east, west and north.</p>
<p class="salidas"><a href="#b25">North: The blackberries</a><br><a href="#b28">East: The inn&#x27;s door</a><br><a href="#b26">West: View of the village</a></p>
</div>
<div class="sitio" id="b28"><p><strong>28. The inn&#x27;s door</strong></p>
<p><img src="imagenes/loc_b_28.png" alt="The inn&#x27;s door"></p>
<p>SIGUES UN CAMINILLO POR EL BOSQUE. UNA PUERTA DE UNA POSADA SE HALLA HACIA EL SUR. TAMBIEN PUEDES IR AL ESTE Y OESTE.</p>
<p class="trad">You follow a little path through the forest. The door of an inn is to the south. You can also go east and west.</p>
<p class="salidas"><a href="#b29">East: The orange tree</a><br><a href="#b27">West: Forest and more forest</a><br><a href="#b14">South: The inn</a></p>
</div>
<div class="sitio" id="b29"><p><strong>29. The orange tree</strong></p>
<p><img src="imagenes/loc_b_29.png" alt="The orange tree"></p>
<p>UN NARANJO EN LA MANCHA!TAN RARO COMO UN MANZANO! ESTO PARECE IMPOSIBLE PERO ES CIERTO. UN CAMINO VA DE NORTE A OESTE.</p>
<p class="trad">An orange tree in La Mancha! As odd as an apple tree! It seems impossible but it is true. A path runs from north to west.</p>
<p class="salidas"><a href="#b60">Up: Up the orange tree</a><br><a href="#b47">North: Foot of the hills</a><br><a href="#b28">West: The inn&#x27;s door</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Gloomy street</strong></p>
<p><img src="imagenes/loc_b_31.png" alt="Gloomy street"></p>
<p>SOMBRIA Y TENEBROSA ESTA CALLE DE ALMAGRO. UNA CALLE VA DE ESTE A SUR.</p>
<p class="trad">Dark and gloomy is this street of Almagro. A street runs from east to south.</p>
<p class="salidas"><a href="#b26">East: View of the village</a><br><a href="#b33">South: The main square</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. Almagro</strong></p>
<p><img src="imagenes/loc_b_32.png" alt="Almagro"></p>
<p>AL NORTE PUEDES VER EN LA LEJANIA UN MOLINO. MIENTRAS DESDE ESTA HERMOSA CALLE DE ALMAGRO PUEDES IR AL ESTE.</p>
<p class="trad">To the north you can see a windmill in the distance. Meanwhile, from this beautiful street of Almagro you can go east.</p>
<p class="salidas"><a href="#b5">North: Cart track</a><br><a href="#b33">East: The main square</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. The main square</strong></p>
<p><img src="imagenes/loc_b_33.png" alt="The main square"></p>
<p>ESTAS EN LA PLAZA MAYOR. TRES SON LAS CALLES QUE NACEN EN ESTA PLAZA: UNA AL NORTE OTRA AL SUR Y UNA TERCERA AL OESTE.</p>
<p class="trad">You are in the main square. Three streets start from this square: one north, another south and a third west.</p>
<p class="salidas"><a href="#b32">West: Almagro</a><br><a href="#b34">South: The alley</a><br><a href="#b31">North: Gloomy street</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. The alley</strong></p>
<p><img src="imagenes/loc_b_34.png" alt="The alley"></p>
<p>ESTE CALLEJON SE ACABA AQUI. ESTO NO TIENE SALIDA AUNQUE QUIZAS ESA PUERTA HACIA EL SUR O ESA HACIA EL OESTE TE ABRAN NUEVOS MUNDOS. YO IRIA AL SUR.</p>
<p class="trad">This alley ends here. There is no way out, although perhaps that door to the south, or that one to the west, may open new worlds to you. I would go south.</p>
<p class="salidas"><a href="#b12">West: The house</a> <em>(with the house open: ABRIR PUERTA carrying the key)</em><br><a href="#b33">North: The main square</a><br><a href="#b13">South: The barber&#x27;s</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. The cave</strong></p>
<p><img src="imagenes/loc_b_41.png" alt="The cave"></p>
<p>ESTAS EN EL INTERIOR DE UNA OSCURA CUEVA. EL SUELO ESTA FORMADO POR UNA TIERRA REMOVIDA. LA SALIDA DE LA CUEVA ESTA HACIA EL ESTE.</p>
<p class="trad">You are inside a dark cave. The floor is made of loose earth. The way out of the cave is to the east.</p>
<p>Here you find: a transparent bottle (with DEJAR VINO), an empty bottle (with DEJAR ACEITE), a cauldron (with CAVAR).</p>
<p class="salidas"><a href="#b42">East: The lion</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. The lion</strong></p>
<p><img src="imagenes/loc_b_42.png" alt="The lion"></p>
<p>HAS LLEGADO AL FINAL DEL CAMINO. PUEDES VER LA ENTRADA DE UNA CUEVA EN EL OESTE. UN LEON VIGILA ESTOS PARAJES. TAMBIEN PUEDES IR AL SUR.</p>
<p class="trad">You have reached the end of the path. You can see the entrance of a cave to the west. A lion guards these parts. You can also go south.</p>
<p class="salidas"><a href="#b41">West: The cave</a> <em>(with the lion tamed: CANTAR (sing); otherwise it kills you)</em><br><a href="#b44">South: The stones</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. The summit</strong></p>
<p><img src="imagenes/loc_b_43.png" alt="The summit"></p>
<p>HAS LLEGADO A LA CIMA DEL MONTE. DESDE AQUI PUEDES VER UNA BELLISIMA VISTA DE LA MANCHA PUEDES IR AL SUR.</p>
<p class="trad">You have reached the top of the hill. From here there is a most beautiful view of La Mancha. You can go south.</p>
<p>Here you find: a nail.</p>
<p class="salidas"><a href="#b45">South: The path</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. The stones</strong></p>
<p><img src="imagenes/loc_b_44.png" alt="The stones"></p>
<p>MIENTRA CAMINAS POR ESTE CAMINO QUE VA DE ESTE A NORTE LAS PIEDRAS VAN RODANDO HACIA ABAJO. YO NO MIRARIA ABAJO.</p>
<p class="trad">As you walk along this path, which runs from east to north, the stones go rolling down. I would not look down.</p>
<p class="salidas"><a href="#b42">North: The lion</a><br><a href="#b45">East: The path</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. The path</strong></p>
<p><img src="imagenes/loc_b_45.png" alt="The path"></p>
<p>UN ESTRECHISIMO SENDERO SE DIVIDE EN TRES CAMINOS A CUAL PEOR. UNO VA AL ESTE OTRO AL NORTE Y UN TERCERO AL SUR.</p>
<p class="trad">A very narrow path splits into three, each worse than the last. One goes east, another north and a third south.</p>
<p class="salidas"><a href="#b43">North: The summit</a><br><a href="#b46">South: The hill</a><br><a href="#b44">West: The stones</a></p>
</div>
<div class="sitio" id="b46"><p><strong>46. The hill</strong></p>
<p><img src="imagenes/loc_b_46.png" alt="The hill"></p>
<p>DESDE ESTE PUNTO DE LA COLINA PUEDES IR HACIA EL BOSQUE AL OESTE O SEGUIR EN EL MONTE AL NORTE O AL SUR.</p>
<p class="trad">From this point of the hill you can go west to the forest, or stay on the hill to the north or south.</p>
<p class="salidas"><a href="#b45">North: The path</a><br><a href="#b47">South: Foot of the hills</a><br><a href="#b23">West: Edge of the hills</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. Foot of the hills</strong></p>
<p><img src="imagenes/loc_b_47.png" alt="Foot of the hills"></p>
<p>ESTAS AL PIE DE LAS COLINAS. UN EMPINADISIMO SENDERO VA HACIA EL NORTE. SI TIENES VERTIGO MAS VALE QUE VAYAS AL SUR.</p>
<p class="trad">You are at the foot of the hills. A very steep path goes north. If you suffer from vertigo, you had better go south.</p>
<p class="salidas"><a href="#b46">North: The hill</a><br><a href="#b29">South: The orange tree</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. Up the orange tree</strong></p>
<p><img src="imagenes/loc_b_60.png" alt="Up the orange tree"></p>
<p>ESTAS EN LA COPA DE UN NARANJO. ESTE ARBOL NO TIENE FRUTOS. ANTES DE QUE TE PUEDAS CAER BAJA.</p>
<p class="trad">You are at the top of an orange tree. This tree has no fruit. Climb down before you fall.</p>
<p>Here you find: a twig.</p>
<p class="salidas"><a href="#b29">Down: The orange tree</a></p>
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

## Scenes

![the monks' cart](imagenes/dibuja_carro.gif)

![the windmills](imagenes/dibuja_molinos.gif)

![fighting them](imagenes/muerte_molino.gif)

![the barber](imagenes/partida_barbero.gif)

![the cave](imagenes/dibuja_cueva.gif)

![the balm](imagenes/partida_balsamo.gif)

*Taking the windmills for giants ends as it does in the book. Singing brings the barber, who forgets his basin. In the cave the balm of Fierabras is mixed. These scenes are reached by writing the place and what is carried into memory.*

The whole map in one picture:

[![the map of part two](imagenes/mapa_parte2_en_peq.png)](imagenes/mapa_parte2_en.png)
