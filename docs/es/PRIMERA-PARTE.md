# Primera parte: el mapa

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
<div class="mapa" id="mapa-a"><div class="plano" style="width:1672px;height:1524px">
<svg width="1672" height="1524"><line x1="78" y1="670" x2="78" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="822" x2="414" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="518" x2="414" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="670" x2="414" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="822" x2="582" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="822" x2="414" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="822" x2="750" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="1126" x2="246" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="1278" x2="246" y2="1430" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="1278" x2="414" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1278" x2="414" y2="1430" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1278" x2="582" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="62" x2="1422" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="62" x2="1254" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="62" x2="1590" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="214" x2="1254" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="366" x2="1086" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="918" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="366" x2="1086" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="366" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="1278" x2="582" y2="1278" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1278" x2="750" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1278" x2="582" y2="1430" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="1086" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="822" x2="750" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="822" x2="750" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="974" x2="750" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1126" x2="582" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="366" x2="1086" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="518" x2="1086" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="518" x2="918" y2="518" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="1086" y1="670" x2="1086" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1126" x2="414" y2="1126" stroke="#b8862f" stroke-width="3"/></svg>
<a href="#a1" style="left:14px;top:622px"><img src="../imagenes/loc_a_01.png" alt="La biblioteca">1. La biblioteca</a>
<a href="#a2" style="left:14px;top:774px"><img src="../imagenes/loc_a_02.png" alt="Tu habitación">2. Tu habitación</a>
<a href="#a3" style="left:350px;top:470px"><img src="../imagenes/loc_a_03.png" alt="El baúl">3. El baúl</a>
<a href="#a4" style="left:350px;top:622px"><img src="../imagenes/loc_a_04.png" alt="La cocina">4. La cocina</a>
<a href="#a5" style="left:350px;top:774px"><img src="../imagenes/loc_a_05.png" alt="El zaguán">5. El zaguán</a>
<a href="#a6" style="left:518px;top:774px"><img src="../imagenes/loc_a_06.png" alt="El portalón">6. El portalón</a>
<a href="#a7" style="left:350px;top:926px"><img src="../imagenes/loc_a_07.png" alt="El comedor">7. El comedor</a>
<a href="#a8" style="left:182px;top:1078px"><img src="../imagenes/loc_a_08.png" alt="Dormitorio de la venta">8. Dormitorio de la venta</a>
<a href="#a9" style="left:182px;top:1230px"><img src="../imagenes/loc_a_09.png" alt="Pasillo de la antorcha">9. Pasillo de la antorcha</a>
<a href="#a10" style="left:182px;top:1382px"><img src="../imagenes/loc_a_10.png" alt="El patio">10. El patio</a>
<a href="#a12" style="left:350px;top:1230px"><img src="../imagenes/loc_a_12.png" alt="Recibidor de la venta">12. Recibidor de la venta</a>
<a href="#a13" style="left:350px;top:1382px"><img src="../imagenes/loc_a_13.png" alt="Comedor de la venta">13. Comedor de la venta</a>
<a href="#a14" style="left:1190px;top:14px"><img src="../imagenes/loc_a_14.png" alt="Dormitorio de la posada">14. Dormitorio de la posada</a>
<a href="#a15" style="left:1358px;top:14px"><img src="../imagenes/loc_a_15.png" alt="El rellano">15. El rellano</a>
<a href="#a16" style="left:1526px;top:14px"><img src="../imagenes/loc_a_16.png" alt="La bodega">16. La bodega</a>
<a href="#a17" style="left:1190px;top:166px"><img src="../imagenes/loc_a_17.png" alt="La escalera">17. La escalera</a>
<a href="#a18" style="left:1190px;top:318px"><img src="../imagenes/loc_a_18.png" alt="Recibidor de la posada">18. Recibidor de la posada</a>
<a href="#a21" style="left:686px;top:318px"><img src="../imagenes/loc_a_21.png" alt="Detrás del muro">21. Detrás del muro</a>
<a href="#a22" style="left:854px;top:318px"><img src="../imagenes/loc_a_22.png" alt="El muro">22. El muro</a>
<a href="#a25" style="left:686px;top:1230px"><img src="../imagenes/loc_a_25.png" alt="La Mancha">25. La Mancha</a>
<a href="#a26" style="left:518px;top:1230px"><img src="../imagenes/loc_a_26.png" alt="La venta">26. La venta</a>
<a href="#a27" style="left:518px;top:1382px"><img src="../imagenes/loc_a_27.png" alt="Las ovejas">27. Las ovejas</a>
<a href="#a31" style="left:854px;top:774px"><img src="../imagenes/loc_a_31.png" alt="El arco">31. El arco</a>
<a href="#a32" style="left:686px;top:774px"><img src="../imagenes/loc_a_32.png" alt="Argamasilla: el bando">32. Argamasilla: el bando</a>
<a href="#a33" style="left:686px;top:926px"><img src="../imagenes/loc_a_33.png" alt="Calles">33. Calles</a>
<a href="#a34" style="left:686px;top:1078px"><img src="../imagenes/loc_a_34.png" alt="Fin del pueblo">34. Fin del pueblo</a>
<a href="#a41" style="left:1022px;top:318px"><img src="../imagenes/loc_a_41.png" alt="La posada">41. La posada</a>
<a href="#a42" style="left:1022px;top:470px"><img src="../imagenes/loc_a_42.png" alt="El pinar">42. El pinar</a>
<a href="#a43" style="left:1022px;top:622px"><img src="../imagenes/loc_a_43.png" alt="El manzano">43. El manzano</a>
<a href="#a44" style="left:1022px;top:774px"><img src="../imagenes/loc_a_44.png" alt="El bosque">44. El bosque</a>
<a href="#a45" style="left:518px;top:1078px"><img src="../imagenes/loc_a_45.png" alt="El acantilado">45. El acantilado</a>
<a href="#a46" style="left:350px;top:1078px"><img src="../imagenes/loc_a_46.png" alt="Al otro lado">46. Al otro lado</a>
<a href="#a80" style="left:854px;top:470px"><img src="../imagenes/loc_a_80.png" alt="La laguna de Ruidera">80. La laguna de Ruidera</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a1"><p><strong>1. La biblioteca</strong></p>
<p><img src="../imagenes/loc_a_01.png" alt="La biblioteca"></p>
<p>Los libros polvorientos destacan en una estanteria situada hacia la izquierda. Una puerta abre el camino hacia el sur.</p>
<p>Aquí hay: un libro, una camisa (la llevas puesta).</p>
<p class="salidas"><a href="#a2">Sur: Tu habitación</a> <em>(después de LEER LIBROS)</em></p>
</div>
<div class="sitio" id="a2"><p><strong>2. Tu habitación</strong></p>
<p><img src="../imagenes/loc_a_02.png" alt="Tu habitación"></p>
<p>Tu habitacion es austera como corresponde a un hidalgo manchego del siglo XVI. Una escalera conecta tu habitacion con el piso inferior. Tambien puedes ir al norte.</p>
<p class="salidas"><a href="#a1">Norte: La biblioteca</a><br><a href="#a5">Bajar: El zaguán</a></p>
</div>
<div class="sitio" id="a3"><p><strong>3. El baúl</strong></p>
<p><img src="../imagenes/loc_a_03.png" alt="El baúl"></p>
<p>La tenue luz que penetra por la puerta permite vislumbrar un baul cuya superficie cubierta por el polvo de los siglos encubre recuerdos de tus antepasados. Puedes ir al sur.</p>
<p>Aquí hay: una armadura (con EXAMINAR BAUL).</p>
<p class="salidas"><a href="#a4">Sur: La cocina</a></p>
</div>
<div class="sitio" id="a4"><p><strong>4. La cocina</strong></p>
<p><img src="../imagenes/loc_a_04.png" alt="La cocina"></p>
<p>En la antigua y acogedora cocina desnuda de todo lo que pueda recordar olorosas comidas queda una triste alacena. Hay una puerta hacia el sur y otra hacia el norte.</p>
<p>Aquí hay: una llave (con EXAMINAR ALACENA).</p>
<p class="salidas"><a href="#a3">Norte: El baúl</a><br><a href="#a5">Sur: El zaguán</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. El zaguán</strong></p>
<p><img src="../imagenes/loc_a_05.png" alt="El zaguán"></p>
<p>Estas en el zaguan una amplia escalera te facilita el acceso al piso superior. Puedes subir ir al norte sur y este.</p>
<p>Aquí hay: un tablón (con EXAMINAR ESCALONES).</p>
<p class="salidas"><a href="#a4">Norte: La cocina</a><br><a href="#a6">Este: El portalón</a><br><a href="#a2">Subir: Tu habitación</a><br><a href="#a7">Sur: El comedor</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. El portalón</strong></p>
<p><img src="../imagenes/loc_a_06.png" alt="El portalón"></p>
<p>El portalon de tu casa iluminado por la luz de un candelabro te abrira las puertas de tu nueva vida. El portalon esta hacia el este pero hay otro al oeste.</p>
<p class="salidas"><a href="#a32">Este: Argamasilla: el bando</a> <em>(con el portón abierto: ABRIR PUERTA teniendo la llave)</em><br><a href="#a5">Oeste: El zaguán</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. El comedor</strong></p>
<p><img src="../imagenes/loc_a_07.png" alt="El comedor"></p>
<p>Te encuentras en el comedor de tu casa. Rustico y sencillo gobernado por una mesa de madera. Algo cuelga de la pared. Una puerta conduce hacia el norte.</p>
<p>Aquí hay: un currusco de pan, una espada (con EXAMINAR PARED).</p>
<p class="salidas"><a href="#a5">Norte: El zaguán</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. Dormitorio de la venta</strong></p>
<p><img src="../imagenes/loc_a_08.png" alt="Dormitorio de la venta"></p>
<p>Un dormitorio de la venta. Como es logico en este tipo de habitaciones puedes ver una cama. Para volver ves al sur.</p>
<p class="salidas"><a href="#a9">Sur: Pasillo de la antorcha</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. Pasillo de la antorcha</strong></p>
<p><img src="../imagenes/loc_a_09.png" alt="Pasillo de la antorcha"></p>
<p>La luz de la antorcha te permite divisar dos puertas una al norte y otra al sur.</p>
<p class="salidas"><a href="#a10">Sur: El patio</a> <em>(con la cerradura arreglada: ARREGLAR CERRADURA teniendo el martillo)</em><br><a href="#a8">Norte: Dormitorio de la venta</a><br><a href="#a12">Este: Recibidor de la venta</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. El patio</strong></p>
<p><img src="../imagenes/loc_a_10.png" alt="El patio"></p>
<p>Has salido al patio. Desde aqui ademas de la Luna no puedes ver mucha cosa mas. Hay una puerta hacia el norte.</p>
<p>Aquí hay: una gallina.</p>
<p class="salidas"><a href="#a9">Norte: Pasillo de la antorcha</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. Recibidor de la venta</strong></p>
<p><img src="../imagenes/loc_a_12.png" alt="Recibidor de la venta"></p>
<p>Un acogedor recibidor iluminado por un candelabro te conducira a las distintas estancias de la venta. El este oeste y sur son salidas posibles.</p>
<p class="salidas"><a href="#a13">Sur: Comedor de la venta</a><br><a href="#a26">Este: La venta</a><br><a href="#a9">Oeste: Pasillo de la antorcha</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Comedor de la venta</strong></p>
<p><img src="../imagenes/loc_a_13.png" alt="Comedor de la venta"></p>
<p>Un comedor bastante solitario se encuentra ante ti. Ves tambien una mesa vacia. Puedes ir al norte.</p>
<p class="salidas"><a href="#a12">Norte: Recibidor de la venta</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Dormitorio de la posada</strong></p>
<p><img src="../imagenes/loc_a_14.png" alt="Dormitorio de la posada"></p>
<p>Bonito dormitorio este. Una cama domina la habitacion. Puedes volver al este.</p>
<p>Aquí hay: un martillo.</p>
<p class="salidas"><a href="#a15">Este: El rellano</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. El rellano</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="El rellano"></p>
<p>Estas en el primer rellano. Dos puertas visibles gracias a la luz de la antorcha te abren el paso hacia el este y el oeste.</p>
<p class="salidas"><a href="#a17">Bajar: La escalera</a><br><a href="#a16">Este: La bodega</a><br><a href="#a14">Oeste: Dormitorio de la posada</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. La bodega</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="La bodega"></p>
<p>Estas en la bodega de la posada. En un rincon puedes ver unas gigantescas odres. La salida esta al oeste.</p>
<p class="salidas"><a href="#a15">Oeste: El rellano</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. La escalera</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="La escalera"></p>
<p>Una escalera gobierna la habitacion y un candelabro en la pared la ilumina. Puedes ir al sur.</p>
<p>Aquí hay: una vela (con COGER VELA).</p>
<p class="salidas"><a href="#a18">Sur: Recibidor de la posada</a><br><a href="#a15">Subir: El rellano</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Recibidor de la posada</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="Recibidor de la posada"></p>
<p>Estas en el recibidor de la posada. Cuanta gente habra pasado aqui la noche?. La puerta principal esta hacia el oeste. Otra salida es el norte.</p>
<p class="salidas"><a href="#a41">Oeste: La posada</a><br><a href="#a17">Norte: La escalera</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. Detrás del muro</strong></p>
<p><img src="../imagenes/loc_a_21.png" alt="Detrás del muro"></p>
<p>Has pasado al otro lado del muro. El camino se acaba hacia el sur. Si quieres volver tendras que ir al este.</p>
<p>Aquí hay: una botella.</p>
<p class="salidas"><a href="#a22">Este: El muro</a><br><a href="#a80">Sur: La laguna de Ruidera</a> <em>(te ahogas en la laguna: se acaba la partida)</em></p>
</div>
<div class="sitio" id="a22"><p><strong>22. El muro</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="El muro"></p>
<p>Estas en un camino bloqueado por un enorme muro de piedra. Puedes ir al este y al sur.</p>
<p class="salidas"><a href="#a21">Escalar el muro: Detrás del muro</a> <em>(subido al pedrusco: DEJAR PEDRUSCO y SUBIR PEDRUSCO)</em><br><a href="#a41">Este: La posada</a><br><a href="#a80">Sur: La laguna de Ruidera</a> <em>(te ahogas en la laguna: se acaba la partida)</em></p>
</div>
<div class="sitio" id="a25"><p><strong>25. La Mancha</strong></p>
<p><img src="../imagenes/loc_a_25.png" alt="La Mancha"></p>
<p>Has penetrado en la Mancha. Esta zona esta vacia de todo tipo de vegetacion. Para entrar en el pueblo ves al norte otra salida es hacia el oeste.</p>
<p class="salidas"><a href="#a26">Oeste: La venta</a><br><a href="#a34">Norte: Fin del pueblo</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. La venta</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="La venta"></p>
<p>Sigues en la Mancha. La puerta de una venta se encentra hacia el oeste. Hay un camino que va de este a sur.</p>
<p class="salidas"><a href="#a12">Oeste: Recibidor de la venta</a><br><a href="#a25">Este: La Mancha</a><br><a href="#a27">Sur: Las ovejas</a></p>
</div>
<div class="sitio" id="a27"><p><strong>27. Las ovejas</strong></p>
<p><img src="../imagenes/loc_a_27.png" alt="Las ovejas"></p>
<p>Sigues en la Mancha. Unas ovejas estan situadas hacia el este. Si quieres volver por donde has venido ves al norte.</p>
<p class="salidas"><a href="#a26">Norte: La venta</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. El arco</strong></p>
<p><img src="../imagenes/loc_a_31.png" alt="El arco"></p>
<p>Ya llegas al arco; el bosque esta ahi hacia el este esperandote siempre con su sombra acogedora y secreta. Puedes ir al oeste.</p>
<p class="salidas"><a href="#a44">Este: El bosque</a><br><a href="#a32">Oeste: Argamasilla: el bando</a></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Argamasilla: el bando</strong></p>
<p><img src="../imagenes/loc_a_32.png" alt="Argamasilla: el bando"></p>
<p>Argamansilla del Alba tu pueblo. Sus solitarias calles y piedras estan mudas ante ti. Que dira ese bando que hay en el muro? Hay una calle hacia el este y otra hacia el sur.</p>
<p class="salidas"><a href="#a6">Oeste: El portalón</a><br><a href="#a33">Sur: Calles</a><br><a href="#a31">Este: El arco</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Calles</strong></p>
<p><img src="../imagenes/loc_a_33.png" alt="Calles"></p>
<p>Otra calle; calles y mas calles. Hacia donde te dirigiras talvez al norte o al sur?</p>
<p>Aquí hay: un rastrillo.</p>
<p class="salidas"><a href="#a32">Norte: Argamasilla: el bando</a><br><a href="#a34">Sur: Fin del pueblo</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. Fin del pueblo</strong></p>
<p><img src="../imagenes/loc_a_34.png" alt="Fin del pueblo"></p>
<p>En la lejania hacia el sur se ven los campos de la Mancha. Sera esta la ultima calle del pueblo?</p>
<p class="salidas"><a href="#a33">Norte: Calles</a><br><a href="#a25">Sur: La Mancha</a><br><a href="#a45">Oeste: El acantilado</a></p>
</div>
<div class="sitio" id="a41"><p><strong>41. La posada</strong></p>
<p><img src="../imagenes/loc_a_41.png" alt="La posada"></p>
<p>Estas en un frondoso bosque. Una puerta lleva al este. Para penetrar en el bosque ves al sur. Tambien puedes ir al oeste.</p>
<p class="salidas"><a href="#a18">Llamar a la puerta: Recibidor de la posada</a><br><a href="#a22">Oeste: El muro</a><br><a href="#a42">Sur: El pinar</a></p>
</div>
<div class="sitio" id="a42"><p><strong>42. El pinar</strong></p>
<p><img src="../imagenes/loc_a_42.png" alt="El pinar"></p>
<p>Continuas caminando por el bosque. En este caso un pinar. El suelo esta lleno de florecitas. Puedes ir al norte sur y oeste.</p>
<p>Aquí hay: una amanita phalloides (con CORTAR AMANITA).</p>
<p class="salidas"><a href="#a41">Norte: La posada</a><br><a href="#a43">Sur: El manzano</a><br><a href="#a80">Oeste: La laguna de Ruidera</a> <em>(te ahogas en la laguna: se acaba la partida)</em></p>
</div>
<div class="sitio" id="a43"><p><strong>43. El manzano</strong></p>
<p><img src="../imagenes/loc_a_43.png" alt="El manzano"></p>
<p>Algo insolito en estos parajes: !un manzano! Que clase de bosque es este en el que salen a nuestro encuentro frutos tan sabrosos? El camino sigue de norte a sur.</p>
<p>Aquí hay: una manzana (con GOLPEAR ARBOL).</p>
<p class="salidas"><a href="#a42">Norte: El pinar</a><br><a href="#a44">Sur: El bosque</a></p>
</div>
<div class="sitio" id="a44"><p><strong>44. El bosque</strong></p>
<p><img src="../imagenes/loc_a_44.png" alt="El bosque"></p>
<p>Bosque? selva? las mayores sorpresas pueden esperarte en estos lugares. Un camino te lleva al norte y otro al oeste.</p>
<p>Aquí hay: un níscalo (con CORTAR NISCALO).</p>
<p class="salidas"><a href="#a43">Norte: El manzano</a><br><a href="#a31">Oeste: El arco</a></p>
</div>
<div class="sitio" id="a45"><p><strong>45. El acantilado</strong></p>
<p><img src="../imagenes/loc_a_45.png" alt="El acantilado"></p>
<p>Un diminuto acantilado se encuentra ante ti. Creo que lo mejor es ir al este. El acantilado hacia el oeste.</p>
<p class="salidas"><a href="#a46">Oeste: Al otro lado</a> <em>(con el tablón puesto (DEJAR TABLÓN); sin él, te matas)</em><br><a href="#a34">Este: Fin del pueblo</a></p>
</div>
<div class="sitio" id="a46"><p><strong>46. Al otro lado</strong></p>
<p><img src="../imagenes/loc_a_46.png" alt="Al otro lado"></p>
<p>Genial has pasado el acantilado. Este lugar no tiene muy buena pinta. Lo mejor que puedes hacer es ir al este.</p>
<p>Aquí hay: un pedrusco.</p>
<p class="salidas"><a href="#a45">Este: El acantilado</a></p>
</div>
<div class="sitio" id="a80"><p><strong>80. La laguna de Ruidera</strong></p>
<p><img src="../imagenes/loc_a_80.png" alt="La laguna de Ruidera"></p>
<p>Has caido en la laguna de Ruidera y como no sabes nadar te ahogas.</p>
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

## Escenas

![la cocina, dibujándose](../imagenes/dibuja_cocina.gif)

![la alacena, con armadura](../imagenes/partida_alacena.gif)

![la alacena, sin ella](../imagenes/muerte_alacena.gif)

![armarse caballero](../imagenes/partida_velar_armas.gif)

*A estas escenas se llega escribiendo en la memoria el sitio y lo que se lleva.*

El mapa entero en una imagen:

[![el mapa de la primera parte](../imagenes/mapa_parte1_peq.png)](../imagenes/mapa_parte1.png)
