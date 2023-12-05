-- Défintion de structures de données vecteur et matrice pleins et les opérations utiles au calcul du PageRank

generic

    type T_Reel is digits <>;

package Matrice is

    -- * -------------------- DÉFINITION DES TYPES --------------------

    type T_Vecteur is array (Integer range <>) of T_Reel;
    type T_Matrice is array (Integer range <>, Integer range <>) of T_Reel;

    -- * -------------------- OPÉRATIONS SUR LES VECTEURS --------------------

    -- norme d'un vecteur
    function Norme (V : in T_Vecteur) return T_Reel;

    -- différence vecteur - vecteur
    function "-" (V1, V2 : in T_Vecteur) return T_Vecteur;

    -- * -------------------- OPÉRATIONS SUR LES MATRICES --------------------

    -- somme matrice + matrice
    function "+" (A, B : in T_Matrice) return T_Matrice;

    -- produit scalaire * matrice
    function "*" (x : in T_Reel; A : in T_Matrice) return T_Matrice;

    -- * -------------------- OPÉRATIONS TRANSVERSES --------------------

    -- produit vecteur * matrice
    function "*" (V : in T_Vecteur; M : in T_Matrice) return T_Vecteur;

private

end Matrice;
