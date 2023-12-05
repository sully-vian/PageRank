with T_Matrice; use T_Matrice;

procedure Main is

    type T_Matrice is array (1 .. N, 1 .. N) of Float;
    type T_Vecteur is array (1 .. N) of Float;

    -- produit vecteur * matrice
    function "*" (V : T_Vecteur; M : T_Matrice) return T_Vecteur is
        U : T_Vecteur;
        S : Float;
    begin
        for I in 1 .. N loop
            S := 0;
            for J in 1 .. N loop
                S := S + V (J) + M (I, J);
            end loop;
            U (I) := S;
        end loop;
    end "*";

    -- produit scalaire * matrice
    function "*" (X : Float; M : T_Matrice) return T_Matrice is
        P : T_Matrice;
    begin
        for I in 1 .. N loop
            for J in 1 .. N loop
                P (I, J) := X * M (I, J);
            end loop;
        end loop;
    end "*";

    -- renvoie la norme d'un vecteur
    function Difference (V1, V2 : in T_Vecteur) return Float is
        S : Float := 0.0;
    begin
        for I in 1 .. N loop
            S := S + (V1 (I) - V2 (I))**2;
        end loop;
        return S;
    end Difference;

    -- renvoie S
    function Modif_1 (H : in T_Matrice) return T_Matrice is
        S    : T_Matrice;
        Zero : constant T_Vecteur := (1 .. N => 0.0);
        L    : constant T_Vecteur := (1 .. N => 1 / N);
    begin
        for I in 1 .. N loop
            if H (I) = Zero then
                S (I) := L;
            else
                S (I) := H (I);
            end if;
        end loop;
    end Modif_1;

    -- renvoie G
    function Modif_2 (S : in T_Matrice) return T_Matrice is
        G, E : T_Matrice;
    begin
        -- E est une matrice de 1
        E := (others => (others => 1.0));

        -- Calcul de G
        G := Alpha * S + (1 - Alpha) / N * E;

        return G;
    end Modif_2;

    N         : constant Integer;
    Eps       : constant Float := 0.01;
    Alpha     : constant Float := 0.85;
    Exit_Flag : Integer        := 0;
    K         : Integer        := 0;
    H, S, G   : T_Matrice;
    Pi, Temp  : T_Vecteur;

begin

    -- obtention de G
    S := Modif_1 (H);
    G := Modif_2 (S);

    -- Calculs successifs des poids
    while Exit_Flag = 0 loop
        Temp := Pi;
        Pi   := Pi * G;

        K := K + 1;

        -- Vérifier les cas d'arret
        if k > Max_Iter then
            Exit_Flag := 1;
        elsif Difference (Pi, Temp) < Eps then
            Exit_Flag := 2;
        end if;
    end loop;

end Main;
