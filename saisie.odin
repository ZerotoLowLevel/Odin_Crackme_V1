package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

// fonction qui renvoi un int à main.odin
saisie :: proc() -> int {
	// demande à l'utilisateur de choisir dans le menu
	buf: [64]byte
	for {
		//On gere l'erreur dauclavier et return au for si besoin
		fmt.print(
			VERT,
			"Entrée votre votre choix -> Odin_Crackme-V1 | A propos | Quitter ->",
			RESET,
		)
		n, err := os.read(os.stdin, buf[:])
		if err != nil {
			fmt.println(ROUGE, "Erreur de la lecture clavier", RESET)
			continue
		}
		fmt.print("\n")
		// On nettoie le retour à la ligne \n
		text := strings.trim_space(string(buf[:n]))

		// conversion du texte en nombre (int)
		nombre, ok := strconv.parse_int(text)
		if !ok {
			fmt.println(ROUGE, "Erreur ⛔️, vous devez rentrer un nombre 0/ 1/ 2", RESET)
			continue
			// continue retour directement à for
		}
		// Vérification des limites
		if nombre < 0 || nombre > 2 {
			fmt.println(
				JAUNE,
				"⚠️ attention le menu est soit 0 = Quitter | 1 = Odin_Crackme_V1 | 2 = A_Propos",
				RESET,
			)
			continue
		}
		return nombre

	}
}
