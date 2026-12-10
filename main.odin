package main

import "core:fmt"

main :: proc() {
	// entrée du programme
	for {
		//affiche le menu
		afficher_menu()

		//RÉcupère le nombre renvoyé par l'utilisateur
		choix := saisie()

		//On gére avec switch
		switch choix {
		case 1:
			mot_de_pass()
			// Efface tout le terminal et replace le curseur tout en haut !
			fmt.print("\x1b[2J\x1b[H")
		case 2:
			a_propos()
		case 0:
			quitter()
			return
		case:
			fmt.println(JAUNE, "⚠️ Attention : le choix doit être 0, 1 ou 2 !", RESET)
		}
	}

}
