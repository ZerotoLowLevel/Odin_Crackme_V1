package main

import "core:fmt"
import "core:os"


quitter :: proc() {
	// Efface tout le terminal et replace le curseur tout en haut !
	fmt.print("\x1b[2J\x1b[H")
	fmt.println()
	fmt.println(VERT, "=====================================================", RESET)
	fmt.println(VERT, "  Merci pour votre intérêt et à bientôt pour la V2 ! ", RESET)
	fmt.println(VERT, "=====================================================", RESET)
	fmt.println()

	os.exit(0)
}
