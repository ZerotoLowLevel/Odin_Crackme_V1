package main

import "core:fmt"

afficher_menu :: proc() {
	fmt.println(CYAN, "        /\\      ", RESET)
	fmt.println(CYAN, "       /  \\     ", RESET)
	fmt.println(MAGENTA, "      / /\\ \\   ", RESET)
	fmt.println(CYAN, "      \\ \\/ /   ", RESET)
	fmt.println(MAGENTA, "       \\  /     ", RESET)
	fmt.println(CYAN, "       /  \\     ", RESET)
	fmt.println(MAGENTA, "      /    \\    ", RESET)
	fmt.println(CYAN, "\\ -- O D I N --  /", RESET)
	fmt.println(MAGENTA, "\\---CrAcKmE_V1---/", RESET)
	fmt.println(CYAN, "        ||", RESET)
	fmt.println(MAGENTA, "   --- Menu ---\n", RESET)
	fmt.println(CYAN, "  1_°Odin_Crackme_V1", RESET)
	fmt.println(MAGENTA, "  2_°A Propos", RESET)
	fmt.println(CYAN, "  0_°Quitter\n", RESET)
}
