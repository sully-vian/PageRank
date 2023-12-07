with Ada.Text_IO;
with Ada.Command_Line;

procedure Test_Arg is
    package IO renames Ada.Text_IO;
    package CLI renames Ada.Command_Line;
begin
    for I in 1 .. CLI.Argument_Count loop
        IO.Put_Line
           ("Argument " & Integer'Image (I) & ": [" & CLI.Argument (I) & "]");
    end loop;
end Test_Arg;
