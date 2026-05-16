with Ada.Text_IO;
with PAK_INTERFAZ;

package body PAK_BITACORA is

   type T_LINEA is record
      TEXTO : String (1 .. 120);
      LONG  : Natural;
   end record;

   type T_BUFFER is array (1 .. C_MAX_LINEAS_MOSTRAR) of T_LINEA;

   procedure P_ANADIR_LINEA (P_BUFFER : in out T_BUFFER; P_TEXTO : String) is
   begin
      for V_I in reverse 2 .. P_BUFFER'Last loop
         P_BUFFER (V_I) := P_BUFFER (V_I - 1);
      end loop;
      P_BUFFER (1).LONG := Natural'Min (P_TEXTO'Length, 120);
      P_BUFFER (1).TEXTO := (others => ' ');
      if P_BUFFER (1).LONG > 0 then
         P_BUFFER (1).TEXTO (1 .. P_BUFFER (1).LONG) :=
           P_TEXTO (P_TEXTO'First .. P_TEXTO'First + P_BUFFER (1).LONG - 1);
      end if;
   end P_ANADIR_LINEA;

   procedure P_REGISTRAR_EVENTO (P_TEXTO : String) is
      V_ARCHIVO : Ada.Text_IO.File_Type;
   begin
      begin
         Ada.Text_IO.Open (V_ARCHIVO, Ada.Text_IO.Append_File, C_ARCHIVO_BITACORA);
      exception
         when Ada.Text_IO.Name_Error =>
            Ada.Text_IO.Create (V_ARCHIVO, Ada.Text_IO.Out_File, C_ARCHIVO_BITACORA);
      end;
      Ada.Text_IO.Put_Line (V_ARCHIVO, "> " & P_TEXTO);
      Ada.Text_IO.Close (V_ARCHIVO);
   exception
      when others =>
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("No se pudo registrar en bitacora.");
   end P_REGISTRAR_EVENTO;

   procedure P_MOSTRAR_ULTIMOS_EVENTOS is
      V_ARCHIVO : Ada.Text_IO.File_Type;
      V_LINEA   : String (1 .. 256);
      V_ULTIMO  : Natural;
      V_BUFFER  : T_BUFFER := (others => (TEXTO => (others => ' '), LONG => 0));
      V_TOTAL   : Natural := 0;
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("BITACORA DE OPERACIONES");
      begin
         Ada.Text_IO.Open (V_ARCHIVO, Ada.Text_IO.In_File, C_ARCHIVO_BITACORA);
      exception
         when Ada.Text_IO.Name_Error =>
            PAK_INTERFAZ.P_ESCRIBIR_LINEA ("(Sin operaciones registradas aun)");
            return;
      end;

      while not Ada.Text_IO.End_Of_File (V_ARCHIVO) loop
         Ada.Text_IO.Get_Line (V_ARCHIVO, V_LINEA, V_ULTIMO);
         if V_ULTIMO > 0 then
            P_ANADIR_LINEA (V_BUFFER, V_LINEA (1 .. V_ULTIMO));
            if V_TOTAL < C_MAX_LINEAS_MOSTRAR then
               V_TOTAL := V_TOTAL + 1;
            end if;
         end if;
      end loop;
      Ada.Text_IO.Close (V_ARCHIVO);

      if V_TOTAL = 0 then
         PAK_INTERFAZ.P_ESCRIBIR_LINEA ("(Bitacora vacia)");
      else
         for V_I in 1 .. V_TOTAL loop
            Ada.Text_IO.Put_Line (V_BUFFER (V_I).TEXTO (1 .. V_BUFFER (V_I).LONG));
         end loop;
      end if;
   end P_MOSTRAR_ULTIMOS_EVENTOS;

   procedure P_LIMPIAR_BITACORA is
      V_ARCHIVO : Ada.Text_IO.File_Type;
   begin
      Ada.Text_IO.Create (V_ARCHIVO, Ada.Text_IO.Out_File, C_ARCHIVO_BITACORA);
      Ada.Text_IO.Close (V_ARCHIVO);
      PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Bitacora vaciada.");
   exception
      when others =>
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("No se pudo limpiar la bitacora.");
   end P_LIMPIAR_BITACORA;

end PAK_BITACORA;
