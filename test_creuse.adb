with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Unchecked_Deallocation;
with Matrice_Creuse;



procedure Test_Creuse is
    -- instanciation de Matrice_Pleine
    package Float_Matrice_Creuse is new Matrice_Creuse (Float);
    use Float_Matrice_Creuse;

    package Float_IO is new Ada.Text_IO.Float_IO (Float);
    use Float_IO;

    package Int_IO is new Ada.Text_IO.Integer_IO (Integer);
    use Int_IO;

Vc : T_Vecteur_Creux;
V : T_Vecteur(0..1) := (1.0,1.0);
Courant : T_Vecteur_Creux;
M : T_Matrice_Creuse(0..1);
begin

Initialiser(M(0));
Initialiser(M(1));
Modifier(M(0),1,2.0);
Modifier(M(1),0,2.0);
V := produit(V, M, 0.0, 2);
for I in 0..1 loop
    Put(V(I));
end loop;


end Test_Creuse;