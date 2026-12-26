"""Donde esta cada cosa en las dos partes de la aventura, y como se llaman sus sitios. Lo demas lo lee tools/aventura.py."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura  # noqa: E402
from modulos import MODULOS, raw  # noqa: E402

TABLAS = {
    "a": dict(localidades=0x4000, mensajes=0x5009, letra=0x6271, nombres=0x644B, verbos=0x680E, sitios=0x76A6, objetos=0x76C7, letreros=0x76F8, programa=0x8001),
    "b": dict(localidades=0x4AEA, mensajes=0x59DB, letra=0x6E22, nombres=0x68DD, verbos=0x6B76, sitios=0x76A6, objetos=0x76C8, letreros=0x7702, programa=0x8001)}
for _t in TABLAS.values():
    _t["llama_verbos"] = {7: "COGER", 15: "CARGAR", 16: "EXAMINAR", 24: "HACER", 27: "DORMIR", 31: "un insulto", 41: "GOLPEAR"}
# donde lleva el BASIC las marcas (un bit cada una) y los contadores
VARIABLES = {
    "a": {0xDADE: "el hambre: a las 40 ordenes avisa y a las 50 mata", 0xDADF: "las 256 marcas de la aventura, un bit cada una"},
    "b": {0xD9EB: "el hambre: a las 50 ordenes avisa y a las 60 mata", 0xD9EC: "las veces que se ha descansado: a las 9 mata", 0xD9ED: "el dolor de la caida: a las 15 ordenes avisa y a las 20 mata",
          0xD9EE: "los ingredientes que hay en el caldero", 0xD9EF: "las marcas de la aventura, un bit cada una"}}
MARCAS = {
    "a": {4: "el libro leido (pista de Sancho)", 5: "la llave vista (pista)", 6: "armado caballero (pista)", 7: "nadie la pone", 8: "la aventura ha empezado", 9: "con la armadura puesta",
          10: "el baul visto", 11: "la alacena abierta", 12: "la llave ha salido", 13: "la espada ha salido", 14: "el porton abierto", 15: "el tablon cogido", 16: "el niscalo cortado",
          17: "la amanita cortada", 18: "la manzana caida", 19: "el niscalo ha salido", 20: "el tablon hace de puente", 21: "la vela cogida", 22: "la botella llena", 23: "armado caballero",
          24: "las ovejas se han apartado", 26: "la cerradura arreglada", 100: "sin dibujos (MODO)", 123: "la amanita ha salido", 150: "subido al pedrusco", 255: "el escalon visto"},
    "b": {3: "partida empezada", 5: "el carro se ha apartado", 6: "balsamo bebido: Dulcinea espera", 7: "el barbero ya ha venido", 8: "la cama hecha", 9: "nadie la pone", 10: "el leon amansado",
          12: "la bacia puesta", 13: "la sal cogida", 20: "el caldero desenterrado", 21: "el vino echado", 22: "la sal echada", 23: "el romero echado", 24: "el aceite echado", 25: "el balsamo hecho",
          26: "el balsamo bebido", 27: "sin heridas", 28: "los cuatro ingredientes", 60: "sin dibujos (MODO)", 61: "partida empezada", 62: "ya has tropezado", 91: "el pan cogido",
          92: "las moras cogidas", 94: "el armario abierto", 95: "el bacalao cogido", 117: "las bellotas caidas", 120: "la casa abierta"}}
SITIOS = {
    "a": {1: ("La biblioteca", "The library"), 2: ("Tu habitacion", "Your room"), 3: ("El baul", "The trunk"), 4: ("La cocina", "The kitchen"), 5: ("El zaguan", "The hallway"),
          6: ("El portalon", "The front door"), 7: ("El comedor", "The dining room"), 8: ("Dormitorio de la venta", "Inn bedroom"), 9: ("Pasillo de la antorcha", "Torch passage"),
          10: ("El patio", "The courtyard"), 12: ("Recibidor de la venta", "Inn hall"), 13: ("Comedor de la venta", "Inn dining room"), 14: ("Dormitorio de la posada", "Lodging bedroom"),
          15: ("El rellano", "The landing"), 16: ("La bodega", "The cellar"), 17: ("La escalera", "The stairs"), 18: ("Recibidor de la posada", "Lodging hall"), 21: ("Detras del muro", "Behind the wall"),
          22: ("El muro", "The wall"), 25: ("La Mancha", "La Mancha"), 26: ("La venta", "The inn"), 27: ("Las ovejas", "The sheep"), 31: ("El arco", "The arch"), 32: ("Argamasilla: el bando", "Argamasilla: the notice"),
          33: ("Calles", "Streets"), 34: ("Fin del pueblo", "End of the village"), 41: ("La posada", "The lodging"), 42: ("El pinar", "The pine wood"), 43: ("El manzano", "The apple tree"),
          44: ("El bosque", "The forest"), 45: ("El acantilado", "The cliff"), 46: ("Al otro lado", "The far side"), 80: ("La laguna de Ruidera", "The Ruidera lagoon")},
    "b": {1: ("Las ovejas", "The sheep"), 2: ("El carro", "The cart"), 3: ("Tierras aridas", "Arid land"), 4: ("El molino de fuera", "Outside the mill"), 5: ("Camino de carros", "Cart track"),
          11: ("Dentro del molino", "Inside the mill"), 12: ("La casa", "The house"), 13: ("La barberia", "The barber's"), 14: ("La posada", "The inn"), 15: ("Las tres puertas", "Three doors"),
          16: ("Dormitorio", "Bedroom"), 17: ("El otro dormitorio", "The other bedroom"), 21: ("Bosque de encinas", "Holm oak wood"), 22: ("Bosque esplendido", "Splendid wood"),
          23: ("Frontera del monte", "Edge of the hills"), 24: ("El romero", "The rosemary"), 25: ("Las moras", "The blackberries"), 26: ("Vista del pueblo", "View of the village"),
          27: ("Bosque y mas bosque", "Forest and more forest"), 28: ("Puerta de la posada", "The inn's door"), 29: ("El naranjo", "The orange tree"), 31: ("Calle sombria", "Gloomy street"),
          32: ("Almagro", "Almagro"), 33: ("La plaza mayor", "The main square"), 34: ("El callejon", "The alley"), 41: ("La cueva", "The cave"), 42: ("El leon", "The lion"), 43: ("La cima", "The summit"),
          44: ("Las piedras", "The stones"), 45: ("El sendero", "The path"), 46: ("La colina", "The hill"), 47: ("Pie de las colinas", "Foot of the hills"), 60: ("La copa del naranjo", "Up the orange tree"),
          201: ("La clave", "The password")}}


def abre(cara):
    """La base de datos de una cara, con los listados en la direccion en que se usan."""
    trozos = [(raw(m), MODULOS[m][0]) for m in MODULOS if m[-2:] == "_" + cara and not m.startswith(("arran", "muda", "molino", "dibuja_"))]
    return aventura.abre("basic", trozos, **TABLAS[cara])
