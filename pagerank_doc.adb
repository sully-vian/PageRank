with Ada.Text_IO; use Ada.Text_IO;

package body PageRank_Doc is

    procedure Afficher_Generalites is
    begin
        New_Line;
        Put_Line ("----------| GÉNÉRALITÉS |----------");
        New_Line;
        Put_Line
           ("Ce programme permet de calculer la ""popularité"" de nœuds dans un graphe");
        Put_Line ("orienté à l'aide de l'algorithme de PageRank.");
        New_Line;
        Put_Line ("Utilisation :");
        Set_Col (10);
        Put_Line
           ("> ./pagerank [-A <valeur>] [-K <valeur>] [-E <valeur>] [-P] [-C] [-R <prefixe>] sujet.net");
    end Afficher_Generalites;

    procedure Afficher_A_Doc is
    begin
        Put_Line ("-A <valeur>     : Float     (0.0 <= A <= 1.0))");
        Set_Col (10); -- Indente de 5 colonnes
        Put_Line
           ("Définir la valeur de alpha. Laveleur doit être comprise entre 0 et 1au sens");
        Set_Col (10);
        Put_Line
           ("large. Si l'option -A n'est pas précisée, on utilisera 0.85.");
    end Afficher_A_Doc;

    procedure Afficher_K_Doc is
    begin
        Put_Line ("-K <valeur>     : Integer   (K >= 0)");
        Set_Col (10);
        Put_Line
           ("Définir l'indice K du vecteur poids à calculer, πK, grâce à l'algorithme");
        Set_Col (10);
        Put_Line
           ("PageRank. La valeur doit être un entier positif. Sa valeur par défaut est 150.");
    end Afficher_K_Doc;

    procedure Afficher_E_Doc is
    begin
        Put_Line ("-E <valeur>     : Float     (E >= 0.0)");
        Set_Col (10);
        Put_Line
           ("Définir une précision (un epsilon) qui permettra d'interrompre le calcul du");
        Set_Col (10);
        Put_Line
           ("PageRank si le vecteur poids est à une distance du vecteur poids précédent");
        Set_Col (10);
        Put_Line
           ("strictement inféreure à epsilon. La valeur est un nombre réel positif. Sa valeur");
        Set_Col (10);
        Put_Line
           ("par défaut est 0.0 (donc désactivé). La valeur de l'option -K limitera le nombre");
        Set_Col (10);
        Put_Line
           ("de termes de πk calculés. Ceci garantira la terminaison du programme. La");
        Set_Col (10);
        Put_Line
           ("distance entre deux vecteurs sera la plus grande des distances entre les");
        Set_Col (10);
        Put_Line
           ("composantes des deux vecteurs (valeur absolue de la différence des composantes).");
    end Afficher_E_Doc;

    procedure Afficher_P_Doc is
    begin
        Put_Line ("-P");
        Set_Col (10);
        Put_Line
           ("Choisir l'algorithme avec des matrices pleines (la matrice G est calculée).");
    end Afficher_P_Doc;

    procedure Afficher_C_Doc is
    begin
        Put_Line ("-C");
        Set_Col (10);
        Put_Line
           ("Choisir l'algorithme avec des matrices creuses (la matrice G n'est pas");
        Set_Col (10);
        Put_Line
           ("calculée). C'est l'algorithme qui est mis en œuvre par défaut.");
    end Afficher_C_Doc;

    procedure Afficher_R_Doc is
    begin
        Put_Line ("-R <prefixe>     : String");
        Set_Col (10);
        Put_Line
           ("Choisir le préfixe des fichiers résultats, par défaut ""output"". Les fichiers");
        Set_Col (10);
        Put_Line
           ("produits seront donc <prefixe>.pr pour le classement des nœuds et <prefixe>.prw");
        Set_Col (10);
        Put_Line ("pour les poids.");
    end Afficher_R_Doc;

    procedure Afficher_H_Doc is
    begin
        Put_Line ("-H");
        Set_Col (10);
        Put_Line ("Afficher la documentation complète.");
    end Afficher_H_Doc;

    procedure Afficher_Options_Doc is
    begin
        New_Line;
        Put_Line ("----------| OPTIONS |----------");
        New_Line;
        Afficher_A_Doc;
        New_Line;
        Afficher_K_Doc;
        New_Line;
        Afficher_E_Doc;
        New_Line;
        Afficher_P_Doc;
        New_Line;
        Afficher_C_Doc;
        New_Line;
        Afficher_R_Doc;
        New_Line;
        Afficher_H_Doc;
    end Afficher_Options_Doc;

    procedure Afficher_Exemples is
    begin
        New_Line;
        Put_Line ("----------| EXEMPLES D'UTILISATION |----------");
        New_Line;
        Put_Line ("Exemple 1");
        Set_Col (10);
        Put_Line ("> ./pagerank sujet.net");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier sujet.net en version matrice creuse, avec calcul de");
        Put_Line
           ("l'indice 150 et une valeur de alpha à 0.85, epsilon valant 0.0. Il enregistrera");
        Put_Line ("les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 2");
        Set_Col (10);
        Put_Line ("> ./pagerank -P -A 0.90 -K 20 sujet2.net");
        New_Line;
        Put_Line
           ("Cet appel analyse  le fichier exemple2.net avec une valeur de alpha à 0.90, avec");
        Put_Line
           ("matrice pleine, calcul de l'indice 20 avec epsilon valant 0.0. Il enregistrera");
        Put_Line ("les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 3");
        Set_Col (10);
        Put_Line
           ("> ./pagerank -E 0.001 -K 20 -P -E 0.0001 -A 0.70 -C exemple3.txt");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier exemple3.txt avec une valeur de alpha à 0, 70 avec");
        Put_Line
           ("des matrices creuses, et une précision de 0.0001, en s'arrêtant au pire sur le");
        Put_Line
           ("vecteur poids Pi_20. On constate que c'est la dernière occurrence d'une option");
        Put_Line
           ("qui l'emporte sur les précédentes. Il enregistrera les résultats dans output.pr");
        Put_Line ("et output.prw.");

        New_Line;
        Put_Line ("Exemple 4");
        Set_Col (10);
        Put_Line ("> ./pagerank -E 0.01 -K 30 -C -A 1 exemple4.txt");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier exemple3.txt avec une valeur de alpha à 1 en");
        Put_Line
           ("utilisant la version creuse, un epsilon de 0.01 et un calcul de Pi_30 au pire");
        Put_Line
           ("(si la précision souhaitée n'est pas atteinte avant). Il enregistrera les");
        Put_Line ("résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 5");
        Set_Col (10);
        Put_Line
           ("> ./pagerank -R exemple5 -K 10 -R exemple5-K10 exemple5.txt");
        New_Line;
        Put_Line
           ("Dans les exemples précédents, le préfixe des fichiers résultats n'étaient pas");
        Put_Line
           ("précisés et le préfixe output était utilisé. Ici, les fichiers produits seront");
        Put_Line
           ("donc exemple5-K10.pr exemple5-K10.prw (seule la dernière valeur de -R est prise");
        Put_Line ("en compte).");

        New_Line;
        Put_Line ("Exemple 6");
        Set_Col (10);
        Put_Line ("> ./pagerank -K 500 -K -10 -A 2.5 -C exemple6.txt");
        New_Line;
        Put_Line
           ("Le programme signalera une erreur sur la valeur qui suit l'option -K car elle");
        Put_Line
           ("doit être positive. On pourra s'arrêter à la première erreur ou signaler les");
        Put_Line
           ("erreurs suivantes. Ici la valeur qui suit -A doit être comprise entre 0 et 1.");
    end Afficher_Exemples;

    procedure Afficher_Doc is
    begin
        Afficher_Generalites;
        New_Line;
        Afficher_Options_Doc;
        New_Line;
        Afficher_Exemples;
        New_Line;
    end Afficher_Doc;

end PageRank_Doc;
