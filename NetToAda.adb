with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Matrices;    use Matrices;

procedure NetToAda is

    Graphe : T_Matrice;

begin
    Ada.Text_IO.Open (File, Mode => Ada.Text_IO.In_File, Name => "file.pr");

    while not Ada.Text_IO.End_Of_File (File) loop
        null;
    end loop;

end NetToAda;
