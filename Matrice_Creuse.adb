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
    function "*" (V : T_Vecteur; M : T_Matrice_Creuse; alpha : T_Reel) return T_Vecteur is
        U : T_Vecteur;
        S : Float;
        J : int;
        J_pred : int;
        Courant : T_Vecteur_Creux;
        Vide : bool;
    begin
        for I in 1 .. N loop
            S := 0;
            Courant := M(I);
            Vide := False;
            loop
                J_pred := J;
                J := Courant.Indice;

                for K in J_pred..J loop
                    S := S + V(K) * ((1 - alpha)/N);
                end loop;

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
    procedure affine_creux (A : in out T_Matrice_Creuse; x : in T_Reel; a : in T_Reel) is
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
    end affine;



    procedure Construction_G_creux(H : in T_Matrice_Creuse) is
        Courant : T_Vecteur_Creux;
        Vide : bool;
    begin
        for I in 1 .. N loop
            Vide := True;
            for J in 1..N loop
                if Composante_Recursif(H(I), J) /= 0 then
                    Vide := False;
                end if;
            end loop;

            if Vide then 
                for J in 1..N loop
                    Modifier (H(I), J, (1/N));
                end loop;
            end if;

            
        end loop;
        affine(S,0,alpha);
    end "*";


    function calcul_pikplus1_creux(G : T_Matrice_Creuse; pik : T_Vecteur) is
        pikplus1 : T_Vecteur;
    begin
        pikplus1 := pik * G;
        return(pikplus1);
    end calcul_pik_creux;





end Matrice_Creuse;