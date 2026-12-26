# Secrets and bugs

## The mill left without a description

When you enter the mill in part two, **only a full stop comes out**. Its text is on the tape:

> HAS ENTRADO EN EL MOLINO. EN EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA HACIA EL OESTE.

*You have entered the mill. In the middle of the room there are a few sacks. The way out is to the west.* But the program that takes the texts to their place starts copying just after it, and this one never arrives (`molino_b.asm`, 0x8DA9). In those sacks is the salt, which you need to finish.

## THE SOUP opens part two as well

The game does not compare the password phrase. It is happy if the second word and the last belong to the balm's family, and that family also holds POCIMA (potion), INGREDIENTES and SOPA (soup). Checked: type **LA SOPA** and you are in.

## You cannot climb the stone

To get over the wall you have to climb on a stone. But PIEDRA (stone) is so like PIEDRAS (stones), another word in the game, that it always understands the other one. You have to type **SUBIR PEDRUSCO** (climb the boulder).

## More bugs

- **The full bottle cannot be examined.** Line 6017 has an unclosed bracket, and nobody noticed because it never runs. The message "It is full of wine" never comes out.
- **Falling asleep while keeping vigil** was planned and never happens: the line before changes the value it looks at.
- **PERFECT, but no.** If you take the bread in the mill while heavily loaded, it says "You are carrying too many things to take this" and, right after, "Perfect".
- In the library, any order with ESTANTERIA (bookcase) counts as looking at it: there is an OR where a bracket was missing.
- Taking and dropping give no answer. The message "Very good" is ready, and where the call would go there are three gaps.

## What is never seen

Messages that are there and nobody shows:

| | |
|---|---|
| First, 116 | Esto pruebalo en otra aventura. (Try that in another adventure.) |
| First, 52 | No eres un fantasma. (You are not a ghost.) |
| Second, 36 | APARECE UN GRAN CALDERO. (A large cauldron appears.) |
| Second, 73 | TE FALTA ALGUN INGREDIENTE PARA PODER HACER LA POCIMA. (You are missing some ingredient for the potion.) |

It also understands HIDALGO and INGENIOSO, but INGENIOSO HIDALGO, the title of the novel, gets "What was that?".

There are no hidden messages and no key tricks. We have looked for encrypted text, reversed text, and ink on paper of the same colour.

## Who signs it

Program: EGROJ. MSX version: MARCOS JOURON. Graphics: PABLO Y EGROJ. The loading screen is signed CUBEDO. *Egroj* is Jorge backwards; that this is the name is our guess.
