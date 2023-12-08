
generic
        type T_Reel is digits <>;


package Matrice_Creuse is

    ------------------------------------------------------------------------- DEFINITION DES TYPES------------------------------------------------

    type T_Cellule;

	type T_Vecteur_Creux is access T_Cellule;

	type T_Cellule is
		record
			Indice : Integer;
			Valeur : T_Reel;
			Suivant : T_Vecteur_Creux;
		end record;

        

    type T_Matrice_Creuse is array (Integer range <>) of T_Vecteur_Creux;
    type T_Vecteur is array (Integer range <>) of T_Reel;


    ---------------------------------------------------------FONCTIONS DE T_Vecteur_Creux----------------------------------------------------------------


	-- Initialiser un vecteur creux.  Il est nul.
	procedure Initialiser (V : out T_Vecteur_Creux) with
            Post => Est_Nul (V);



	-- Détruire le vecteur V.
	procedure Detruire (V: in out T_Vecteur_Creux);


	-- Est-ce que le vecteur V est nul ?
	function Est_Nul (V : in T_Vecteur_Creux) return Boolean;

    procedure Modifier (V : in out T_Vecteur_Creux ;
				       Indice : in Integer ;
					   Valeur : in T_Reel ) with
		pre => Indice >= 1,
		post => Composante_Recursif (V, Indice) = Valeur;


    -- Récupérer la composante (valeur) du vecteur V à l'indice Indice.
	function Composante_Recursif (V : in T_Vecteur_Creux ; Indice : in Integer) return T_Reel
		with Pre => Indice >= 1;



    --------------------------------------------------------------FONCTION DE T_Vecteur ET T_Matrice_Creuse------------------------------------------
    
    function Norme (V : in T_Vecteur) return T_Reel;
    
    function "-" (V1, V2 : in T_Vecteur) return T_Vecteur;

    function produit (V : T_Vecteur; M : T_Matrice_Creuse; Alpha : T_Reel; N : Integer) return T_Vecteur;

    procedure affine_creux (A : in out T_Matrice_Creuse; x : in T_Reel; b : in T_Reel; N : Integer);

    procedure Construction_G_creux(H : in out T_Matrice_Creuse; Alpha : T_Reel; N : Integer);

    function calcul_pikplus1_creux(G : T_Matrice_Creuse; pik : T_Vecteur; Alpha : T_Reel; N : Integer) return T_Vecteur;

	procedure Extraire_Arc (Arc : in String; S1, S2 : out Integer);

	function Extraire (Nom_Fichier : in String; N : in Integer) return T_Matrice_Creuse;
	
    function Calcul_creux (Nom_Fichier : in String; N, Max_Iter : in Integer; Alpha, Eps  : in T_Reel) return T_Vecteur;


end Matrice_Creuse;

