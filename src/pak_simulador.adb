with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Float_Random;
with PAK_INTERFAZ;
with PAK_BASES;
with PAK_BITACORA;
use PAK_BASES;

package body PAK_SIMULADOR is

   V_GENERADOR : Ada.Numerics.Float_Random.Generator;

   function F_ALEATORIO (P_MAX : Positive) return Positive is
      V_VALOR  : constant Float := Ada.Numerics.Float_Random.Random (V_GENERADOR);
      V_INDICE : Integer;
   begin
      V_INDICE := Integer (V_VALOR * Float (P_MAX));
      if V_INDICE >= Integer (P_MAX) then
         return P_MAX;
      else
         return Positive (V_INDICE + 1);
      end if;
   end F_ALEATORIO;

   procedure P_ESPERA_ANIMACION is
   begin
      for V_I in 1 .. 3 loop
         Ada.Text_IO.Put (".");
         Ada.Text_IO.Flush;
         delay 0.25;
      end loop;
      Ada.Text_IO.New_Line;
   end P_ESPERA_ANIMACION;

   procedure P_SIMULAR_DESPLIEGUE_OPERATIVO (P_BASES : in out T_VECTOR_BASES) is
      V_BASE_ID   : Positive;
      V_CANTIDAD  : Natural;
      V_TIPO_EF   : T_TIPO_EFECTIVO;
      V_TIPO_VH   : T_TIPO_VEHICULO;
      V_EXITO     : Boolean;
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("SIMULACION DE DESPLIEGUE OPERATIVO");
      Ada.Text_IO.Put_Line ("Calculando rutas y asignando refuerzos");
      P_ESPERA_ANIMACION;

      for V_RONDA in 1 .. 4 loop
         V_BASE_ID  := F_ALEATORIO (C_MAX_BASES);
         V_CANTIDAD := Natural (F_ALEATORIO (30));
         V_TIPO_EF  := T_TIPO_EFECTIVO'Val (F_ALEATORIO (4) - 1);
         P_DESPLIEGAR_EFECTIVO (P_BASES, V_BASE_ID, V_TIPO_EF, V_CANTIDAD, V_EXITO);

         if V_EXITO then
            Ada.Text_IO.Put ("[RONDA ");
            PAK_INTERFAZ.P_IMPRIMIR_ENTERO (V_RONDA);
            Ada.Text_IO.Put ("] Refuerzo de ");
            PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_CANTIDAD);
            Ada.Text_IO.Put (" efectivos en base ");
            PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (V_BASE_ID));
            Ada.Text_IO.Put_Line (" - OK");
         else
            Ada.Text_IO.Put_Line ("[RONDA capacidad maxima en base asignada]");
         end if;
      end loop;

      for V_RONDA in 1 .. 3 loop
         V_BASE_ID  := F_ALEATORIO (C_MAX_BASES);
         V_CANTIDAD := Natural (F_ALEATORIO (5));
         V_TIPO_VH  := T_TIPO_VEHICULO'Val (F_ALEATORIO (4) - 1);
         P_DESPLIEGAR_VEHICULO (P_BASES, V_BASE_ID, V_TIPO_VH, V_CANTIDAD, V_EXITO);

         if V_EXITO then
            Ada.Text_IO.Put ("[VEHICULO] Columna blindada (+");
            PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_CANTIDAD);
            Ada.Text_IO.Put (") en base ");
            PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (V_BASE_ID));
            Ada.Text_IO.Put_Line (" - DESPLEGADA");
         end if;
      end loop;

      PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Simulacion de despliegue finalizada.");
      PAK_BITACORA.P_REGISTRAR_EVENTO ("SIMULACION DESPLIEGUE OPERATIVO");
   end P_SIMULAR_DESPLIEGUE_OPERATIVO;

   procedure P_SIMULAR_REDESPLIEGUE_TANQUES (P_BASES : in out T_VECTOR_BASES) is
      V_ORIGEN  : Positive;
      V_DESTINO : Positive;
      V_CANT    : Natural;
      V_BASE_O  : T_BASE_MILITAR;
      V_BASE_D  : T_BASE_MILITAR;
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("REDESPLIEGUE DE TANQUES");
      V_ORIGEN  := F_ALEATORIO (C_MAX_BASES);
      V_DESTINO := F_ALEATORIO (C_MAX_BASES);

      while V_DESTINO = V_ORIGEN loop
         V_DESTINO := F_ALEATORIO (C_MAX_BASES);
      end loop;

      V_BASE_O := P_BASES (V_ORIGEN);
      V_BASE_D := P_BASES (V_DESTINO);
      V_CANT   := Natural'Min (3, V_BASE_O.VEHICULOS_TANQUE);

      if V_CANT = 0 then
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("La base origen no tiene tanques disponibles.");
         return;
      end if;

      Ada.Text_IO.Put ("Moviendo ");
      PAK_INTERFAZ.P_IMPRIMIR_NATURAL (V_CANT);
      Ada.Text_IO.Put (" tanque(s) de base ");
      PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (V_ORIGEN));
      Ada.Text_IO.Put (" a base ");
      PAK_INTERFAZ.P_IMPRIMIR_ENTERO (Integer (V_DESTINO));
      Ada.Text_IO.Put_Line ("...");
      P_ESPERA_ANIMACION;

      V_BASE_O.VEHICULOS_TANQUE := V_BASE_O.VEHICULOS_TANQUE - V_CANT;
      if F_TOTAL_VEHICULOS (V_BASE_D) + V_CANT <= C_CAPACIDAD_VEHICULOS then
         V_BASE_D.VEHICULOS_TANQUE := V_BASE_D.VEHICULOS_TANQUE + V_CANT;
         P_BASES (V_ORIGEN) := V_BASE_O;
         P_BASES (V_DESTINO) := V_BASE_D;
         PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Redespliegue completado con exito.");
         PAK_BITACORA.P_REGISTRAR_EVENTO ("REDESPLIEGUE DE TANQUES");
      else
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Base destino sin capacidad para tanques.");
      end if;
   end P_SIMULAR_REDESPLIEGUE_TANQUES;

   procedure P_EJECUTAR_EJEMPLO (P_BASES : in out T_VECTOR_BASES) is
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("EJEMPLO AUTOMATICO");
      Ada.Text_IO.Put_Line ("Ejecutando secuencia de demostracion...");
      declare
         V_OK : Boolean;
      begin
         P_DESPLIEGAR_EFECTIVO (P_BASES, 3, INFANTERIA, 50, V_OK);
         if not V_OK then
            PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Fallo despliegue de infanteria en Madrid.");
         else
            PAK_INTERFAZ.P_ESCRIBIR_EXITO ("+50 infanteria en COLMENAR VIEJO.");
         end if;
         P_DESPLIEGAR_VEHICULO (P_BASES, 2, TANQUE, 4, V_OK);
         if V_OK then
            PAK_INTERFAZ.P_ESCRIBIR_EXITO ("+4 tanques en ZARAGOZA.");
         end if;
      end;
      P_SIMULAR_DESPLIEGUE_OPERATIVO (P_BASES);
   end P_EJECUTAR_EJEMPLO;

begin
   Ada.Numerics.Float_Random.Reset (V_GENERADOR);
end PAK_SIMULADOR;
