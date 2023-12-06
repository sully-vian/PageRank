with Vecteurs_Creux;

generic
        type T_Reel is digits <>;


package Matrice_Creuse is

    

    type T_Matrice_Creuse is array (1..N) of T_Vecteur_Creux;
    type T_Vecteur is array (1 .. N) of Float;

    
    function Norme (V : in T_Vecteur) return T_Reel;
    
    function "-" (V1, V2 : in T_Vecteur) return T_Vecteur;

    function "*" (V : T_Vecteur; M : T_Matrice_Creuse) return T_Vecteur;

    procedure affine_creux (A : in out T_Matrice_Creuse; x : in Float; a : in float);

    procedure Construction_G_creux(H : in T_Matrice_Creuse);

    function calcul_pikplus1_creux(G : T_Matrice_Creuse; pik : T_Vecteur);
end Matrice_Creuse;

