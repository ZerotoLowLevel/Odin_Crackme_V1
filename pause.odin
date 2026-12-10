package main

import "core:fmt"
import "core:os"

pause :: proc() {
	fmt.print(CYAN, "\n Appuie sur une touche pour revenir au menu", RESET)
	buf: [16]byte
	os.read(os.stdin, buf[:])
	fmt.println()
}
