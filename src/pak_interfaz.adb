with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Strings;
with Ada.Strings.Fixed;

package body PAK_INTERFAZ is

   C_ESC : constant Character := Character'Val (27);

   C_ESTILO_FONDO   : constant String := C_ESC & "[40m";
   C_ESTILO_TEXTO   : constant String := C_ESC & "[37;1m";
   C_ESTILO_RESET   : constant String := C_ESC & "[0m";
   C_LIMPIAR        : constant String := C_ESC & "[2J" & C_ESC & "[H";
   C_CURSOR_INICIO  : constant String := C_ESC & "[H";

   procedure P_INICIALIZAR_TERMINAL is
   begin
      Ada.Text_IO.Put (C_ESTILO_FONDO & C_ESTILO_TEXTO);
      Ada.Text_IO.Flush;
   end P_INICIALIZAR_TERMINAL;

   procedure P_RESTAURAR_TERMINAL is
   begin
      Ada.Text_IO.Put (C_ESTILO_RESET);
      Ada.Text_IO.Flush;
   end P_RESTAURAR_TERMINAL;

   procedure P_LIMPIAR_PANTALLA is
   begin
      Ada.Text_IO.Put (C_LIMPIAR & C_ESTILO_FONDO & C_ESTILO_TEXTO);
      Ada.Text_IO.Flush;
   end P_LIMPIAR_PANTALLA;

   procedure P_ESCRIBIR_LINEA (P_TEXTO : String) is
   begin
      Ada.Text_IO.Put_Line (P_TEXTO);
   end P_ESCRIBIR_LINEA;

   procedure P_ESCRIBIR_TITULO (P_TEXTO : String) is
      V_LINEA : String (1 .. 72) := (others => ' ');
   begin
      if P_TEXTO'Length <= 72 then
         V_LINEA (1 .. P_TEXTO'Length) := P_TEXTO;
      end if;
      Ada.Text_IO.Put_Line ("+--" & V_LINEA (1 .. 68) & "--+");
   end P_ESCRIBIR_TITULO;

   procedure P_ESCRIBIR_SEPARADOR (P_ANCHO : Positive := 70) is
      V_LINEA : String (1 .. 80) := (others => '-');
   begin
      if P_ANCHO <= 80 then
         Ada.Text_IO.Put_Line ("|" & V_LINEA (1 .. P_ANCHO) & "|");
      else
         Ada.Text_IO.Put_Line ("|" & V_LINEA (1 .. 70) & "|");
      end if;
   end P_ESCRIBIR_SEPARADOR;

   procedure P_ESCRIBIR_ERROR (P_TEXTO : String) is
   begin
      Ada.Text_IO.Put_Line ("[!] " & P_TEXTO);
   end P_ESCRIBIR_ERROR;

   procedure P_ESCRIBIR_EXITO (P_TEXTO : String) is
   begin
      Ada.Text_IO.Put_Line ("[+] " & P_TEXTO);
   end P_ESCRIBIR_EXITO;

   procedure P_PAUSA is
   begin
      Ada.Text_IO.Put ("Pulse ENTER para continuar...");
      Ada.Text_IO.Flush;
      declare
         V_DESCARTE : String (1 .. 256);
         V_ULTIMO   : Natural;
      begin
         Ada.Text_IO.Get_Line (V_DESCARTE, V_ULTIMO);
      end;
   end P_PAUSA;

   function F_LEER_ENTERO
     (P_MENSAJE : String; P_MIN : Integer; P_MAX : Integer) return Integer
   is
      V_VALOR : Integer;
      V_OK    : Boolean := False;
   begin
      while not V_OK loop
         Ada.Text_IO.Put (P_MENSAJE);
         Ada.Text_IO.Flush;
         begin
            Ada.Integer_Text_IO.Get (V_VALOR);
            Ada.Text_IO.Skip_Line;
            if V_VALOR in P_MIN .. P_MAX then
               V_OK := True;
            else
               P_ESCRIBIR_ERROR
                 ("Valor fuera de rango (" & Integer'Image (P_MIN)
                  & ".." & Integer'Image (P_MAX) & ").");
            end if;
         exception
            when others =>
               Ada.Text_IO.Skip_Line;
               P_ESCRIBIR_ERROR ("Entrada no valida. Repita.");
         end;
      end loop;
      return V_VALOR;
   end F_LEER_ENTERO;

   function F_LEER_OPCION_MENU (P_MAX_OPCION : Positive) return Positive is
   begin
      return Positive (F_LEER_ENTERO ("Opcion> ", 1, Integer (P_MAX_OPCION)));
   end F_LEER_OPCION_MENU;

   procedure P_IMPRIMIR_ENTERO (P_VALOR : Integer) is
   begin
      Ada.Integer_Text_IO.Put (P_VALOR, Width => 0);
   end P_IMPRIMIR_ENTERO;

   procedure P_IMPRIMIR_NATURAL (P_VALOR : Natural) is
   begin
      P_IMPRIMIR_ENTERO (Integer (P_VALOR));
   end P_IMPRIMIR_NATURAL;

   procedure P_DIBUJAR_BARRA_CAPACIDAD
     (P_ETIQUETA : String;
      P_ACTUAL   : Natural;
      P_MAXIMO   : Natural;
      P_ANCHO    : Positive := 24)
   is
      V_LLENOS     : Natural;
      V_PORCENTAJE : Natural;
   begin
      if P_MAXIMO = 0 then
         V_LLENOS     := 0;
         V_PORCENTAJE := 0;
      else
         V_LLENOS := (P_ACTUAL * P_ANCHO) / P_MAXIMO;
         if V_LLENOS > P_ANCHO then
            V_LLENOS := P_ANCHO;
         end if;
         V_PORCENTAJE := (P_ACTUAL * 100) / P_MAXIMO;
         if V_PORCENTAJE > 100 then
            V_PORCENTAJE := 100;
         end if;
      end if;

      Ada.Text_IO.Put ("  ");
      Ada.Text_IO.Put (P_ETIQUETA);
      for V_K in P_ETIQUETA'Length + 1 .. 12 loop
         Ada.Text_IO.Put (" ");
      end loop;
      Ada.Text_IO.Put ("[");
      for V_I in 1 .. P_ANCHO loop
         if V_I <= V_LLENOS then
            Ada.Text_IO.Put ("=");
         else
            Ada.Text_IO.Put ("-");
         end if;
      end loop;
      Ada.Text_IO.Put ("] ");
      P_IMPRIMIR_NATURAL (V_PORCENTAJE);
      Ada.Text_IO.Put_Line ("%");
   end P_DIBUJAR_BARRA_CAPACIDAD;

   procedure P_MOSTRAR_AYUDA_SISTEMA is
   begin
      P_ESCRIBIR_TITULO ("AYUDA S.I.D.E.");
      P_ESCRIBIR_LINEA ("Sistema de Despliegue de Espana (Ada 95)");
      P_ESCRIBIR_LINEA ("Mapa fisico con 8 bases militares reales.");
      P_ESCRIBIR_LINEA ("Gestione efectivos y vehiculos de combate.");
      P_ESCRIBIR_LINEA ("Opciones 7-9: simulaciones automaticas.");
      P_ESCRIBIR_LINEA ("Opcion 12: alertas si ocupacion >= 80%.");
      P_ESCRIBIR_LINEA ("Opcion 13: comparar dos bases.");
      P_ESCRIBIR_LINEA ("Opcion 14: bitacora de operaciones.");
      P_ESCRIBIR_LINEA ("Opcion 0: exporta informe y cierra.");
      P_ESCRIBIR_SEPARADOR (68);
   end P_MOSTRAR_AYUDA_SISTEMA;

end PAK_INTERFAZ;
