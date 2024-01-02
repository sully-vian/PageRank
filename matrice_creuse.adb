<<<<<<< HEAD
with Ada.Text_IO;                 use Ada.Text_IO;
with Ada.Integer_Text_IO;         use Ada.Integer_Text_IO;
with Ada.Float_Text_IO;           use Ada.Float_Text_IO;
with Ada.Strings.Unbounded;       use Ada.Strings.Unbounded;
=======
with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
>>>>>>> 6f1d60265fceaddc722dc57e4a9095780d26566e
with Ada.Unchecked_Deallocation;

package body matrice_creuse is

    -- Instanciation de Text_IO pour lire des entiers
    package Int_IO is new Ada.Text_IO.Integer_IO (Integer);
    use Int_IO;

    ----------------------------------------------------- Fonctions de T_Vecteur_Creux ----------------------------------------------------------------------------------------
    procedure Free is new Ada.Unchecked_Deallocation
       (T_Cellule, T_Vecteur_Creux);

    procedure Initialiser (V : out T_Vecteur_Creux) is
    begin
        V := null;
    end Initialiser;

    procedure Detruire (V : in out T_Vecteur_Creux) is
    begin
        Free (V);
    end Detruire;

    function Est_Nul (V : in T_Vecteur_Creux) return Boolean is
    begin
        return (V = null);
    end Est_Nul;

    function Composante_Recursif
       (V : in T_Vecteur_Creux; Indice : in Integer) return T_Reel
    is
    begin

        if (Est_Nul (V)) then
            return (0.0);

        elsif (Indice > V.Indice) then
            return (0.0);

        elsif Indice = V.Indice then
            return (V.Valeur);

        else
            return (Composante_Recursif (V.Suivant, Indice));

        end if;

    end Composante_Recursif;

<<<<<<< HEAD
    procedure Modifier(V : in out T_Vecteur_Creux; Indice : in Integer; Valeur : in T_Reel) is
      
      V_Temp : T_Vecteur_Creux;
      
      procedure aux(V : in out T_Vecteur_Creux) is
      begin
         if V = null then
            V := new T_Cellule'(Indice,Valeur,null);
         elsif V.all.Indice = Indice then
            V.all.Valeur := Valeur;
         elsif V.all.Indice < Indice then
            aux(V.all.Suivant);
         else
            V_Temp := V;
            V := new T_Cellule'(Indice,Valeur,V_Temp);
         end if;
      end aux;
   begin
      aux(V);
   end Modifier;

	--  procedure Modifier (V : in out T_Vecteur_Creux ;
	--  			       Indice : in Integer ;
    --                   Valeur : in T_Reel ) is
    --      N_cellule : T_Vecteur_Creux;
    --  begin
    --      if Est_Nul(V) then
    --          N_cellule := new T_Cellule;
    --          N_cellule.Indice := Indice;
    --          N_cellule.Valeur := Valeur;
    --          N_cellule.Suivant := Null;
    --          V := N_cellule;

    --      elsif V.all.Suivant.Indice = V.all.Indice then
    --          V.Suivant.Valeur := Valeur;

    --      elsif V.Suivant.Indice < V.Indice then
    --          N_cellule := new T_Cellule;
    --          N_cellule.Indice := Indice;
    --          N_cellule.Valeur := Valeur;
    --          N_cellule.Suivant := V.Suivant;
    --          V.Suivant := N_cellule;

    --      else
    --          Modifier(V.suivant, Indice, Valeur);

    --      end if;


	--  end Modifier;
=======
    procedure Modifier
       (V : in out T_Vecteur_Creux; Indice : in Integer; Valeur : in T_Reel)
    is
        N_cellule : T_Vecteur_Creux;

        function creation_cellule return T_Vecteur_Creux is
            N_cellule : T_Vecteur_Creux;
        begin
            N_cellule         := new T_Cellule;
            N_cellule.Indice  := Indice;
            N_cellule.Valeur  := Valeur;
            N_cellule.Suivant := null;
            return (N_cellule);
        end creation_cellule;

    begin

        if Est_Nul (V) then
            N_cellule := creation_cellule;
            V         := N_cellule;

        elsif V.Indice = Indice then
            V.Valeur := Valeur;

        elsif Est_Nul (V.Suivant) then
            N_cellule := creation_cellule;
            V.Suivant := N_cellule;

        elsif V.Suivant.Indice > Indice and V.Indice < Indice then
            N_cellule         := creation_cellule;
            N_cellule.Suivant := V.Suivant;
            V.Suivant         := N_cellule;

        else
            Modifier (V.Suivant, Indice, Valeur);

        end if;

    end Modifier;
>>>>>>> 6f1d60265fceaddc722dc57e4a9095780d26566e

    ------------------------------------------------------- Fonctions de T_Vecteur ----------------------------------------------------------------------------------------

    --Norme d'un vecteur
    function Norme (V : in T_Vecteur) return T_Reel is
        S : T_Reel := 0.0;
    begin
        for I in V'Range loop
            S := S + (V (I) * V (I));
        end loop;
        return S;
    end Norme;

    --Différence de 2 vecteurs
    function "-" (V1, V2 : in T_Vecteur) return T_Vecteur is
        V3 : T_Vecteur := V1;
    begin
        for I in V1'Range loop
            V3 (I) := V1 (I) - V2 (I);
        end loop;

        return (V3);

    end "-";

    --------------------------------------------------------------- Fonction de T_Matrice_Creuse --------------------------------------------------------------------------------

    -- produit vecteur * matrice
    function produit
       (V : T_Vecteur; M : T_Matrice_Creuse; alpha : T_Reel; N : Integer)
        return T_Vecteur
    is
        U       : T_Vecteur (0 .. N-1);
        S       : T_Reel;
        J       : Integer;
        J_pred  : Integer;
        Courant : T_Vecteur_Creux;
        Vide    : Boolean;
    begin
        for I in 0 .. N-1 loop
            S       := 0.0;
            Courant := M (I);
            Vide    := False;
            J       := 0;
            loop
                J_pred := J;
                J      := Courant.Indice;

                for K in J_pred .. J loop
                    S := S + V (K) * ((1.0 - alpha) / T_Reel (N));
                end loop;

                S       :=
                   S + V (J) * (Courant.Valeur + ((1.0 - alpha) / T_Reel (N)));
                Courant := Courant.Suivant;

                if Est_Nul (Courant.Suivant) then
                    Vide := True;
                end if;
                exit when Vide;
            end loop;
            U (I) := S;
        end loop;
        return (U);
    end produit;

    -- Ajoute x a toutes les cases de A
    procedure affine_creux
       (A : in out T_Matrice_Creuse; x : in T_Reel; b : in T_Reel; N : Integer)
    is
        Courant : T_Vecteur_Creux;
        Vide    : Boolean;
    begin
        for I in 0 .. N-1 loop
            Courant := A (I);
            loop
                Courant.Valeur := x + b * Courant.Valeur;
                Courant        := Courant.Suivant;
                if Est_Nul (Courant) then
                    Vide := True;
                end if;
                exit when Vide;
            end loop;
        end loop;
    end affine_creux;

    procedure Construction_G_creux
       (H : in out T_Matrice_Creuse; Alpha : T_Reel; N : Integer)
    is
        Vide : Boolean;
    begin
        for I in 0 .. N-1 loop
            Vide := True;
            for J in 0 .. N-1 loop
                if Composante_Recursif (H (J), I) /= 0.0 then
                    Vide := False;
                end if;
            end loop;

            if Vide then
                for J in 0 .. N-1 loop
                    Modifier (H (I), J, (1.0 / T_Reel (N)));
                end loop;
            end if;

        end loop;
        affine_creux (H, 0.0, Alpha, N);
    end Construction_G_creux;

    function calcul_pikplus1_creux
       (G : T_Matrice_Creuse; pik : T_Vecteur; Alpha : T_Reel; N : Integer)
        return T_Vecteur
    is
        pikplus1 : T_Vecteur (0 .. N-1);
    begin
        pikplus1 := produit (pik, G, Alpha, N);
        return (pikplus1);
    end calcul_pikplus1_creux;

    procedure Extraire_Arc (Arc : in String; S1, S2 : out Integer) is
        Fin : Integer;
    begin
        -- Lit le premier entier trouvé dans Arc, puis le premier après Fin
        Get (Arc, S1, Fin);
        Get (Arc (Fin + 1 .. Arc'Last), S2, Fin);
    end Extraire_Arc;

    function Extraire
       (Nom_Fichier : in String; N : in Integer) return T_Matrice_Creuse
    is
        Fichier : File_Type;
        Ligne   : Unbounded_String;
<<<<<<< HEAD
        H       : T_Matrice_creuse(1..N);
=======
        H       : T_Matrice_Creuse (0 .. N-1);
>>>>>>> 6f1d60265fceaddc722dc57e4a9095780d26566e
        S1, S2  : Integer;
        Compteur : Integer;
    begin
        Open (File => Fichier, Mode => In_File, Name => Nom_Fichier);
        -- On lit la première ligne sans rien faire avec (on connaît déjà le nombe de noeuds)
        Ligne := To_Unbounded_String (Get_Line (File => Fichier));

        while not End_Of_File (Fichier) loop

            -- Lire la ligne, extraire les sommets de l'arc et stocker l'arc dans H
            Ligne := To_Unbounded_String (Get_Line (File => Fichier));
            Extraire_Arc (To_String (Ligne), S1, S2);
            Modifier(H(S2), S1, 1.0);

        end loop;
        Compteur := 0;
        for I in 1 .. N loop
            for J in 1..N loop
                if Composante_Recursif(H(J), I) /= 0.0 then
                    Compteur := Compteur + 1;
                end if;
            end loop; 
        end loop;

        for I in 1 .. N loop
            for J in 1..N loop
                if Composante_Recursif(H(J), I) /= 0.0 then
                    Modifier(H(J), I, Composante_Recursif(H(j),I)/T_Reel(Compteur));
                end if;
            end loop; 
        end loop;

        Close (Fichier);
        return H;

    end Extraire;

    function Calcul
       (Nom_Fichier : in String; N, Max_Iter : in Integer;
        Alpha, Eps  : in T_Reel) return T_Vecteur
    is
        Exit_Flag : Integer := 0;
        Iter      : Integer := 0;
        G         : T_Matrice_Creuse (0 .. N-1);
        Pi, Temp  : T_Vecteur (0 .. N-1);
    begin

        -- obtention de G
        G := Extraire (Nom_Fichier, N);
        Construction_G_creux (G, Alpha, N);
        Pi := (others => 1.0 / T_Reel (N));

        -- Calculs successifs des poids
        while Exit_Flag = 0 loop
            Temp := Pi;
            Pi   := calcul_pikplus1_creux (G, Pi, Alpha, N);
            Iter := Iter + 1;

            -- Vérifier les cas d'arret
            if Iter > Max_Iter then
                Exit_Flag := 1;
            elsif Norme (Pi - Temp) < Eps then
                Exit_Flag := 2;
            end if;
        end loop;

        return Pi;

    end Calcul;

end matrice_creuse;
