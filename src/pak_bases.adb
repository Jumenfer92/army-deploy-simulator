with Ada.Text_IO;
with Ada.Integer_Text_IO;
with PAK_INTERFAZ;
with PAK_BITACORA;

package body PAK_BASES is

   procedure P_COPIAR_NOMBRE
     (P_DESTINO : out T_NOMBRE_BASE;
      P_LONGITUD: out Natural;
      P_ORIGEN  : String)
   is
   begin
      P_LONGITUD := Natural'Min (P_ORIGEN'Length, C_MAX_NOMBRE_BASE);
      P_DESTINO  := (others => ' ');
      if P_LONGITUD > 0 then
         P_DESTINO (1 .. P_LONGITUD) := P_ORIGEN (P_ORIGEN'First .. P_ORIGEN'First + P_LONGITUD - 1);
      end if;
   end P_COPIAR_NOMBRE;

   procedure P_INICIALIZAR_BASES (P_BASES : out T_VECTOR_BASES) is
      procedure P_CARGAR_BASE
        (P_INDICE : Positive;
         P_NOMBRE : String;
         P_FILA   : Positive;
         P_COL    : Positive)
      is
      begin
         P_BASES (P_INDICE).ID              := P_INDICE;
         P_COPIAR_NOMBRE
           (P_BASES (P_INDICE).NOMBRE,
            P_BASES (P_INDICE).LONGITUD_NOMBRE,
            P_NOMBRE);
         P_BASES (P_INDICE).FILA            := P_FILA;
         P_BASES (P_INDICE).COLUMNA         := P_COL;
         P_BASES (P_INDICE).EFECTIVOS_INFANTERIA  := 120;
         P_BASES (P_INDICE).EFECTIVOS_ARTILLERIA  := 40;
         P_BASES (P_INDICE).EFECTIVOS_INGENIEROS  := 25;
         P_BASES (P_INDICE).EFECTIVOS_LOGISTICA   := 35;
         P_BASES (P_INDICE).VEHICULOS_TANQUE      := 8;
         P_BASES (P_INDICE).VEHICULOS_BLINDADO    := 12;
         P_BASES (P_INDICE).VEHICULOS_TRANSPORTE  := 15;
         P_BASES (P_INDICE).VEHICULOS_ARTILLADO   := 4;
      end P_CARGAR_BASE;
   begin
      P_CARGAR_BASE (1, "ROTA (CADIZ)",          15, 24);
      P_CARGAR_BASE (2, "ZARAGOZA",              9,  46);
      P_CARGAR_BASE (3, "COLMENAR VIEJO (MAD)",  11, 32);
      P_CARGAR_BASE (4, "LEON",                  7,  20);
      P_CARGAR_BASE (5, "BIZKAIA",               5,  30);
      P_CARGAR_BASE (6, "CARTAGENA",             9,  48);
      P_CARGAR_BASE (7, "SANTONA",               4,  36);
      P_CARGAR_BASE (8, "BADAJOZ",               12, 18);
   end P_INICIALIZAR_BASES;

   procedure P_REINICIAR_DESPLIEGUE (P_BASES : out T_VECTOR_BASES) is
   begin
      P_INICIALIZAR_BASES (P_BASES);
      PAK_BITACORA.P_REGISTRAR_EVENTO ("REINICIO DE DESPLIEGUE NACIONAL");
      PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Despliegue reiniciado a estado inicial.");
   end P_REINICIAR_DESPLIEGUE;

   function F_OBTENER_BASE
     (P_BASES : T_VECTOR_BASES; P_ID : Positive) return T_BASE_MILITAR
   is
   begin
      if P_ID in P_BASES'Range then
         return P_BASES (P_ID);
      else
         raise Constraint_Error;
      end if;
   end F_OBTENER_BASE;

   procedure P_ACTUALIZAR_BASE
     (P_BASES : in out T_VECTOR_BASES;
      P_BASE  : T_BASE_MILITAR)
   is
   begin
      if P_BASE.ID in P_BASES'Range then
         P_BASES (P_BASE.ID) := P_BASE;
      end if;
   end P_ACTUALIZAR_BASE;

   procedure P_DESPLIEGAR_EFECTIVO
     (P_BASES       : in out T_VECTOR_BASES;
      P_ID_BASE     : Positive;
      P_TIPO        : T_TIPO_EFECTIVO;
      P_CANTIDAD    : Natural;
      P_EXITO       : out Boolean)
   is
      V_BASE : T_BASE_MILITAR;
      V_TOTAL: Natural;
   begin
      if P_ID_BASE not in P_BASES'Range or P_CANTIDAD = 0 then
         P_EXITO := False;
         return;
      end if;

      V_BASE  := P_BASES (P_ID_BASE);
      V_TOTAL := F_TOTAL_EFECTIVOS (V_BASE);

      if V_TOTAL + P_CANTIDAD > C_CAPACIDAD_EFECTIVOS then
         P_EXITO := False;
         return;
      end if;

      case P_TIPO is
         when INFANTERIA =>
            V_BASE.EFECTIVOS_INFANTERIA :=
              V_BASE.EFECTIVOS_INFANTERIA + P_CANTIDAD;
         when ARTILLERIA =>
            V_BASE.EFECTIVOS_ARTILLERIA :=
              V_BASE.EFECTIVOS_ARTILLERIA + P_CANTIDAD;
         when INGENIEROS =>
            V_BASE.EFECTIVOS_INGENIEROS :=
              V_BASE.EFECTIVOS_INGENIEROS + P_CANTIDAD;
         when LOGISTICA =>
            V_BASE.EFECTIVOS_LOGISTICA :=
              V_BASE.EFECTIVOS_LOGISTICA + P_CANTIDAD;
      end case;

      P_BASES (P_ID_BASE) := V_BASE;
      P_EXITO := True;
      PAK_BITACORA.P_REGISTRAR_EVENTO
        ("DESPLIEGO EFECTIVO BASE " & Positive'Image (P_ID_BASE)
         & " CANT " & Natural'Image (P_CANTIDAD));
   end P_DESPLIEGAR_EFECTIVO;

   procedure P_DESPLIEGAR_VEHICULO
     (P_BASES       : in out T_VECTOR_BASES;
      P_ID_BASE     : Positive;
      P_TIPO        : T_TIPO_VEHICULO;
      P_CANTIDAD    : Natural;
      P_EXITO       : out Boolean)
   is
      V_BASE : T_BASE_MILITAR;
      V_TOTAL: Natural;
   begin
      if P_ID_BASE not in P_BASES'Range or P_CANTIDAD = 0 then
         P_EXITO := False;
         return;
      end if;

      V_BASE  := P_BASES (P_ID_BASE);
      V_TOTAL := F_TOTAL_VEHICULOS (V_BASE);

      if V_TOTAL + P_CANTIDAD > C_CAPACIDAD_VEHICULOS then
         P_EXITO := False;
         return;
      end if;

      case P_TIPO is
         when TANQUE =>
            V_BASE.VEHICULOS_TANQUE := V_BASE.VEHICULOS_TANQUE + P_CANTIDAD;
         when BLINDADO =>
            V_BASE.VEHICULOS_BLINDADO := V_BASE.VEHICULOS_BLINDADO + P_CANTIDAD;
         when TRANSPORTE =>
            V_BASE.VEHICULOS_TRANSPORTE :=
              V_BASE.VEHICULOS_TRANSPORTE + P_CANTIDAD;
         when ARTILLADO =>
            V_BASE.VEHICULOS_ARTILLADO :=
              V_BASE.VEHICULOS_ARTILLADO + P_CANTIDAD;
      end case;

      P_BASES (P_ID_BASE) := V_BASE;
      P_EXITO := True;
      PAK_BITACORA.P_REGISTRAR_EVENTO
        ("DESPLIEGO VEHICULO BASE " & Positive'Image (P_ID_BASE)
         & " CANT " & Natural'Image (P_CANTIDAD));
   end P_DESPLIEGAR_VEHICULO;

   procedure P_LISTAR_BASES (P_BASES : T_VECTOR_BASES) is
   begin
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| ID | BASE MILITAR              | POS (F,C) |");
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
      for V_I in P_BASES'Range loop
         Ada.Text_IO.Put ("| ");
         Ada.Integer_Text_IO.Put (V_I, Width => 2);
         Ada.Text_IO.Put (" | ");
         Ada.Text_IO.Put (P_BASES (V_I).NOMBRE (1 .. P_BASES (V_I).LONGITUD_NOMBRE));
         for V_K in P_BASES (V_I).LONGITUD_NOMBRE + 1 .. 27 loop
            Ada.Text_IO.Put (" ");
         end loop;
         Ada.Text_IO.Put (" | ");
         Ada.Integer_Text_IO.Put (P_BASES (V_I).FILA, Width => 2);
         Ada.Text_IO.Put (",");
         Ada.Integer_Text_IO.Put (P_BASES (V_I).COLUMNA, Width => 2);
         Ada.Text_IO.Put_Line ("    |");
      end loop;
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
   end P_LISTAR_BASES;

   procedure P_LISTAR_BASES_CON_CAPACIDAD (P_BASES : T_VECTOR_BASES) is
   begin
      P_LISTAR_BASES (P_BASES);
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("OCUPACION POR BASE:");
      for V_I in P_BASES'Range loop
         Ada.Text_IO.Put ("[");
         Ada.Integer_Text_IO.Put (V_I, Width => 0);
         Ada.Text_IO.Put ("] ");
         Ada.Text_IO.Put (P_BASES (V_I).NOMBRE (1 .. P_BASES (V_I).LONGITUD_NOMBRE));
         Ada.Text_IO.New_Line;
         PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
           ("EFECTIVOS",
            F_TOTAL_EFECTIVOS (P_BASES (V_I)),
            C_CAPACIDAD_EFECTIVOS);
         PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
           ("VEHICULOS",
            F_TOTAL_VEHICULOS (P_BASES (V_I)),
            C_CAPACIDAD_VEHICULOS);
         Ada.Text_IO.New_Line;
      end loop;
   end P_LISTAR_BASES_CON_CAPACIDAD;

   procedure P_MOSTRAR_ESTADO_BASE (P_BASE : T_BASE_MILITAR) is
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("ESTADO DE BASE");
      Ada.Text_IO.Put ("BASE: ");
      Ada.Text_IO.Put_Line (P_BASE.NOMBRE (1 .. P_BASE.LONGITUD_NOMBRE));
      Ada.Text_IO.Put_Line ("--- EFECTIVOS ---");
      Ada.Text_IO.Put ("  INFANTERIA : ");
      Ada.Integer_Text_IO.Put (P_BASE.EFECTIVOS_INFANTERIA);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  ARTILLERIA : ");
      Ada.Integer_Text_IO.Put (P_BASE.EFECTIVOS_ARTILLERIA);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  INGENIEROS : ");
      Ada.Integer_Text_IO.Put (P_BASE.EFECTIVOS_INGENIEROS);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  LOGISTICA  : ");
      Ada.Integer_Text_IO.Put (P_BASE.EFECTIVOS_LOGISTICA);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  TOTAL      : ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_EFECTIVOS (P_BASE));
      Ada.Text_IO.Put (" / ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (C_CAPACIDAD_EFECTIVOS);
      Ada.Text_IO.New_Line;
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("OCUPACION",
         F_TOTAL_EFECTIVOS (P_BASE),
         C_CAPACIDAD_EFECTIVOS);
      Ada.Text_IO.Put_Line ("--- VEHICULOS DE COMBATE ---");
      Ada.Text_IO.Put ("  TANQUES    : ");
      Ada.Integer_Text_IO.Put (P_BASE.VEHICULOS_TANQUE);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  BLINDADOS  : ");
      Ada.Integer_Text_IO.Put (P_BASE.VEHICULOS_BLINDADO);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  TRANSPORTE : ");
      Ada.Integer_Text_IO.Put (P_BASE.VEHICULOS_TRANSPORTE);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  ARTILLADO  : ");
      Ada.Integer_Text_IO.Put (P_BASE.VEHICULOS_ARTILLADO);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("  TOTAL      : ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_VEHICULOS (P_BASE));
      Ada.Text_IO.Put (" / ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (C_CAPACIDAD_VEHICULOS);
      Ada.Text_IO.New_Line;
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("OCUPACION",
         F_TOTAL_VEHICULOS (P_BASE),
         C_CAPACIDAD_VEHICULOS);
   end P_MOSTRAR_ESTADO_BASE;

   procedure P_MOSTRAR_RESUMEN_FUERZAS (P_BASES : T_VECTOR_BASES) is
      V_EFECTIVOS : Natural := 0;
      V_VEHICULOS : Natural := 0;
      V_TANQUES   : Natural := 0;
   begin
      for V_I in P_BASES'Range loop
         V_EFECTIVOS := V_EFECTIVOS + F_TOTAL_EFECTIVOS (P_BASES (V_I));
         V_VEHICULOS := V_VEHICULOS + F_TOTAL_VEHICULOS (P_BASES (V_I));
         V_TANQUES   := V_TANQUES + P_BASES (V_I).VEHICULOS_TANQUE;
      end loop;
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("RESUMEN NACIONAL");
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("EFECTIVOS NAC.",
         V_EFECTIVOS,
         C_MAX_BASES * C_CAPACIDAD_EFECTIVOS);
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("VEHICULOS NAC.",
         V_VEHICULOS,
         C_MAX_BASES * C_CAPACIDAD_VEHICULOS);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("EFECTIVOS DESPLEGADOS : ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_EFECTIVOS);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("VEHICULOS DESPLEGADOS : ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_VEHICULOS);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("TANQUES EN ESPANA     : ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_TANQUES);
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("BASES OPERATIVAS      : ");
      PAK_INTERFAZ.P_IMPRIMIR_ENTERO (C_MAX_BASES);
      Ada.Text_IO.New_Line;
   end P_MOSTRAR_RESUMEN_FUERZAS;

   procedure P_EXPORTAR_INFORME
     (P_BASES : T_VECTOR_BASES;
      P_RUTA  : String := "informe_despliegue.txt")
   is
      F : Ada.Text_IO.File_Type;
   begin
      Ada.Text_IO.Create (F, Ada.Text_IO.Out_File, P_RUTA);
      Ada.Text_IO.Put_Line (F, "INFORME DE DESPLIEGUE - S.I.D.E.");
      Ada.Text_IO.Put_Line (F, "=================================");
      for V_I in P_BASES'Range loop
         Ada.Text_IO.Put (F, "BASE ");
         Ada.Integer_Text_IO.Put (F, Integer (V_I), Width => 0);
         Ada.Text_IO.Put (F, ": ");
         Ada.Text_IO.Put_Line (F, P_BASES (V_I).NOMBRE (1 .. P_BASES (V_I).LONGITUD_NOMBRE));
         Ada.Text_IO.Put (F, "  EFECTIVOS: ");
         Ada.Integer_Text_IO.Put (F, Integer (F_TOTAL_EFECTIVOS (P_BASES (V_I))), Width => 0);
         Ada.Text_IO.Put (F, " / ");
         Ada.Integer_Text_IO.Put (F, Integer (C_CAPACIDAD_EFECTIVOS), Width => 0);
         Ada.Text_IO.New_Line (F);
         Ada.Text_IO.Put (F, "  VEHICULOS: ");
         Ada.Integer_Text_IO.Put (F, Integer (F_TOTAL_VEHICULOS (P_BASES (V_I))), Width => 0);
         Ada.Text_IO.Put (F, " (TANQUES: ");
         Ada.Integer_Text_IO.Put (F, Integer (P_BASES (V_I).VEHICULOS_TANQUE), Width => 0);
         Ada.Text_IO.Put_Line (F, ")");
         Ada.Text_IO.New_Line (F);
      end loop;
      Ada.Text_IO.Close (F);
      PAK_BITACORA.P_REGISTRAR_EVENTO ("EXPORTACION INFORME " & P_RUTA);
      PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Informe guardado en " & P_RUTA);
   exception
      when others =>
         begin
            if Ada.Text_IO.Is_Open (F) then
               Ada.Text_IO.Close (F);
            end if;
         exception
            when others => null;
         end;
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("No se pudo escribir el informe.");
   end P_EXPORTAR_INFORME;

   function F_PORCENTAJE (P_ACTUAL : Natural; P_MAXIMO : Natural) return Natural is
   begin
      if P_MAXIMO = 0 then
         return 0;
      else
         return (P_ACTUAL * 100) / P_MAXIMO;
      end if;
   end F_PORCENTAJE;

   procedure P_MOSTRAR_ALERTAS_CAPACIDAD (P_BASES : T_VECTOR_BASES) is
      V_HAY_ALERTAS : Boolean := False;
      V_PCT_EF      : Natural;
      V_PCT_VH      : Natural;
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO
        ("ALERTAS DE CAPACIDAD (>=" & Natural'Image (C_UMBRAL_ALERTA) & "%)");
      for V_I in P_BASES'Range loop
         V_PCT_EF := F_PORCENTAJE (F_TOTAL_EFECTIVOS (P_BASES (V_I)), C_CAPACIDAD_EFECTIVOS);
         V_PCT_VH := F_PORCENTAJE (F_TOTAL_VEHICULOS (P_BASES (V_I)), C_CAPACIDAD_VEHICULOS);
         if V_PCT_EF >= C_UMBRAL_ALERTA or else V_PCT_VH >= C_UMBRAL_ALERTA then
            V_HAY_ALERTAS := True;
            Ada.Text_IO.Put ("[!] BASE ");
            PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (V_I));
            Ada.Text_IO.Put (": ");
            Ada.Text_IO.Put (P_BASES (V_I).NOMBRE (1 .. P_BASES (V_I).LONGITUD_NOMBRE));
            Ada.Text_IO.Put (" | EF=");
            PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_PCT_EF);
            Ada.Text_IO.Put ("% VH=");
            PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_PCT_VH);
            Ada.Text_IO.Put_Line ("%");
         end if;
      end loop;
      if not V_HAY_ALERTAS then
         PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Ninguna base supera el umbral de alerta.");
      end if;
   end P_MOSTRAR_ALERTAS_CAPACIDAD;

   procedure P_COMPARAR_BASES
     (P_BASES : T_VECTOR_BASES; P_ID_A : Positive; P_ID_B : Positive)
   is
      V_A : constant T_BASE_MILITAR := F_OBTENER_BASE (P_BASES, P_ID_A);
      V_B : constant T_BASE_MILITAR := F_OBTENER_BASE (P_BASES, P_ID_B);
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("COMPARATIVA DE BASES");
      Ada.Text_IO.Put ("        BASE ");
      PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (P_ID_A));
      Ada.Text_IO.Put ("          BASE ");
      PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (P_ID_B));
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("NOMBRE  ");
      Ada.Text_IO.Put (V_A.NOMBRE (1 .. V_A.LONGITUD_NOMBRE));
      Ada.Text_IO.Put ("   ");
      Ada.Text_IO.Put_Line (V_B.NOMBRE (1 .. V_B.LONGITUD_NOMBRE));
      Ada.Text_IO.Put ("EFECT.  ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_EFECTIVOS (V_A));
      Ada.Text_IO.Put ("              ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_EFECTIVOS (V_B));
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("VEHIC.  ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_VEHICULOS (V_A));
      Ada.Text_IO.Put ("              ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (F_TOTAL_VEHICULOS (V_B));
      Ada.Text_IO.New_Line;
      Ada.Text_IO.Put ("TANQUES ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_A.VEHICULOS_TANQUE);
      Ada.Text_IO.Put ("              ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_B.VEHICULOS_TANQUE);
      Ada.Text_IO.New_Line;
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("BASE A EF", F_TOTAL_EFECTIVOS (V_A), C_CAPACIDAD_EFECTIVOS);
      PAK_INTERFAZ.P_DIBUJAR_BARRA_CAPACIDAD
        ("BASE B EF", F_TOTAL_EFECTIVOS (V_B), C_CAPACIDAD_EFECTIVOS);
   end P_COMPARAR_BASES;

end PAK_BASES;
