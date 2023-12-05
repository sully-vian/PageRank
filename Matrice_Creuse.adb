with Vecteurs_Creux;


package body Matrice_Creuse is


    --Norme d'un vecteur
    function Norme (V : in T_Vecteur) return T_Reel is
            S : T_Reel := 0.0;
        begin
            for I in V'Range loop
                S := S + V (I) * V (I);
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
        end "-";


    -- produit vecteur * matrice
    function "*" (V : T_Vecteur; M : T_Matrice_Creuse) return T_Vecteur is
        U : T_Vecteur;
        S : Float;
        J : int;
        Courant : T_Vecteur_Creux;
        Vide : bool;
    begin
        for I in 1 .. N loop
            S := 0;
            Courant := M(I);
            Vide := False;
            loop
                J := Courant.Indice;
                S := S + V(J) * Courant.Valeur;
                Courant := Courant.Suivant;
                if Est_Nul(Courant) then
                    Vide := True;
                end if;
            exit when Vide;  
            end loop;
            U(I) := S;
        end loop;
        return(U);
    end "*";

    
    -- Ajoute x a toutes les cases de A
    procedure plusfois (A : in out T_Matrice_Creuse; x : in T_Reel; a : in T_Reel) is
        J : int;
        Courant : T_Vecteur_Creux;
        Vide : bool;
    begin
        for I in 1..N loop
            loop
                J := Courant.Indice;
                Courant.Valeur :=  x + a*Courant.Valeur;
                Courant := Courant.Suivant;
                if Est_Nul(Courant) then
                    Vide := True;
                end if;
            exit when Vide; 
            end loop;
        end loop;
    end "+";



end Matrice_Creuse;