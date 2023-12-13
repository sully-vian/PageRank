with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Float_Text_IO;   use Ada.Float_Text_IO;
with Ada.Unchecked_Deallocation;

package body vecteur_creux is

    procedure Free is new Ada.Unchecked_Deallocation
       (T_Cellule, T_Vecteur_Creux);

    procedure Initialiser (V : out T_Vecteur_Creux) is
    begin
        V := null;
    end Initialiser;

    procedure Detruire (V : in out T_Vecteur_Creux) is
    begin
        Free (V);
    end Detruire;

    function Est_Nul (V : in T_Vecteur_Creux) return Boolean is
    begin
        return (V = null);
    end Est_Nul;

    function Composante_Recursif
       (V : in T_Vecteur_Creux; Indice : in Integer) return T_Reel
    is
    begin

        if (Est_Nul (V)) then
            return (0.0);

        elsif (Indice > V.Indice) then
            return (0.0);

        elsif Indice = V.Indice then
            return (V.Valeur);

        else
            return (Composante_Recursif (V.Suivant, Indice));

        end if;

    end Composante_Recursif;

    procedure Modifier
       (V : in out T_Vecteur_Creux; Indice : in Integer; Valeur : in T_Reel)
    is
        N_cellule : T_Vecteur_Creux;
    begin
        if Est_Nul (V) then
            N_cellule         := new T_Cellule;
            N_cellule.Indice  := Indice;
            N_cellule.Valeur  := Valeur;
            N_cellule.Suivant := null;
            V                 := N_cellule;

        elsif V.all.Suivant.Indice = V.all.Indice then
            V.Suivant.Valeur := Valeur;

        elsif V.Suivant.Indice < V.Indice then
            N_cellule         := new T_Cellule;
            N_cellule.Indice  := Indice;
            N_cellule.Valeur  := Valeur;
            N_cellule.Suivant := V.Suivant;
            V.Suivant         := N_cellule;

        else
            Modifier (V.suivant, Indice, Valeur);

        end if;

    end Modifier;

    function Sont_Egaux_Recursif (V1, V2 : in T_Vecteur_Creux) return Boolean
    is
    begin

        if Est_Nul (V1) and Est_Nul (V2) then
            return (True);

        elsif (Est_Nul (V1) and not (Est_Nul (V2))) or
           (Est_Nul (V2) and not (Est_Nul (V1)))
        then
            return (False);

        elsif V1.Valeur = V2.Valeur and V1.Indice = V2.Indice then
            return (Sont_Egaux_Recursif (V1.Suivant, V2.Suivant));

        else
            return (False);

        end if;

    end Sont_Egaux_Recursif;

    function Sont_Egaux_Iteratif (V1, V2 : in T_Vecteur_Creux) return Boolean
    is
    begin
        return False;   -- TODO : à changer
    end Sont_Egaux_Iteratif;

    procedure Additionner
       (V1 : in out T_Vecteur_Creux; V2 : in T_Vecteur_Creux)
    is
    begin
        null;   -- TODO : à changer
    end Additionner;

    function Norme2 (V : in T_Vecteur_Creux) return Float is
    begin
        return 0.0;     -- TODO : à changer
    end Norme2;

    function Produit_Scalaire (V1, V2 : in T_Vecteur_Creux) return Float is
    begin
        return 0.0;     -- TODO : à changer
    end Produit_Scalaire;

    procedure Afficher (V : T_Vecteur_Creux) is
    begin
        if V = null then
            Put ("--E");
        else
            -- Afficher la composante V.all
            Put ("-->[ ");
            Put (V.all.Indice, 0);
            Put (" | ");
            Put (V.all.Valeur, Fore => 0, Aft => 1, Exp => 0);
            Put (" ]");

            -- Afficher les autres composantes
            Afficher (V.all.Suivant);
        end if;
    end Afficher;

    function Nombre_Composantes_Non_Nulles
       (V : in T_Vecteur_Creux) return Integer
    is
    begin
        if V = null then
            return 0;
        else
            return 1 + Nombre_Composantes_Non_Nulles (V.all.Suivant);
        end if;
    end Nombre_Composantes_Non_Nulles;

end vecteur_creux;
