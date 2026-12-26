# Part one: the map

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
<div class="mapa" id="mapa-a"><div class="plano" style="width:1672px;height:1524px">
<svg width="1672" height="1524"><line x1="78" y1="670" x2="78" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="822" x2="414" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="518" x2="414" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="670" x2="414" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="822" x2="582" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="822" x2="414" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="822" x2="750" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="1126" x2="246" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="1278" x2="246" y2="1430" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="1278" x2="414" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1278" x2="414" y2="1430" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1278" x2="582" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="62" x2="1422" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="62" x2="1254" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="62" x2="1590" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="214" x2="1254" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="366" x2="1086" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="918" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="366" x2="1086" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="366" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="1278" x2="582" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1278" x2="750" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1278" x2="582" y2="1430" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="1086" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="750" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="822" x2="750" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="974" x2="750" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1126" x2="582" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="366" x2="1086" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="518" x2="1086" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="518" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="1086" y1="670" x2="1086" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1126" x2="414" y2="1126" stroke="#b8862f" stroke-width="3"/></svg>
<a href="#a1" style="left:14px;top:622px"><img src="imagenes/loc_a_01.png" alt="The library">1. The library</a>
<a href="#a2" style="left:14px;top:774px"><img src="imagenes/loc_a_02.png" alt="Your room">2. Your room</a>
<a href="#a3" style="left:350px;top:470px"><img src="imagenes/loc_a_03.png" alt="The trunk">3. The trunk</a>
<a href="#a4" style="left:350px;top:622px"><img src="imagenes/loc_a_04.png" alt="The kitchen">4. The kitchen</a>
<a href="#a5" style="left:350px;top:774px"><img src="imagenes/loc_a_05.png" alt="The hallway">5. The hallway</a>
<a href="#a6" style="left:518px;top:774px"><img src="imagenes/loc_a_06.png" alt="The front door">6. The front door</a>
<a href="#a7" style="left:350px;top:926px"><img src="imagenes/loc_a_07.png" alt="The dining room">7. The dining room</a>
<a href="#a8" style="left:182px;top:1078px"><img src="imagenes/loc_a_08.png" alt="Inn bedroom">8. Inn bedroom</a>
<a href="#a9" style="left:182px;top:1230px"><img src="imagenes/loc_a_09.png" alt="Torch passage">9. Torch passage</a>
<a href="#a10" style="left:182px;top:1382px"><img src="imagenes/loc_a_10.png" alt="The courtyard">10. The courtyard</a>
<a href="#a12" style="left:350px;top:1230px"><img src="imagenes/loc_a_12.png" alt="Inn hall">12. Inn hall</a>
<a href="#a13" style="left:350px;top:1382px"><img src="imagenes/loc_a_13.png" alt="Inn dining room">13. Inn dining room</a>
<a href="#a14" style="left:1190px;top:14px"><img src="imagenes/loc_a_14.png" alt="Lodging bedroom">14. Lodging bedroom</a>
<a href="#a15" style="left:1358px;top:14px"><img src="imagenes/loc_a_15.png" alt="The landing">15. The landing</a>
<a href="#a16" style="left:1526px;top:14px"><img src="imagenes/loc_a_16.png" alt="The cellar">16. The cellar</a>
<a href="#a17" style="left:1190px;top:166px"><img src="imagenes/loc_a_17.png" alt="The stairs">17. The stairs</a>
<a href="#a18" style="left:1190px;top:318px"><img src="imagenes/loc_a_18.png" alt="Lodging hall">18. Lodging hall</a>
<a href="#a21" style="left:686px;top:318px"><img src="imagenes/loc_a_21.png" alt="Behind the wall">21. Behind the wall</a>
<a href="#a22" style="left:854px;top:318px"><img src="imagenes/loc_a_22.png" alt="The wall">22. The wall</a>
<a href="#a25" style="left:686px;top:1230px"><img src="imagenes/loc_a_25.png" alt="La Mancha">25. La Mancha</a>
<a href="#a26" style="left:518px;top:1230px"><img src="imagenes/loc_a_26.png" alt="The inn">26. The inn</a>
<a href="#a27" style="left:518px;top:1382px"><img src="imagenes/loc_a_27.png" alt="The sheep">27. The sheep</a>
<a href="#a31" style="left:854px;top:774px"><img src="imagenes/loc_a_31.png" alt="The arch">31. The arch</a>
<a href="#a32" style="left:686px;top:774px"><img src="imagenes/loc_a_32.png" alt="Argamasilla: the notice">32. Argamasilla: the notice</a>
<a href="#a33" style="left:686px;top:926px"><img src="imagenes/loc_a_33.png" alt="Streets">33. Streets</a>
<a href="#a34" style="left:686px;top:1078px"><img src="imagenes/loc_a_34.png" alt="End of the village">34. End of the village</a>
<a href="#a41" style="left:1022px;top:318px"><img src="imagenes/loc_a_41.png" alt="The lodging">41. The lodging</a>
<a href="#a42" style="left:1022px;top:470px"><img src="imagenes/loc_a_42.png" alt="The pine wood">42. The pine wood</a>
<a href="#a43" style="left:1022px;top:622px"><img src="imagenes/loc_a_43.png" alt="The apple tree">43. The apple tree</a>
<a href="#a44" style="left:1022px;top:774px"><img src="imagenes/loc_a_44.png" alt="The forest">44. The forest</a>
<a href="#a45" style="left:518px;top:1078px"><img src="imagenes/loc_a_45.png" alt="The cliff">45. The cliff</a>
<a href="#a46" style="left:350px;top:1078px"><img src="imagenes/loc_a_46.png" alt="The far side">46. The far side</a>
<a href="#a80" style="left:854px;top:470px"><img src="imagenes/loc_a_80.png" alt="The Ruidera lagoon">80. The Ruidera lagoon</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a1"><p><strong>1. The library</strong></p>
<p><img src="imagenes/loc_a_01.png" alt="The library"></p>
<p>Los libros polvorientos destacan en una estanteria situada hacia la izquierda. Una puerta abre el camino hacia el sur.</p>
<p class="trad">The dusty books stand out on a bookcase to the left. A door opens the way south.</p>
<p>Here you find: a book, a shirt (you are wearing it).</p>
<p class="salidas"><a href="#a2">South: Your room</a> <em>(after LEER LIBROS (read the books))</em></p>
</div>
<div class="sitio" id="a2"><p><strong>2. Your room</strong></p>
<p><img src="imagenes/loc_a_02.png" alt="Your room"></p>
<p>Tu habitacion es austera como corresponde a un hidalgo manchego del siglo XVI. Una escalera conecta tu habitacion con el piso inferior. Tambien puedes ir al norte.</p>
<p class="trad">Your room is austere, as befits a hidalgo of La Mancha in the 16th century. A staircase joins your room to the floor below. You can also go north.</p>
<p class="salidas"><a href="#a1">North: The library</a><br><a href="#a5">Down: The hallway</a></p>
</div>
<div class="sitio" id="a3"><p><strong>3. The trunk</strong></p>
<p><img src="imagenes/loc_a_03.png" alt="The trunk"></p>
<p>La tenue luz que penetra por la puerta permite vislumbrar un baul cuya superficie cubierta por el polvo de los siglos encubre recuerdos de tus antepasados. Puedes ir al sur.</p>
<p class="trad">The faint light coming through the door lets you make out a trunk whose surface, covered by the dust of centuries, hides memories of your ancestors. You can go south.</p>
<p>Here you find: a suit of armour (with EXAMINAR BAUL).</p>
<p class="salidas"><a href="#a4">South: The kitchen</a></p>
</div>
<div class="sitio" id="a4"><p><strong>4. The kitchen</strong></p>
<p><img src="imagenes/loc_a_04.png" alt="The kitchen"></p>
<p>En la antigua y acogedora cocina desnuda de todo lo que pueda recordar olorosas comidas queda una triste alacena. Hay una puerta hacia el sur y otra hacia el norte.</p>
<p class="trad">In the old and cosy kitchen, stripped of anything that might recall fragrant meals, a sad larder remains. There is a door to the south and another to the north.</p>
<p>Here you find: a key (with EXAMINAR ALACENA).</p>
<p class="salidas"><a href="#a3">North: The trunk</a><br><a href="#a5">South: The hallway</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. The hallway</strong></p>
<p><img src="imagenes/loc_a_05.png" alt="The hallway"></p>
<p>Estas en el zaguan una amplia escalera te facilita el acceso al piso superior. Puedes subir ir al norte sur y este.</p>
<p class="trad">You are in the hallway. A wide staircase gives easy access to the upper floor. You can go up, north, south and east.</p>
<p>Here you find: a plank (with EXAMINAR ESCALONES).</p>
<p class="salidas"><a href="#a4">North: The kitchen</a><br><a href="#a6">East: The front door</a><br><a href="#a2">Up: Your room</a><br><a href="#a7">South: The dining room</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. The front door</strong></p>
<p><img src="imagenes/loc_a_06.png" alt="The front door"></p>
<p>El portalon de tu casa iluminado por la luz de un candelabro te abrira las puertas de tu nueva vida. El portalon esta hacia el este pero hay otro al oeste.</p>
<p class="trad">The great door of your house, lit by a candlestick, will open the gates of your new life for you. The great door is to the east, but there is another to the west.</p>
<p class="salidas"><a href="#a32">East: Argamasilla: the notice</a> <em>(with the front door open: ABRIR PUERTA carrying the key)</em><br><a href="#a5">West: The hallway</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. The dining room</strong></p>
<p><img src="imagenes/loc_a_07.png" alt="The dining room"></p>
<p>Te encuentras en el comedor de tu casa. Rustico y sencillo gobernado por una mesa de madera. Algo cuelga de la pared. Una puerta conduce hacia el norte.</p>
<p class="trad">You are in the dining room of your house. Rustic and simple, ruled by a wooden table. Something hangs on the wall. A door leads north.</p>
<p>Here you find: a crust of bread, a sword (with EXAMINAR PARED).</p>
<p class="salidas"><a href="#a5">North: The hallway</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. Inn bedroom</strong></p>
<p><img src="imagenes/loc_a_08.png" alt="Inn bedroom"></p>
<p>Un dormitorio de la venta. Como es logico en este tipo de habitaciones puedes ver una cama. Para volver ves al sur.</p>
<p class="trad">A bedroom of the inn. As you would expect in this kind of room, you can see a bed. To go back, go south.</p>
<p class="salidas"><a href="#a9">South: Torch passage</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. Torch passage</strong></p>
<p><img src="imagenes/loc_a_09.png" alt="Torch passage"></p>
<p>La luz de la antorcha te permite divisar dos puertas una al norte y otra al sur.</p>
<p class="trad">The light of the torch lets you make out two doors, one to the north and another to the south.</p>
<p class="salidas"><a href="#a10">South: The courtyard</a> <em>(with the lock mended: ARREGLAR CERRADURA carrying the hammer)</em><br><a href="#a8">North: Inn bedroom</a><br><a href="#a12">East: Inn hall</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. The courtyard</strong></p>
<p><img src="imagenes/loc_a_10.png" alt="The courtyard"></p>
<p>Has salido al patio. Desde aqui ademas de la Luna no puedes ver mucha cosa mas. Hay una puerta hacia el norte.</p>
<p class="trad">You have come out into the courtyard. From here, apart from the Moon, you cannot see much else. There is a door to the north.</p>
<p>Here you find: a hen.</p>
<p class="salidas"><a href="#a9">North: Torch passage</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. Inn hall</strong></p>
<p><img src="imagenes/loc_a_12.png" alt="Inn hall"></p>
<p>Un acogedor recibidor iluminado por un candelabro te conducira a las distintas estancias de la venta. El este oeste y sur son salidas posibles.</p>
<p class="trad">A cosy hall lit by a candlestick will lead you to the different rooms of the inn. East, west and south are possible ways out.</p>
<p class="salidas"><a href="#a13">South: Inn dining room</a><br><a href="#a26">East: The inn</a><br><a href="#a9">West: Torch passage</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Inn dining room</strong></p>
<p><img src="imagenes/loc_a_13.png" alt="Inn dining room"></p>
<p>Un comedor bastante solitario se encuentra ante ti. Ves tambien una mesa vacia. Puedes ir al norte.</p>
<p class="trad">A rather lonely dining room lies before you. You also see an empty table. You can go north.</p>
<p class="salidas"><a href="#a12">North: Inn hall</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Lodging bedroom</strong></p>
<p><img src="imagenes/loc_a_14.png" alt="Lodging bedroom"></p>
<p>Bonito dormitorio este. Una cama domina la habitacion. Puedes volver al este.</p>
<p class="trad">Nice bedroom, this one. A bed dominates the room. You can go back east.</p>
<p>Here you find: a hammer.</p>
<p class="salidas"><a href="#a15">East: The landing</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. The landing</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="The landing"></p>
<p>Estas en el primer rellano. Dos puertas visibles gracias a la luz de la antorcha te abren el paso hacia el este y el oeste.</p>
<p class="trad">You are on the first landing. Two doors, visible thanks to the light of the torch, open the way east and west.</p>
<p class="salidas"><a href="#a17">Down: The stairs</a><br><a href="#a16">East: The cellar</a><br><a href="#a14">West: Lodging bedroom</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. The cellar</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="The cellar"></p>
<p>Estas en la bodega de la posada. En un rincon puedes ver unas gigantescas odres. La salida esta al oeste.</p>
<p class="trad">You are in the lodging&#x27;s cellar. In a corner you can see some gigantic wineskins. The way out is west.</p>
<p class="salidas"><a href="#a15">West: The landing</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. The stairs</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="The stairs"></p>
<p>Una escalera gobierna la habitacion y un candelabro en la pared la ilumina. Puedes ir al sur.</p>
<p class="trad">A staircase rules the room and a candlestick on the wall lights it. You can go south.</p>
<p>Here you find: a candle (with COGER VELA).</p>
<p class="salidas"><a href="#a18">South: Lodging hall</a><br><a href="#a15">Up: The landing</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Lodging hall</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="Lodging hall"></p>
<p>Estas en el recibidor de la posada. Cuanta gente habra pasado aqui la noche?. La puerta principal esta hacia el oeste. Otra salida es el norte.</p>
<p class="trad">You are in the lodging&#x27;s hall. How many people must have spent the night here? The main door is to the west. Another way out is north.</p>
<p class="salidas"><a href="#a41">West: The lodging</a><br><a href="#a17">North: The stairs</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. Behind the wall</strong></p>
<p><img src="imagenes/loc_a_21.png" alt="Behind the wall"></p>
<p>Has pasado al otro lado del muro. El camino se acaba hacia el sur. Si quieres volver tendras que ir al este.</p>
<p class="trad">You have got to the other side of the wall. The path ends to the south. If you want to go back you will have to go east.</p>
<p>Here you find: a bottle.</p>
<p class="salidas"><a href="#a22">East: The wall</a><br><a href="#a80">South: The Ruidera lagoon</a> <em>(you drown in the lagoon: the game ends)</em></p>
</div>
<div class="sitio" id="a22"><p><strong>22. The wall</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="The wall"></p>
<p>Estas en un camino bloqueado por un enorme muro de piedra. Puedes ir al este y al sur.</p>
<p class="trad">You are on a path blocked by a huge stone wall. You can go east and south.</p>
<p class="salidas"><a href="#a21">Climb the wall: Behind the wall</a> <em>(standing on the boulder: DEJAR PEDRUSCO, then SUBIR PEDRUSCO)</em><br><a href="#a41">East: The lodging</a><br><a href="#a80">South: The Ruidera lagoon</a> <em>(you drown in the lagoon: the game ends)</em></p>
</div>
<div class="sitio" id="a25"><p><strong>25. La Mancha</strong></p>
<p><img src="imagenes/loc_a_25.png" alt="La Mancha"></p>
<p>Has penetrado en la Mancha. Esta zona esta vacia de todo tipo de vegetacion. Para entrar en el pueblo ves al norte otra salida es hacia el oeste.</p>
<p class="trad">You have entered La Mancha. This area is empty of any kind of vegetation. To enter the village go north; another way out is west.</p>
<p class="salidas"><a href="#a26">West: The inn</a><br><a href="#a34">North: End of the village</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. The inn</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="The inn"></p>
<p>Sigues en la Mancha. La puerta de una venta se encentra hacia el oeste. Hay un camino que va de este a sur.</p>
<p class="trad">You are still in La Mancha. The door of an inn is to the west. There is a path from east to south.</p>
<p class="salidas"><a href="#a12">West: Inn hall</a><br><a href="#a25">East: La Mancha</a><br><a href="#a27">South: The sheep</a></p>
</div>
<div class="sitio" id="a27"><p><strong>27. The sheep</strong></p>
<p><img src="imagenes/loc_a_27.png" alt="The sheep"></p>
<p>Sigues en la Mancha. Unas ovejas estan situadas hacia el este. Si quieres volver por donde has venido ves al norte.</p>
<p class="trad">You are still in La Mancha. Some sheep are to the east. If you want to go back the way you came, go north.</p>
<p class="salidas"><a href="#a26">North: The inn</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. The arch</strong></p>
<p><img src="imagenes/loc_a_31.png" alt="The arch"></p>
<p>Ya llegas al arco; el bosque esta ahi hacia el este esperandote siempre con su sombra acogedora y secreta. Puedes ir al oeste.</p>
<p class="trad">You reach the arch; the forest is there, to the east, always waiting for you with its cosy and secret shade. You can go west.</p>
<p class="salidas"><a href="#a44">East: The forest</a><br><a href="#a32">West: Argamasilla: the notice</a></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Argamasilla: the notice</strong></p>
<p><img src="imagenes/loc_a_32.png" alt="Argamasilla: the notice"></p>
<p>Argamansilla del Alba tu pueblo. Sus solitarias calles y piedras estan mudas ante ti. Que dira ese bando que hay en el muro? Hay una calle hacia el este y otra hacia el sur.</p>
<p class="trad">Argamasilla de Alba, your village. Its lonely streets and stones are silent before you. What can that notice on the wall say? There is a street to the east and another to the south.</p>
<p class="salidas"><a href="#a6">West: The front door</a><br><a href="#a33">South: Streets</a><br><a href="#a31">East: The arch</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Streets</strong></p>
<p><img src="imagenes/loc_a_33.png" alt="Streets"></p>
<p>Otra calle; calles y mas calles. Hacia donde te dirigiras talvez al norte o al sur?</p>
<p class="trad">Another street; streets and more streets. Where will you head, perhaps north or south?</p>
<p>Here you find: a rake.</p>
<p class="salidas"><a href="#a32">North: Argamasilla: the notice</a><br><a href="#a34">South: End of the village</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. End of the village</strong></p>
<p><img src="imagenes/loc_a_34.png" alt="End of the village"></p>
<p>En la lejania hacia el sur se ven los campos de la Mancha. Sera esta la ultima calle del pueblo?</p>
<p class="trad">In the distance, to the south, you can see the fields of La Mancha. Could this be the last street in the village?</p>
<p class="salidas"><a href="#a33">North: Streets</a><br><a href="#a25">South: La Mancha</a><br><a href="#a45">West: The cliff</a></p>
</div>
<div class="sitio" id="a41"><p><strong>41. The lodging</strong></p>
<p><img src="imagenes/loc_a_41.png" alt="The lodging"></p>
<p>Estas en un frondoso bosque. Una puerta lleva al este. Para penetrar en el bosque ves al sur. Tambien puedes ir al oeste.</p>
<p class="trad">You are in a leafy forest. A door leads east. To go into the forest, go south. You can also go west.</p>
<p class="salidas"><a href="#a18">Knock at the door: Lodging hall</a><br><a href="#a22">West: The wall</a><br><a href="#a42">South: The pine wood</a></p>
</div>
<div class="sitio" id="a42"><p><strong>42. The pine wood</strong></p>
<p><img src="imagenes/loc_a_42.png" alt="The pine wood"></p>
<p>Continuas caminando por el bosque. En este caso un pinar. El suelo esta lleno de florecitas. Puedes ir al norte sur y oeste.</p>
<p class="trad">You keep walking through the forest. In this case, a pine wood. The ground is full of little flowers. You can go north, south and west.</p>
<p>Here you find: a death cap mushroom (with CORTAR AMANITA).</p>
<p class="salidas"><a href="#a41">North: The lodging</a><br><a href="#a43">South: The apple tree</a><br><a href="#a80">West: The Ruidera lagoon</a> <em>(you drown in the lagoon: the game ends)</em></p>
</div>
<div class="sitio" id="a43"><p><strong>43. The apple tree</strong></p>
<p><img src="imagenes/loc_a_43.png" alt="The apple tree"></p>
<p>Algo insolito en estos parajes: !un manzano! Que clase de bosque es este en el que salen a nuestro encuentro frutos tan sabrosos? El camino sigue de norte a sur.</p>
<p class="trad">Something unusual around here: an apple tree! What kind of forest is this, where such tasty fruit comes out to meet us? The path runs north and south.</p>
<p>Here you find: an apple (with GOLPEAR ARBOL).</p>
<p class="salidas"><a href="#a42">North: The pine wood</a><br><a href="#a44">South: The forest</a></p>
</div>
<div class="sitio" id="a44"><p><strong>44. The forest</strong></p>
<p><img src="imagenes/loc_a_44.png" alt="The forest"></p>
<p>Bosque? selva? las mayores sorpresas pueden esperarte en estos lugares. Un camino te lleva al norte y otro al oeste.</p>
<p class="trad">Forest? Jungle? The greatest surprises may await you in these places. One path takes you north and another west.</p>
<p>Here you find: a saffron milk cap (with CORTAR NISCALO).</p>
<p class="salidas"><a href="#a43">North: The apple tree</a><br><a href="#a31">West: The arch</a></p>
</div>
<div class="sitio" id="a45"><p><strong>45. The cliff</strong></p>
<p><img src="imagenes/loc_a_45.png" alt="The cliff"></p>
<p>Un diminuto acantilado se encuentra ante ti. Creo que lo mejor es ir al este. El acantilado hacia el oeste.</p>
<p class="trad">A tiny cliff lies before you. I think the best thing is to go east. The cliff is to the west.</p>
<p class="salidas"><a href="#a46">West: The far side</a> <em>(with the plank in place (DEJAR TABLON); without it, you die)</em><br><a href="#a34">East: End of the village</a></p>
</div>
<div class="sitio" id="a46"><p><strong>46. The far side</strong></p>
<p><img src="imagenes/loc_a_46.png" alt="The far side"></p>
<p>Genial has pasado el acantilado. Este lugar no tiene muy buena pinta. Lo mejor que puedes hacer es ir al este.</p>
<p class="trad">Great, you have got past the cliff. This place does not look very good. The best you can do is go east.</p>
<p>Here you find: a boulder.</p>
<p class="salidas"><a href="#a45">East: The cliff</a></p>
</div>
<div class="sitio" id="a80"><p><strong>80. The Ruidera lagoon</strong></p>
<p><img src="imagenes/loc_a_80.png" alt="The Ruidera lagoon"></p>
<p>Has caido en la laguna de Ruidera y como no sabes nadar te ahogas.</p>
<p class="trad">You have fallen into the Ruidera lagoon and, as you cannot swim, you drown.</p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a1',false);
})();
</script>

## Scenes

![the kitchen, being drawn](imagenes/dibuja_cocina.gif)

![the cupboard, with armour](imagenes/partida_alacena.gif)

![the cupboard, without it](imagenes/muerte_alacena.gif)

![becoming a knight](imagenes/partida_velar_armas.gif)

*A rat jumps out of the cupboard: with armour it breaks its teeth, without it you die. And keeping vigil over your arms makes you a knight. These scenes are reached by writing the place and what is carried into memory.*

The whole map in one picture:

[![the map of part one](imagenes/mapa_parte1_en_peq.png)](imagenes/mapa_parte1_en.png)
