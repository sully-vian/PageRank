with Ada.Text_IO;           use Ada.Text_IO;
with PageRank_Doc;          use PageRank_Doc;
with PageRank_Exceptions;   use PageRank_Exceptions;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

package body Matrice_Pleine is

    -- Instanciation de Text_IO pour lire des entiers
    package Int_IO is new Ada.Text_IO.Integer_IO (Integer);
    use Int_IO;

    -- * -------------------- OPÉRATIONS SUR LES VECTEURS --------------------

    function Norme2 (V : in T_Vecteur) return T_Reel is
        S : T_Reel := 0.0;
    begin
        for I in V'Range loop
            S := S + V (I) * V (I);
        end loop;
        return S;
    end Norme2;

    function "-" (V1, V2 : in T_Vecteur) return T_Vecteur is
        V3 : T_Vecteur (V1'Range);
    begin
        for I in V1'Range loop
            V3 (I) := V1 (I) - V2 (I);
        end loop;
        return V3;
    end "-";

    -- * -------------------- OPÉRATIONS SUR LES MATRICES --------------------

    function "+" (A, B : in T_Matrice) return T_Matrice is
        N : constant Integer := A'Length;
        C : T_Matrice (0 .. N - 1, 0 .. N - 1);
    begin
        for I in 0 .. N - 1 loop
            for J in 0 .. N - 1 loop
                C (I, J) := A (I, J) + B (I, J);
            end loop;
        end loop;
        return C;
    end "+";

    function "*" (A, B : in T_Matrice) return T_Matrice is
        N : constant Integer := A'Length;
        C : T_Matrice        := (0 .. N - 1 => (0 .. N - 1 => 0.0));
    begin
        for I in 0 .. N - 1 loop
            for J in 0 .. N - 1 loop
                for K in 0 .. N - 1 loop
                    C (I, J) := C (I, J) + A (I, K) * B (K, J);
                end loop;
            end loop;
        end loop;
        return C;
    end "*";

    function "*" (x : in T_Reel; A : in T_Matrice) return T_Matrice is
        N : constant Integer := A'Length;
        C : T_Matrice (0 .. N - 1, 0 .. N - 1);
    begin
        for I in 0 .. N - 1 loop
            for J in 0 .. N - 1 loop
                C (I, J) := A (I, J) * x;
            end loop;
        end loop;
        return C;
    end "*";

    -- * -------------------- OPÉRATIONS TRANSVERSES --------------------

    function "*" (V : T_Vecteur; M : T_Matrice) return T_Vecteur is
        U : T_Vecteur (V'Range);
        S : T_Reel;
    begin
        for I in V'Range loop
            S := 0.0;
            for J in V'Range loop
                S := S + V (J) * M (J, I);
            end loop;
            U (I) := S;
        end loop;
        return U;
    end "*";

    -- * -------------------- OPÉRATIONS DU CALCUL DE PAGERANK --------------------

    function Modif_1 (H : in T_Matrice) return T_Matrice is
        N : constant Integer := H'Length;
        S : T_Matrice        := H;
        J : Integer;

    begin
        for I in 0 .. N - 1 loop
            -- Vérification de la nullité de la ligne
            J := 0;
            while (J < N) loop
                if (H (I, J) = 0.0) then
                    J := J + 1;
                else
                    J := N + 1;
                end if;
            end loop;

            if (J = N) then -- Si la ligne est nulle,
                for J in 0 .. N - 1 loop -- on la remplace
                    S (I, J) := 1.0 / T_Reel (N);
                end loop;
            end if;
        end loop;
        return S;
    end Modif_1;

    function Modif_2 (S : in T_Matrice; Alpha : in T_Reel) return T_Matrice is
        N : constant Integer   := S'Length;
        E : constant T_Matrice := (0 .. N - 1 => (0 .. N - 1 => 1.0));
        G : T_Matrice (0 .. N - 1, 0 .. N - 1);
    begin

        -- Calcul de G
        G := Alpha * S + ((1.0 - Alpha) / T_Reel (N)) * E;

        return G;
    end Modif_2;

    procedure Extraire_Arc
       (Arc : in String; S1, S2 : out Integer; N : in Integer)
    is
        Fin : Integer;
    begin
        -- Lit le premier entier trouvé dans Arc, puis le premier après Fin
        Get (Arc, S1, Fin);
        Get (Arc (Fin + 1 .. Arc'Last), S2, Fin);

        if (S1 >= N) or else (S2 >= N) or else (S1 < 0) or else (S2 < 0) then
            raise Constraint_Error;
        end if;
    exception
        when Data_Error | Fichier_Format_Exception => -- Format invalide
            Afficher_Exemple_Graphe;
            raise Fichier_Format_Exception
               with Arc & " est du mauvais format pour représenter un noeud.";

        when Constraint_Error => -- noeuds dans le mauvais intervalle
            Afficher_Exemple_Graphe;
            raise Fichier_Format_Exception
               with Arc & " l'indice des noeuds est invalide.";
    end Extraire_Arc;

    function Extraire
       (Nom_Fichier : in String; N : in Integer) return T_Matrice
    is
        Fichier    : File_Type;
        Ligne      : Unbounded_String;
        H          : T_Matrice := (0 .. N - 1 => (0 .. (N - 1) => 0.0));
        Nb_Sortant : T_Vecteur := (0 .. N - 1 => 0.0);
        S1, S2     : Integer;
    begin

        Open (File => Fichier, Mode => In_File, Name => Nom_Fichier);

        -- On lit la première ligne sans rien faire avec (on connaît déjà le nombe de noeuds)
        Ligne := To_Unbounded_String (Get_Line (File => Fichier));

        while not End_Of_File (Fichier) loop

            -- Lire la ligne, extraire les sommets de l'arc et stocker l'arc dans H
            Ligne := To_Unbounded_String (Get_Line (File => Fichier));
            Extraire_Arc (To_String (Ligne), S1, S2, N);
            Nb_Sortant (S1) := Nb_Sortant (S1) + 1.0;
            H (S1, S2)      := 1.0;

        end loop;

        Close (Fichier);

        -- Remplacement des arcs par leur poids normalisé
        -- on obtent une matrice (presque) stochastique
        for I in 0 .. N - 1 loop
            if (Nb_Sortant (I) /= 0.0) then
                for J in 0 .. N - 1 loop
                    H (I, J) := H (I, J) / Nb_Sortant (I);
                end loop;
            end if;
        end loop;

        return H;

    end Extraire;

    function ExposantRapide (A : in T_Matrice; K : in Integer) return T_Matrice
    is
        N    : constant Integer := A'Length;
        B, C : T_Matrice        := (0 .. N - 1 => (0 .. N - 1 => 0.0));
    begin
        if (K = 1) then
            return A;
        elsif (K mod 2 = 0) then
            B := ExposantRapide (A, K / 2);
            return B * B;
        else
            B := ExposantRapide (A, (K - 1) / 2);
            C := B * B;
            return A * C;
        end if;
    end ExposantRapide;

    -- Calcule le PageRank
    function Calcul_Plein
       (Nom_Fichier : in String; N, Max_Iter : in Integer;
        Alpha, Eps  : in T_Reel) return T_Vecteur
    is
        Exit_Flag            : Integer := 0;
        Iter                 : Integer := 0;
        H, S, G, GPuissanceK : T_Matrice (0 .. N - 1, 0 .. N - 1);
        Pi, Temp             : T_Vecteur (0 .. N - 1);
    begin

        -- Calcul de G
        H := Extraire (Nom_Fichier, N);
        S := Modif_1 (H);
        G := Modif_2 (S, Alpha);

        -- Initialisation de Pi
        Pi := (others => 1.0 / T_Reel (N));

        if (Eps > 0.0) then
            -- Calculs successifs des poids
            while (Exit_Flag = 0) loop
                Temp := Pi;
                Pi   := Pi * G;
                Iter := Iter + 1;

                -- Vérifier les cas d'arret
                if (Iter >= Max_Iter) then
                    Exit_Flag := 1;
                elsif (Norme2 (Pi - Temp) < Eps**2) then
                    Exit_Flag := 2;
                end if;

            end loop;

        else
            -- calcul de Pi par exponentiation rapide de G (on connaît déjà le nombre exact d'itérations)
            GPuissanceK := ExposantRapide (G, Max_Iter);
            Pi          := Pi * GPuissanceK;
        end if;

        return Pi;

    end Calcul_Plein;

end Matrice_Pleine;
