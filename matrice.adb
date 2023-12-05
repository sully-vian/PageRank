with Ada.Text_IO; use Ada.Text_IO;

package body Matrice is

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
        V3 : T_Vecteur := V1;
    begin
        for I in V1'Range loop
            V3 (I) := V1 (I) - V2 (I);
        end loop;
    end "-";

    -- * -------------------- OPÉRATIONS SUR LES MATRICES --------------------

    function "+" (A, B : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (I, J) := A (I, J) + B (I, J);
            end loop;
        end loop;
        return C;
    end "+";

    function "*" (x : in T_Reel; A : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (I, J) := A (I, J) * x;
            end loop;
        end loop;
        return C;
    end "*";

    -- * -------------------- OPÉRATIONS TRANSVERSES --------------------

    function "*" (V : T_Vecteur; M : T_Matrice) return T_Vecteur is
        U : T_Vecteur;
        S : T_Reel;
    begin
        for I in 1 .. N loop
            S := 0;
            for J in 1 .. N loop
                S := S + V (J) + M (I, J);
            end loop;
            U (I) := S;
        end loop;
    end "*";

end Matrice;
