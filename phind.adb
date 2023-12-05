with Ada.Text_IO; use Ada.Text_IO;
with Ada.Sequential_IO;
with Ada.Float_Text_IO;

procedure PageRank is
    package Float_IO is new Ada.Float_Text_IO (Float);

    -- Define the graph and PageRank data types
    type Node is range 1 .. 1_000; -- Increase the range as needed
    type Graph is array (Node) of Node;
    type PageRank is array (Node) of Float;

    -- Define the damping factor
    Damping_Factor : constant Float := 0.85;

    -- Define the graph and PageRank variables
    Graph_File    : File_Type;
    PageRank_File : File_Type;
    G             : Graph;
    PR            : PageRank;

    -- Define the number of nodes and iterations
    N              : Integer;
    Max_Iterations : constant Integer := 100;

    -- Define the tolerance for convergence
    Tolerance : constant Float := 0.001;

    -- Define the variables for the PageRank algorithm
    Old_PR    : PageRank;
    Diff      : Float;
    Iteration : Integer;

begin
    -- Open the input and output files
    Open (Graph_File, In_File, "graph.txt");
    Open (PageRank_File, Out_File, "pagerank.txt");

    -- Determine the number of nodes by counting the number of lines in the input file
    N := 0;
    while not End_Of_File (Graph_File) loop
        N := N + 1;
        Skip_Line (Graph_File);
    end loop;

    -- Reset the file pointer to the beginning of the file
    Set_Index (Graph_File, 1);

    -- Read the graph from the input file
    for I in 1 .. N loop
        for J in 1 .. N loop
            Float_IO.Get (Graph_File, G (I) (J));
        end loop;
    end loop;

    -- Initialize the PageRank of each node to 1/N
    for I in 1 .. N loop
        PR (I) := 1.0 / N;
    end loop;

    -- Perform the PageRank algorithm
    for Iteration in 1 .. Max_Iterations loop
        -- Copy the old PageRank values
        for I in 1 .. N loop
            Old_PR (I) := PR (I);
        end loop;

        -- Calculate the new PageRank values
        for I in 1 .. N loop
            PR (I) := 0.0;
            for J in 1 .. N loop
                if G (I) (J) = 1 then
                    PR (I) := PR (I) + Damping_Factor * Old_PR (J) / N;
                end if;
            end loop;
        end loop;

        -- Check for convergence
        Diff := 0.0;
        for I in 1 .. N loop
            Diff := Diff + abs (PR (I) - Old_PR (I));
        end loop;
        if Diff < Tolerance then
            exit;
        end if;
    end loop;

    -- Write the PageRank values to the output file
    for I in 1 .. N loop
        Float_IO.Put (PageRank_File, PR (I));
        New_Line (PageRank_File);
    end loop;

    -- Close the input and output files
    Close (Graph_File);
    Close (PageRank_File);
end PageRank;
