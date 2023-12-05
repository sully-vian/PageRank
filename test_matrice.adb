with Ada.Text_IO;        use Ada.Text_IO;
with Matrice_Exceptions; use Matrice_Exceptions;

with Matrice; use Matrice;

procedure Test_Matrice is

    M : T_Matrice (1 .. 4, 1 .. 4) := (others => (others => 0.0));

    N : T_Matrice (1 .. 4, 1 .. 4);

begin

    N := Transpose (M);

    Put_Line ("M :");
    Afficher (M);
    Put_Line ("N :");
    Afficher (N);

    Put ("lalala");

end Test_Matrice;
