with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Command_Line;      use Ada.Command_Line;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Matrice_Pleine;
with Matrice_Creuse;

procedure Main_Main is -- et pas Pied_Pied

    -- Affiche la documentation de la fonction
    procedure Afficher_Doc is
    begin
        New_Line;
        Put_Line ("----------| GÉNÉRALITÉ |----------");
        New_Line;
        Put_Line
           ("Ce programme permet de calculer la ""popularité"" de nœuds dans un graphe orienté à l'aide de l'algorithme de PageRank.");
        New_Line;
        Put_Line ("Utilisation :");
        Set_Col (5);
        Put_Line
           ("> ./pagerank [-A <valeur>] [-K <valeur>] [-E <valeur>] [-P] [-C] [-R <prefixe>] sujet.net");
        New_Line;

        Put_Line ("----------| OPTIONS |----------");
        New_Line;
        Put_Line ("-A <valeur>");
        Set_Col (5); -- Indente de 5 colonnes
        Put_Line
           ("Définir la valeur de alpha. Laveleur doit être comprise entre 0 et 1au sens large. Si l'option -A n'est pas précisée, on utilisera 0.85.");
        New_Line;
        Put_Line ("-K <valeur>");
        Set_Col (5);
        Put_Line
           ("Définir l'indice k du vecteur poids à calculer, πk, grâce à l'algorithme PageRank. La valeur doit être un entier positif. Sa valeur par défaut est 150.");
        New_Line;
        Put_Line ("-E <valeur>");
        Set_Col (5);
        Put_Line
           ("Définir une précision (un epsilon) qui permettra d'interrompre le calcul du PageRank si le vecteur poids est à une distance du vecteur poids précédent strictement inféreure à epsilon. La valeur est un nombre réel positif. Sa valeur par défaut est 0.0 (donc désactivé). La valeur de l'option -K limitera le nombre de termes de πk calculés. Ceci garantira la terminaison du programme. La distance entre deux vecteurs sera la plus grande des distances entre les composantes des deux vecteurs (valeur absolue de la différence des composantes).");
        New_Line;
        Put_Line ("-P");
        Set_Col (5);
        Put_Line
           ("Choisir l'algorithme avec des matrices pleines (la matrice G est calculée).");
        New_Line;
        Put_Line ("-C");
        Set_Col (5);
        Put_Line
           ("Choisir l'algorithme avec des matrices creuses (la matrice G n'est pas calculée). C'est l'algorithme qui est mis en œuvre par défaut.");
        New_Line;
        Put_Line ("-R <prefixe>");
        Set_Col (5);
        Put_Line
           ("Choisir le préfixe des fichiers résultats, par défaut ""output"". Les fichiers produits seront donc <prefixe>.pr pour le classement des nœuds et <prefixe>.prw pour les poids.");

        New_Line;
        Put_Line ("----------| EXEMPLES D'UTILISATION |----------");
        New_Line;
        Put_Line ("Exemple 1");
        Set_Col (5);
        Put_Line ("> ./pagerank sujet.net");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier sujet.net en version matrice creuse, avec calcul de l'indice 150 et une valeur de alpha à 0.85, epsilon valant 0.0. Il enregistrera les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 2");
        Set_Col (5);
        Put_Line ("> ./pagerank -P -A 0.90 -K 20 sujet2.net");
        New_Line;
        Put_Line
           ("Cet appel analyse  le fichier exemple2.net avec une valeur de alpha à 0.90, avec matrice pleine, calcul de l'indice 20 avec epsilon valant 0.0. Il enregistrera les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 3");
        Set_Col (5);
        Put_Line
           ("> ./pagerank -E 0.001 -K 20 -P -E 0.0001 -A 0.70 -C exemple3.txt");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier exemple3.txt avec une valeur de alpha à 0, 70 avec des matrices creuses, et une précision de 0.0001, en s'arrêtant au pire sur le vecteur poids Pi_20. On constate que c'est la dernière occurrence d'une option qui l'emporte sur les précédentes. Il enregistrera les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 4");
        Set_Col (5);
        Put_Line ("> ./pagerank -E 0.01 -K 30 -C -A 1 exemple4.txt");
        New_Line;
        Put_Line
           ("Cet appel analyse le fichier exemple3.txt avec une valeur de alpha à 1 en utilisant la version creuse, un epsilon de 0.01 et un calcul de Pi_30 au pire (si la précision souhaitée n'est pas atteinte avant). Il enregistrera les résultats dans output.pr et output.prw.");

        New_Line;
        Put_Line ("Exemple 5");
        Set_Col (5);
        Put_Line
           ("> ./pagerank -R exemple5 -K 10 -R exemple5-K10 exemple5.txt");
        New_Line;
        Put_Line
           ("Dans les exemples précédents, le préfixe des fichiers résultats n'étaient pas précisés et le préfixe output était utilisé. Ici, les fichiers produits seront donc exemple5-K10.pr exemple5-K10.prw (seule la dernière valeur de -R est prise en compte).");

        New_Line;
        Put_Line ("Exemple 6");
        Set_Col (5);
        Put_Line ("> ./pagerank -K 500 -K -10 -A 2.5 -C exemple6.txt");
        New_Line;
        Put_Line
           ("Le programme signalera une erreur sur la valeur qui suit l'option -K car elle doit être positive. On pourra s'arrêter à la première erreur ou signaler les erreurs suivantes. Ici la valeur qui suit -A doit être comprise entre 0 et 1.");
        New_Line;

    end Afficher_Doc;

    PRECISION : constant Integer := 8;

    type T_Double is digits PRECISION;

    subtype T_Reel is T_Double;

    package Reel_IO is new Ada.Text_IO.Float_IO (T_Reel);
    use Reel_IO;

    package Integer_IO is new Ada.Text_IO.Integer_IO (Integer);
    use Integer_IO;

    package PR_Matrice_Pleine is new Matrice_Pleine (T_Reel);
    use PR_Matrice_Pleine;

    package PR_Matrice_Creuse is new Matrice_Creuse (T_Reel);
    use PR_Matrice_Creuse;

    -- Options
    A_Val : T_Reel           := 0.85; -- valeur de alpha
    K_Val : Integer          := 150; -- itération max
    E_Val : T_Reel           := 0.0; -- epsilon
    C_Val : Boolean          := True; -- implémentation matrice pleine/creuse
    R_Val : Unbounded_String := To_Unbounded_String ("output");

    -- procédure qui récupère les options et stocke leurs valeurs
    procedure Get_Args is
        I : Integer := 1;
    begin
        while I < Argument_Count loop
            if (Argument (I) (1) = '-') then
                case Argument (I) (2) is
                    when 'A' =>
                        -- traitement de l'option A, lecture d'un réel (argument suivant)
                        I     := I + 1;
                        A_Val := T_Reel'Value (Argument (I));
                    when 'K' =>
                        -- traitement de l'option K, lecture d'un entier (argument suivant)
                        I     := I + 1;
                        K_Val := Integer'Value (Argument (I));
                    when 'E' =>
                        -- traitement de l'option E, lecture d'un réel (argument suivant)
                        I     := I + 1;
                        E_Val := T_Reel'Value (Argument (I));
                    when 'C' =>
                        -- traitement de l'option C
                        C_Val := True;
                    when 'P' =>
                        -- traitement de l'option P
                        C_Val := False;
                    when 'R' =>
                        -- traitement de l'option R, lecture d'une chaîne de caractères (argument suivant)
                        I     := I + 1;
                        R_Val := To_Unbounded_String (Argument (I));
                    when 'H' =>
                        -- traitement de l'option H (affichage de l'aide)
                        Afficher_Doc;
                        return;
                    when others =>
                        Afficher_Doc;
                end case;
            end if;
            I := I + 1;
        end loop;

    end Get_Args;

    -- Procédure générique qui trie le vecteur V et écrit les résultats dans deux fichiers texte
    generic
        type T_Vecteur is array (Integer range <>) of T_Reel;
    procedure Ecrire
       (V : in T_Vecteur; Nom_Fichier : String; Alpha : in T_Reel;
        K : in Integer);

    procedure Ecrire
       (V : in T_Vecteur; Nom_Fichier : String; Alpha : in T_Reel;
        K : in Integer)
    is

        -- Structure de donnée stockant les indices des pages
        type T_Vecteur_Ind is array (Integer range <>) of Integer;

        -- renvoie V trié par insertion par ordre décroissant
        procedure Tri_Insertion
           (V_Trie : in out T_Vecteur; Ind_Trie : out T_Vecteur_Ind)
        is
            N                 : constant Integer := V_Trie'Length;
            Ind_Max, Temp_Ind : Integer;
            Temp              : T_Reel;
        begin

            -- Initialisation du vecteur des indices de pages
            for I in 0 .. N - 1 loop
                Ind_Trie (I) := I;
            end loop;

            for I in 0 .. N - 1 loop
                -- Recherche de l'indice du max dans V_Trie (I .. N)
                Ind_Max := I;
                for J in I .. N - 1 loop
                    if V_Trie (J) > V_Trie (Ind_Max) then
                        Ind_Max := J;
                    end if;
                end loop;
                -- Mise à jour des poids dans
                Temp               := V_Trie (I);
                V_Trie (I)         := V_Trie (Ind_Max);
                V_Trie (Ind_Max)   := Temp;
                -- Mise à jour du tableau des indices de pages
                Temp_Ind           := Ind_Trie (I);
                Ind_Trie (I)       := Ind_Trie (Ind_Max);
                Ind_Trie (Ind_Max) := Temp_Ind;
            end loop;
        end Tri_Insertion;

        N                           : constant Integer := V'Length;
        V_Trie                      : T_Vecteur        := V;
        Ind_Trie                    : T_Vecteur_Ind (0 .. N - 1);
        Fichier_Poids, Fichier_Rang : File_Type;
    begin

        -- Tri des poids par ordre décroissant et N° de noeuds associés
        Tri_Insertion (V_Trie, Ind_Trie);

        -- Écriture des N° de noeuds
        Create (Fichier_Rang, Out_File, Nom_Fichier & ".pr");
        for I in 0 .. N - 1 loop
            Put (Fichier_Rang, Ind_Trie (I), Width => 0);
            New_Line (Fichier_Rang);
        end loop;
        Close (Fichier_Rang);

        -- Écriture des poids triés
        Create (Fichier_Poids, Out_File, Nom_Fichier & ".prw");
        Put (Fichier_Poids, N, Width => 0);
        Put (Fichier_Poids, " ");
        Put (Fichier_Poids, Alpha, Fore => 1, Exp => 0);
        Put (Fichier_Poids, " ");
        Put (Fichier_Poids, K, Width => 0);
        for I in 0 .. N - 1 loop
            New_Line (Fichier_Poids);
            Put (Fichier_Poids, V_Trie (I), Fore => 1, Exp => 0);
        end loop;
        Close (Fichier_Poids);

    end Ecrire;

    procedure Ecrire_Creux is new Ecrire (PR_Matrice_Creuse.T_Vecteur);
    procedure Ecrire_Plein is new Ecrire (PR_Matrice_Pleine.T_Vecteur);

    -- Nom du fichier est dernier des arguments
    Fichier     : File_Type;
    Nom_Fichier : constant String := Argument (Argument_Count);

    Ligne : Unbounded_String;
    N     : Integer;
    Dummy : Integer;

begin

    Get_Args;

    -- extraction de N : nombre de noeuds
    Open (File => Fichier, Mode => In_File, Name => Nom_Fichier);
    Ligne := To_Unbounded_String (Get_Line (Fichier));
    Close (Fichier);
    Get (To_String (Ligne), N, Dummy);

    if C_Val then

        -- * Implémentation matrice creuse

        -- Calcule puis écrit le vecteur trié des poids
        Ecrire_Creux
           (Calcul (Nom_Fichier, N, K_Val, A_Val, E_Val), To_String (R_Val),
            A_Val, 10);

    else

        -- * Implémentation matrice pleine

        -- Calcule puis écrit le vecteur trié des poids
        Ecrire_Plein
           (Calcul (Nom_Fichier, N, K_Val, A_Val, E_Val), To_String (R_Val),
            A_Val, 10);

    end if;

end Main_Main;
