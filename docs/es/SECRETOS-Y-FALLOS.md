# Secretos y fallos

## El molino que se quedó sin descripción

Al entrar en el molino de la segunda parte **solo sale un punto**. Su texto está en la cinta:

> HAS ENTRADO EN EL MOLINO. EN EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA HACIA EL OESTE.

Pero el programa que lleva los textos a su sitio empieza a copiar justo detrás, y ese no llega nunca (`molino_b.asm`, 0x8DA9). Dentro de esos sacos está la sal, que hace falta para acabar.

## LA SOPA también abre la segunda parte

El juego no compara la frase clave. Le vale con que la segunda palabra y la última sean de la familia del bálsamo, y en esa familia están también POCIMA, INGREDIENTES y SOPA. Comprobado: escribiendo **LA SOPA**, entras.

## SUBIR PIEDRA no vale

Para saltar el muro hay que subirse a una piedra. Pero PIEDRA se parece tanto a PIEDRAS, que es otra palabra del juego, que siempre entiende la otra. Hay que escribir **SUBIR PEDRUSCO**.

## Más fallos

- **La botella llena no se puede mirar.** La línea 6017 tiene un paréntesis sin cerrar, y nadie lo notó porque no se ejecuta nunca. El mensaje "Esta llena de vino." no sale jamás.
- **Quedarse dormido velando las armas** estaba previsto y no pasa nunca: la línea de antes le cambia el dato que mira.
- **PERFECTO, pero no.** Si coges el pan del molino yendo muy cargado, dice "LLEVAS DEMASIADAS COSAS PARA COGER ESTO." y, a continuación, "PERFECTO."
- En la biblioteca, cualquier orden con ESTANTERIA vale por mirarla: hay un O donde faltaba un paréntesis.
- Coger y dejar no contestan nada. El mensaje "Muy bien." está preparado, y donde iría la llamada hay tres huecos.

## Lo que no se ve

Mensajes que están y no enseña nadie:

| | |
|---|---|
| Primera, 116 | Esto pruebalo en otra aventura. |
| Primera, 52 | No eres un fantasma. |
| Segunda, 36 | APARECE UN GRAN CALDERO. |
| Segunda, 73 | TE FALTA ALGUN INGREDIENTE PARA PODER HACER LA POCIMA. |

También entiende HIDALGO e INGENIOSO, pero INGENIOSO HIDALGO contesta "COMO DICES ?".

No hay mensajes escondidos ni trucos de teclas. Se han buscado textos cifrados, del revés, y tinta sobre papel del mismo color.

## Quién lo firma

PROGRAMA: EGROJ. VERSION MSX: MARCOS JOURON. GRAFICOS: PABLO Y EGROJ. La pantalla de carga está firmada CUBEDO. *Egroj* es Jorge al revés; que se llame así es suposición nuestra.
