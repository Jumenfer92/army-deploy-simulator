with Ada.Text_IO;
with Ada.Integer_Text_IO;
with PAK_INTERFAZ;

package body PAK_MAPA is

   type T_MATRIZ_MAPA is array (1 .. C_FILAS_MAPA, 1 .. C_COLUMNAS_MAPA) of Character;

   function F_CREAR_MAPA_VACIO return T_MATRIZ_MAPA is
      V_MAPA : T_MATRIZ_MAPA := (others => (others => ' '));
   begin
      return V_MAPA;
   end F_CREAR_MAPA_VACIO;

   procedure P_APLICAR_SILUETA_ESPANA (P_MAPA : in out T_MATRIZ_MAPA) is
      type T_FILA_TEXTO is array (1 .. C_COLUMNAS_MAPA) of Character;

      function F_FILA (P_TEXTO : String) return T_FILA_TEXTO is
         V_RESULT : T_FILA_TEXTO := (others => ' ');
      begin
         for V_I in 1 .. Natural'Min (P_TEXTO'Length, C_COLUMNAS_MAPA) loop
            V_RESULT (V_I) := P_TEXTO (P_TEXTO'First + V_I - 1);
         end loop;
         return V_RESULT;
      end F_FILA;

      type T_SILUETA is array (1 .. C_FILAS_MAPA) of T_FILA_TEXTO;

      V_SILUETA : constant T_SILUETA :=
        (F_FILA ("                         #######                          "),
         F_FILA ("                    #################                       "),
         F_FILA ("                 ########################                   "),
         F_FILA ("               #############################                "),
         F_FILA ("              #################################             "),
         F_FILA ("             ###################################            "),
         F_FILA ("            #####################################           "),
         F_FILA ("            #####################################           "),
         F_FILA ("             ###################################            "),
         F_FILA ("              #################################             "),
         F_FILA ("               ###############################              "),
         F_FILA ("                 ########################                   "),
         F_FILA ("                   ####################                     "),
         F_FILA ("                     ##############                         "),
         F_FILA ("                       ##########                           "),
         F_FILA ("                         ######                             "),
         F_FILA ("                           ##                               "),
         F_FILA ("                                                            "),
         F_FILA ("                                                            "),
         F_FILA ("                                                            "),
         F_FILA ("                                                            "),
         F_FILA ("                                                            "));
   begin
      for V_F in 1 .. C_FILAS_MAPA loop
         for V_C in 1 .. C_COLUMNAS_MAPA loop
            if V_SILUETA (V_F) (V_C) = '#' then
               P_MAPA (V_F, V_C) := '#';
            end if;
         end loop;
      end loop;
   end P_APLICAR_SILUETA_ESPANA;

   procedure P_COLOCAR_BASE
     (P_MAPA : in out T_MATRIZ_MAPA;
      P_BASE : T_BASE_MILITAR)
   is
      V_MARCADOR : Character;
   begin
      if P_BASE.FILA in 1 .. C_FILAS_MAPA
        and then P_BASE.COLUMNA in 1 .. C_COLUMNAS_MAPA
        and then P_BASE.ID <= 9
      then
         V_MARCADOR :=
           Character'Val (Character'Pos ('0') + P_BASE.ID);
         if P_MAPA (P_BASE.FILA, P_BASE.COLUMNA) = '#' then
            P_MAPA (P_BASE.FILA, P_BASE.COLUMNA) := V_MARCADOR;
         else
            P_MAPA (P_BASE.FILA, P_BASE.COLUMNA) := '*';
         end if;
      end if;
   end P_COLOCAR_BASE;

   procedure P_IMPRIMIR_MAPA (P_MAPA : T_MATRIZ_MAPA) is
   begin
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
      for V_F in 1 .. C_FILAS_MAPA loop
         Ada.Text_IO.Put ("|");
         for V_C in 1 .. C_COLUMNAS_MAPA loop
            Ada.Text_IO.Put (P_MAPA (V_F, V_C));
         end loop;
         Ada.Text_IO.Put_Line ("|");
      end loop;
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
   end P_IMPRIMIR_MAPA;

   procedure P_DIBUJAR_MAPA_ESPANA (P_BASES : T_VECTOR_BASES) is
      V_MAPA : T_MATRIZ_MAPA := F_CREAR_MAPA_VACIO;
   begin
      P_APLICAR_SILUETA_ESPANA (V_MAPA);
      for V_I in P_BASES'Range loop
         P_COLOCAR_BASE (V_MAPA, P_BASES (V_I));
      end loop;
      P_IMPRIMIR_MAPA (V_MAPA);
   end P_DIBUJAR_MAPA_ESPANA;

   procedure P_DIBUJAR_LEYENDA is
   begin
      Ada.Text_IO.Put_Line ("LEYENDA:");
      Ada.Text_IO.Put_Line ("  #  = Territorio espanol (mapa fisico simplificado)");
      Ada.Text_IO.Put_Line ("  N  = Base militar N (digito 1-8, ver listado)");
      Ada.Text_IO.Put_Line ("  Oceano Atlantico (O) a la izquierda, Mediterraneo (E) a la derecha");
   end P_DIBUJAR_LEYENDA;

end PAK_MAPA;
