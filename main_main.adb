with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Command_Line;      use Ada.Command_Line;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

procedure Main_Main is -- et pas Pied_Pied

    type T_Args is record
        A, E : T_Arg_Float;
        K    : T_Arg_Integer;
        P, C : T_Arg_None;
        R    : T_Arg_String;
    end record;

    type T_Arg_Float is record
        Fourni : Boolean;
        Val    : Float;
    end record;

    type T_Arg_Integer is record
        Fourni : Boolean;
        Val    : Integer;
    end record;

    type T_Arg_None is record
        Fourni : Boolean;
    end record;

    type T_Arg_String is record
        Fourni : Boolean;
        Val    : Unbounded_String;
    end record;

    Args : T_Args;

    -- fonction qui récupère les Arguments et les stocke
    procedure Get_Args (Args : out T_Args) is
    begin
        for Arg in Argument'Range loop

            case Arg (1 .. 2) is
                when "-A" =>
                    Args.A.Fourni := True;
                    Args.A.Val    := Arg (1 .. Arg'Last);
                when "-K" =>
                    Args.K.Fourni := True;
                    Args.K.Val    := Arg (1 .. Arg'Last);
                when "-E" =>
                    Args.E.Fourni := True;
                    Args.E.Val    := Arg (1 .. Arg'Last);
                when "-P" =>
                    Args.P.Fourni := True;
                    Args.P.Val    := Arg (1 .. Arg'Last);
                when "-C" =>
                    Args.C.Fourni := True;
                    Args.C.Val    := Arg (1 .. Arg'Last);
                when "-R" =>
                    Args.R.Fourni := True;
                    Args.R.Val    := Arg (1 .. Arg'Last);
            end case;

        end loop;
    end Get_Args;

    -- Nom du fichier est dernier des arguments
    Nom_Fichier_Entree : constant Unbounded_String :=
       Argument (Argument_Count);
    Fichier            : File_Type;

    procedure Afficher_Usage is
    begin
        null; -- TODO
    end Afficher_Usage;

begin

    if Argument_Count < 1 then
        Afficher_Usage;
    else

        Get_Args (Args);

        -- * Extraction des données du fichier .net

        Open (Fichier, Mode => In_File, Name => Nom_Fichier_Entree);

        while not End_Of_File (Fichier) loop
            null; -- TODO lire et récupérer les données de chaque ligne
        end loop;

        Close (Fichier);

        -- * Calcul du PageRank

        -------------------------------------------------
        -- TODO Tout le tintouin et calcul du PageRank --
        -------------------------------------------------

        Open (Fichier, Mode => Out_File, "Nom_Sortie.pr");

        ------------------------------------------
        -- TODO Écrire le classement des noeuds --
        ------------------------------------------

        Close (Fichier);

        Open (Fichier, Mode => Out_File, "Nom_Sortie.prw");

        ------------------------------------------
        -- TODO Écrire le classement des noeuds --
        ------------------------------------------

        Close (Fichier);

    end if;

end Main_Main;
