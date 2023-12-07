with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Float_Text_IO;     use Ada.Float_Text_IO;
with Ada.Integer_Text_IO;   use Ada.Integer_Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

package body Matrice_Pleine is

    -- * -------------------- OPÉRATIONS SUR LES VECTEURS --------------------

    function Norme (V : in T_Vecteur) return T_Reel is
        S : T_Reel := 0.0;
    begin
        for I in V'Range loop
            S := S + V (I) * V (I);
        end loop;
        return S;
    end Norme;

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
                S := S + V (J) + M (J, I);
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
            while J < N loop
                if (H (I, J) = 0.0) then
                    J := J + 1;
                else
                    J := N + 1;
                end if;
            end loop;

            if (J = N + 1) then -- Si la ligne est nulle,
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

    procedure Extraire_Arc (Arc : in String; S1, S2 : out Integer) is
        Fin : Integer;
    begin
        -- Lit le premier entier trouvé dans Arc, puis le premier après Fin
        Get (Arc, S1, Fin);
        Get (Arc (Fin + 1 .. Arc'Last), S2, Fin);
    end Extraire_Arc;

    function Extraire
       (Nom_Fichier : in String; N : in Integer) return T_Matrice
    is
        Fichier   : File_Type;
        Ligne     : Unbounded_String;
        H         : T_Matrice := (0 .. N - 1 => (0 .. N - 1 => 0.0));
        Par_Ligne : T_Vecteur := (0 .. N - 1 => 0.0);
        S1, S2    : Integer;
    begin
        Open (File => Fichier, Mode => In_File, Name => Nom_Fichier);
        -- On lit la première ligne sans rien faire avec (on connaît déjà le nombe de noeuds)
        Ligne := To_Unbounded_String (Get_Line (File => Fichier));

        while not End_Of_File (Fichier) loop

            -- Lire la ligne, extraire les sommets de l'arc et stocker l'arc dans H
            Ligne := To_Unbounded_String (Get_Line (File => Fichier));
            Extraire_Arc (To_String (Ligne), S1, S2);
            Par_Ligne (S1) := Par_Ligne (S1) + 1.0;
            H (S1, S2)     := 1.0;

            for I in 0 .. N - 1 loop
                if (Par_Ligne (I) /= 0.0) then
                    for J in 0 .. N - 1 loop
                        H (I, J) := H (I, J) / Par_Ligne (I);
                    end loop;
                end if;
            end loop;

        end loop;

        Close (Fichier);
        return H;

    end Extraire;

    -- Calcule le PageRank
    function Calcul
       (Nom_Fichier : in String; N, Max_Iter : in Integer;
        Alpha, Eps  : in T_Reel) return T_Vecteur
    is
        Exit_Flag : Integer := 0;
        Iter      : Integer := 0;
        H, S, G   : T_Matrice (0 .. N - 1, 0 .. N - 1);
        Pi, Temp  : T_Vecteur (0 .. N - 1);
    begin

        -- obtention de G
        H := Extraire (Nom_Fichier, N);
        for I in H'Range (1) loop
            for J in H'Range (2) loop
                Put (Float'Image (Float (H (I, J))));
                Put (" | ");
            end loop;
            New_Line;
        end loop;
        S  := Modif_1 (H);
        G  := Modif_2 (S, Alpha);
        Pi := (others => 1.0 / T_Reel (N));

        for I in Pi'Range loop
            Put (Float'Image (Float (Pi (I))));
            Put (" | ");
        end loop;
        New_Line;

        -- Calculs successifs des poids
        while (Exit_Flag = 0) loop
            Temp := Pi;
            Pi   := Pi * G;
            Iter := Iter + 1;

            -- Vérifier les cas d'arret
            if (Iter >= Max_Iter) then
                Exit_Flag := 1;
            elsif (Norme (Pi - Temp) < Eps) then
                Exit_Flag := 2;
            end if;
            Put (Iter);
            Put (" --> ");
            for I in Pi'Range loop
                Put (Float'Image (Float (Pi (I))));
                Put (" | ");
            end loop;
            New_Line;
        end loop;

        for I in Pi'Range loop
            Put (Float'Image (Float (Pi (I))));
            Put ("|");
        end loop;

        return Pi;

    end Calcul;

end Matrice_Pleine;
