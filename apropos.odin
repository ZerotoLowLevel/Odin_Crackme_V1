package main

import "core:fmt"

a_propos :: proc() {
	// Efface tout le terminal et replace le curseur tout en haut !
	fmt.print("\x1b[2J\x1b[H")
	fmt.println("\n\n")
	fmt.println("-------------------------------")
	fmt.println(CYAN, "--- Devoleppeur -> Gr€g   ---", RESET)
	fmt.println(CYAN, "--- Langage.    -> Odin   ---", RESET)
	fmt.println(CYAN, "--- Infos       -> XOR.   ---", RESET)
	fmt.println(CYAN, "--- Infos Crackme :       ---", RESET)
	fmt.println(ROUGE, "--- Vous devez trouver    ---", RESET)
	fmt.println(ROUGE, "--- le mot de pass valide ---", RESET)
	fmt.println(ROUGE, "--- pour votre pseudo.    ---", RESET)
	fmt.println("-------------------------------\n")
	pause()


}
