# 🪓 Odin CrackMe V1

![Language](https://shields.io)
![Platform](https://shields.io)
![Level](https://shields.io)

Un petit défi de **rétro-ingénierie (Reverse Engineering)** en ligne de commande, écrit intégralement en **[Odin](https://odin-lang.org)** sans aucune dépendance externe.

```text
         /\       
        /  \      
       / /\ \    
       \ \/ /    
        \  /      
        /  \      
       /    \     
 \ -- O D I N --  / 
 \---CrAcKmE_V1---/ 
```

---

## 🎯 Objectif du défi

1. Lance le programme.
2. Entre un **Pseudo** de ton choix.
3. Trouve le **Mot de passe** valide associé à ce pseudo pour débloquer l'accès.
4. *(Bonus)* Code ton propre **Keygen** dans le langage de ton choix pour générer automatiquement les clés valides !

### 📜 Règles du jeu
* ❌ **Interdit** de patcher le binaire (modifier les sauts conditionnels en assembleur).
* ❌ **Interdit** de lire le code source avant d'avoir essayé d'analyser l'exécutable compilé (avec Ghidra, IDA, Radare2, Hopper, etc.).
* ✅ **Autorisé** : Analyse statique, analyse dynamique et création d'un Keygen.

---

## 🚀 Compilation et exécution

### Prérequis
Avoir le compilateur **[Odin](https://odin-lang.org)** installé sur ta machine.

### Lancer directement (mode développement)
```bash
odin run .
```

### Compiler un exécutable optimisé (mode Release)
```bash
odin build . -o:speed -no-bounds-check
```
*(Génère un binaire natif ultra-léger d'environ ~260 Ko).*

---

## 📂 Architecture du projet

Le projet est structuré de manière modulaire autour du package `main` :

```text
Odin_Crackme_V1/
├── main.odin        # Point d'entrée et boucle principale (switch)
├── menu.odin        # Affichage de la bannière ASCII et des options
├── saisie.odin      # Gestion sécurisée des entrées clavier
├── mdp.odin         # Logique de vérification et calcul de la clé
├── apropos.odin     # Informations et indices sur le défi
├── quitter.odin     # Sortie propre du programme
└── couleur.odin     # Codes d'échappement ANSI pour le terminal
```

---

## 👤 Auteur

Développé avec passion par **Gr€g** pour explorer le développement bas niveau avec **Odin**.  
*À bientôt pour la V2 !* 🚀
