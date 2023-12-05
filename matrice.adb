with Ada.Text_IO;        use Ada.Text_IO;
with Matrice_Exceptions; use Matrice_Exceptions;

package body Matrice is

    function Taille (A : in T_Matrice) return T_Taille is
        Taille : T_Taille;
    begin
        Taille (1) := A'Length (1);
        Taille (2) := A'Length (2);
        return Taille;
    end Taille;

    function "+" (A, B : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        if (Taille (A) /= Taille (B)) then
            raise PALABONTAIL;
        end if;

        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (I, J) := A (I, J) + B (I, J);
            end loop;
        end loop;
        return C;
    exception
        when PALABONTAIL =>
            Put ("PALABONTAIL !");
    end "+";

    function "*" (A, B : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
        S : Float;
    begin
        if (Taille (A) (2) /= Taille (B) (1)) then
            raise PALABONTAIL;
        end if;
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                S := 0.0;
                for K in A'Range (2) loop
                    S := S + A (I, K) * B (K, J);
                end loop;
                C (I, J) := S;
            end loop;
        end loop;
        return C;
    end "*";

    function "*" (A : in T_Matrice; x : in Float) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (I, J) := A (I, J) * x;
            end loop;
        end loop;
        return C;
    end "*";

    function "*" (x : in Float; A : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (I, J) := A (I, J) * x;
            end loop;
        end loop;
        return C;
    end "*";

    function Transpose (A : in T_Matrice) return T_Matrice is
        C : T_Matrice (A'Range (1), A'Range (2));
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                C (J, I) := A (I, J);
            end loop;
        end loop;
        return C;
    end Transpose;

    procedure Afficher (A : in T_Matrice) is
    begin
        for I in A'Range (1) loop
            for J in A'Range (2) loop
                Put (Float'Image (A (I, J)));
            end loop;
            New_Line;
        end loop;
    end Afficher;

end Matrice;
