procedure Main is

    subtype JSP_Encore is Float;
    package PR_Matrice is new Matrice (T_Reel => JSP_Encore);
    use PR_Matrice;

    -- Calcule puis renvoie S
    -- S est égale à H sauf sur les lignes nulles de H, qui sont remplacées par 
    function Modif_1 (H : in T_Matrice) return T_Matrice is
        S    : T_Matrice;
        Zero : constant T_Vecteur := (1 .. N => 0.0); -- vecteur nul
        L : constant T_Vecteur := (1 .. N => 1 / N); -- vecteur de remplissage
    begin
        for I in 1 .. N loop
            if H (I) = Zero then
                S (I) := L;
            else
                S (I) := H (I);
            end if;
        end loop;
        return S;
    end Modif_1;

    -- Calcule puis Renvoie G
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
    Eps       : constant JSP_Encore := 0.01;
    Alpha     : constant JSP_Encore := 0.85;
    Exit_Flag : Integer             := 0;
    Iter      : Integer             := 0;
    H, S, G   : T_Matrice (1 .. N, 1 .. N);
    Pi, Temp  : T_Vecteur (1 .. N);

begin

    -- obtention de G
    S := Modif_1 (H);
    G := Modif_2 (S);

    -- Calculs successifs des poids
    while Exit_Flag = 0 loop
        Temp := Pi;
        Pi   := Pi * G;

        Iter := Iter + 1;

        -- Vérifier les cas d'arret
        if k > Max_Iter then
            Exit_Flag := 1;
        elsif Norme (Pi - Temp) < Eps then
            Exit_Flag := 2;
        end if;
    end loop;

end Main;
