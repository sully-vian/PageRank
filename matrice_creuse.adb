with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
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
        if V /= Null then
            Detruire(V.Suivant);
        end if; 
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

        elsif (Indice < V.Indice) then
            return (0.0);

        elsif Indice = V.Indice then
            return (V.Valeur);

        else
            return (Composante_Recursif (V.Suivant, Indice));

        end if;

    end Composante_Recursif;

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
         Detruire(V_temp);
      end aux;
   begin
      aux(V);
   end Modifier;

    ------------------------------------------------------- Fonctions de T_Vecteur ----------------------------------------------------------------------------------------

    --Norme d'un vecteur
    function NormeDiff (V1,V2 : in T_Vecteur) return T_Reel is
        S : T_Reel := 0.0;
    begin
        for I in V1'Range loop
            S := S + ((V1(I)-V2(I)) * (V1(I)-V2(I)));
        end loop;
        return S;
    end NormeDiff;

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
    procedure produit(V : in out T_Vecteur; M : in T_Matrice_Creuse; alpha : in T_Reel; N : in Integer)
    is
        S       : T_Reel;
        J       : Integer;
        J_pred  : Integer;
        Courant : T_Vecteur_Creux;
        Vide    : Boolean;
        Dump    : constant T_Reel := ((1.0 - alpha) / T_Reel (N));
    begin
        for I in 0 .. N-1 loop
            S       := 0.0;
            Courant := M (I);
            Vide    := False;
            J       := 0;
            
            if Courant /= Null then
                loop

                    J_pred := J;
                    J      := Courant.Indice;
                    
                    if J /= 0 and J_pred = 0 and M(I).Valeur = 0.0 then
                        J_pred := J_pred - 1;
                    end if;

                    for K in (J_pred + 1) .. (J-1) loop
                        
                        S := S + V(K) * Dump;
                    end loop;
                    
                    S :=  S + V(J) * (Courant.Valeur + Dump);

                    
                    if Est_Nul(Courant.Suivant) then
                        Vide := True;
                    else
                        Courant := Courant.Suivant;
                    end if;
                    exit when Vide;
                end loop;
                if J < N-1 then 
                    for K in J+1..(N-1) loop
                        S := S + V(K) * Dump;
                    end loop;

                    
                end if;
            else
                for K in 0..N-1 loop
                    S := S + V(K) * Dump;
                end loop;
            end if;

            V(I) := S; 
        end loop;
        Put("Produit terminé");
    end produit;

    -- Ajoute x a toutes les cases de A
    procedure affine_creux
       (A : in out T_Matrice_Creuse; x : in T_Reel; b : in T_Reel; N : Integer)
    is
        Courant : T_Vecteur_Creux;
    begin
        for I in 0 .. N-1 loop
            Courant := A(I);
            while (Courant /= Null) and then (Courant.Suivant /= Null) loop
                Courant.Valeur := x + b * Courant.Valeur;
                Courant        := Courant.Suivant;
            end loop;
            if courant /= Null then
                Courant.Valeur := x + b * Courant.Valeur;
            end if;
        end loop;
    end affine_creux;

    procedure Construction_G_creux
       (G : in out T_Matrice_Creuse; Alpha : T_Reel; Nom_Fichier : in String; N : Integer)
    is
        Ligne_vide : T_Vecteur(0..N-1);
        Courant : T_Vecteur_Creux;
    begin
        Extraire(G,Nom_Fichier, N);
        Ligne_vide := (others => 1.0);
        for I in 0 .. N-1 loop
            Courant := G(I);
            while (Courant /= Null) loop
                if Courant.Valeur /= 0.0 then
                    Ligne_vide(Courant.Indice) := 0.0;
                end if;
                Courant := Courant.Suivant;
            end loop;
        end loop;

        for I in 0 .. N-1 loop
            Courant := G(I);
            while (Courant /= Null) loop
                if Ligne_vide(Courant.Indice) = 1.0 then
                    Courant.Valeur := (1.0/T_reel(N));
                end if;
                Courant := Courant.Suivant;
            end loop;
        end loop;
        affine_creux (G, 0.0, Alpha, N);
    end Construction_G_creux;

  

    procedure Extraire_Arc (Arc : in String; S1, S2 : out Integer) is
        Fin : Integer;
    begin
        -- Lit le premier entier trouvé dans Arc, puis le premier après Fin
        Get(Arc, S1, Fin);
        Get(Arc (Fin + 1 .. Arc'Last), S2, Fin);
    end Extraire_Arc;

    procedure Extraire
       (G : out T_Matrice_Creuse; Nom_Fichier : in String; N : in Integer)
    is
        Fichier : File_Type;
        Ligne   : Unbounded_String;
        S1, S2  : Integer;
        Par_Ligne : T_Vecteur(0..N-1) := (others => 0.0);
        Courant : T_Vecteur_Creux;
    begin
        Open (File => Fichier, Mode => In_File, Name => Nom_Fichier);
        -- On lit la première ligne sans rien faire avec (on connaît déjà le nombe de noeuds)
        Ligne := To_Unbounded_String (Get_Line (File => Fichier));

        while not End_Of_File (Fichier) loop

            -- Lire la ligne, extraire les sommets de l'arc et stocker l'arc dans H
            Ligne := To_Unbounded_String (Get_Line (File => Fichier));
            Extraire_Arc (To_String (Ligne), S1, S2);
            Modifier(G(S2), S1, 1.0);
            Par_Ligne(S1) := Par_Ligne(S1) + 1.0;

        end loop;
        Put("Cp1");

        for I in 0..N-1 loop
            Courant := G(I);
            while Courant /= Null loop
                Courant.Valeur := Courant.Valeur/Par_ligne(Courant.Indice);
                Courant := Courant.Suivant;
            end loop;
            
        end loop;

        Close (Fichier);

    end Extraire;

    function calcul_creux (Nom_Fichier : in String; N, Max_Iter : in Integer;
        Alpha, Eps  : in T_Reel) return T_Vecteur

    is
        G : T_Matrice_Creuse (0 .. N-1);
    begin
        Construction_G_creux (G, Alpha, Nom_Fichier, N);
        Put("Cp2");
        return(Calcul_creux_aux(G,N,Max_Iter,Alpha,Eps));
    end calcul_creux;


    function Calcul_creux_aux
       (G : in out T_Matrice_Creuse; N, Max_Iter : in Integer;
        Alpha, Eps  : in T_Reel) return T_Vecteur
    is
        Exit_Flag : Integer := 0;
        Iter      : Integer := 0;
        Pi, Temp  : T_Vecteur (0 .. N-1);
    begin
        Put("Cp3");
        Pi := (others => 1.0 / T_Reel(N));

        --Calculs successifs des poids
        while Exit_Flag = 0 loop
            Temp := Pi;
            Put("CpPreProduit");
            produit(Pi, G, Alpha, N);
            Iter := Iter + 1;

        --Vérifier les cas d'arret
            if Iter > Max_Iter then
                Exit_Flag := 1;
            elsif Eps /= 0.0 then
                if NormeDiff(Pi,Temp) < Eps**2 then
                    Exit_Flag := 2;
                end if;
            end if;
        end loop;
        for I in 0..N-1 loop
            Detruire(G(I));
        end loop;
        return Pi;

    end Calcul_creux_aux;

end matrice_creuse;
