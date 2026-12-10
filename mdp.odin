package main

import "core:fmt"
import "core:os"
import "core:strings"


mot_de_pass :: proc() {
	// traitement du crackme Pseudo / MDP
	// On réserve deux emplacement mémoire pour le pseudo et le mdr
	buf_pseudo: [64]byte
	buf_mot_de_pass: [64]byte

	// 1 ---Pseudo
	fmt.print(CYAN, "Entre ton Pseudo ->", RESET)
	n_pseudo, err := os.read(os.stdin, buf_pseudo[:])
	if err != nil {
		fmt.println(ROUGE, "⛔️ Erreur lors de lecture clavier", RESET)
		return
	}
	// On transforme les octet lu en string
	pseudo := strings.trim_space(string(buf_pseudo[:n_pseudo]))

	// 2 --- MDP
	fmt.print(CYAN, "Entre ton Mot de pass ->", RESET)
	n_mot_de_pass, err_mdp := os.read(os.stdin, buf_mot_de_pass[:])
	if err_mdp != nil {
		fmt.println(ROUGE, "⛔️ Erreur lors de la lecture clavier", RESET)
		return
	}
	// On transforme les octets lu en en string
	mdp := strings.trim_space(string(buf_mot_de_pass[:n_mot_de_pass]))

	// Génération du mot de pass
	// 3 --- Calcul de la bonne clé secrète avec XOR (0x42)
	//Crée un constructeur de texte en mémoire
	builder := strings.builder_make()

	// Libére la mémoire quand la fonction se termine
	defer strings.builder_destroy(&builder)

	// On parcours le pseudo octet par octet
	for b in transmute([]u8)pseudo {
		// b ~ 0x42 applique l'opération XOR entre l'octet de la lettre et 0x42 (66)
		// fmt.sbprintf écrit le résultat en hexadécimal sur 2 chiffres (%02x) dans le builder
		fmt.sbprintf(&builder, "%02x", b ~ 0x42)
	}
	// Transforme le contenu assemblé dans le builder en une vraie chaîne de texte (string)
	bonne_cle := strings.to_string(builder)

	// 4 ---Vérification/ Comparaison
	if mdp == bonne_cle {
		fmt.println(VERT, "✅ Bravo ! tu as réussi", RESET)
		fmt.println(
			JAUNE,
			"Pour t'entrainer dans ton langage de programmation créer un Keygen ",
			RESET,
		)
	} else {
		fmt.println(ROUGE, "⛔️ FAUX jette un oeil  -> a_propos", RESET)
	}
	pause()


}
