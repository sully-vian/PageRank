-- Défintion de structure de donnée matrice

package Matrice is

    type T_Taille is array (1 .. 2) of Integer;
    type T_Matrice is array (Integer range <>, Integer range <>) of Float;

    -- renvoie un couple d'entiers
    function Taille (A : in T_Matrice) return T_Taille;

    -- renvoie la somme terme à terme de A et B
    function "+" (A, B : in T_Matrice) return T_Matrice with
       Pre => Taille (A) = Taille (B);

    -- renvoie le produit matriciel de A et B
    function "*" (A, B : in T_Matrice) return T_Matrice with
       Pre  => Taille (A) (2) = Taille (B) (1);

    -- renvoie le produit de la matrice A par le scalaire x à droite
    function "*" (A : in T_Matrice; x : in Float) return T_Matrice;

    -- renvoie le produit de la matrice A par le scalaire x à gauche
    function "*" (x : in Float; A : in T_Matrice) return T_Matrice;

    -- renvoie la transposée de A
    function Transpose (A : in T_Matrice) return T_Matrice with
       Post =>
        Taille (A) (1) = Taille (Transpose'Result) (2) and
        Taille (A) (2) = Taille (Transpose'Result) (1);

    -- affiche la matrice A
    procedure Afficher (A : in T_Matrice);

private

end Matrice;
