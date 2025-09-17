#include <stdio.h> // pour printf
#include <unistd.h> // pour write

int main(void) {
    char *une_chaine = "Bonjour les gens !"; // une_chaine contient l'adresse du 'B'
    char un_char = 'B';

    printf("%p\n", une_chaine); // %p indique d'afficher le pointeur
    printf("%s\n", une_chaine); // %s indique que le paramètre est une chaîne

    // *une_chaine est de type char
    printf("%c\n", *une_chaine); // %c indique que le paramètre est un caractère
    // * pourrait se lire « la valeur à l'adresse »

    printf("%c\n", un_char);

    //       vvvvvvvv write veut une adresse vers un caractère en 2ème paramètre
    write(1, &un_char, 1);
    //                 ^ write veut le nombre d'octet à écrire à partir de l'adresse
    // & pourrait le lire « l'adresse de la valeur »
    return 0;
}
