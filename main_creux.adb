with Vecteurs_Creux;


package body Main_creux is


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
    end "*";

    --Produit réel matrice
    function "*" (X : Float; M : T_Matrice) return T_Matrice is
            P : T_Matrice;
            J : int;
            Courant : T_Vecteur_Creux;
            Vide : bool;

        begin
            for I in 1 .. N loop
                for J in 1 .. N loop
                    P (I, J) := X * M (I, J);
                end loop;
            end loop;
        end "*";

end Vecteurs_Creux;