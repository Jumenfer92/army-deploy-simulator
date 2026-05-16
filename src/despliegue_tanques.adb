--  HERRAMIENTA DE DESPLIEGUE DE TANQUES Y FUERZAS TERRESTRES
--  Simulador de mapa fisico de Espana con bases militares
--  Ada 95 - Interfaz terminal fondo oscuro / lineas blancas

with Ada.Text_IO;
with PAK_TIPOS;
with PAK_INTERFAZ;
with PAK_BASES;
with PAK_MAPA;
with PAK_SIMULADOR;
with PAK_BITACORA;
use PAK_TIPOS;
use PAK_BASES;
use PAK_MAPA;
use PAK_SIMULADOR;

procedure DESPLIEGUE_TANQUES is

   V_BASES : T_VECTOR_BASES;
   V_SALIR : Boolean := False;

   procedure P_MOSTRAR_MENU is
   begin
      PAK_INTERFAZ.P_ESCRIBIR_TITULO ("S.I.D.E. - SISTEMA DE DESPLIEGUE ESPANA");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  1. Ver mapa de Espana y bases          |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  2. Listar bases (con barras capacidad) |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  3. Desplegar efectivos                 |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  4. Desplegar vehiculos de combate      |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  5. Consultar estado de una base        |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  6. Resumen nacional de fuerzas         |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  7. Simular despliegue operativo        |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  8. Simular redespliegue de tanques     |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  9. Ejecutar ejemplo automatico         |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 10. Exportar informe a fichero          |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 11. Reiniciar despliegue inicial        |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 12. Alertas de capacidad (>= 80%)       |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 13. Comparar dos bases                  |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 14. Ver bitacora de operaciones         |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("| 15. Ayuda del sistema                   |");
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("|  0. Salir (guarda informe y sale)       |");
      PAK_INTERFAZ.P_ESCRIBIR_SEPARADOR (68);
   end P_MOSTRAR_MENU;

   procedure P_MENU_DESPLIEGAR_EFECTIVOS is
      V_ID       : Positive;
      V_TIPO     : T_TIPO_EFECTIVO;
      V_CANT     : Natural;
      V_OPC_TIPO : Positive;
      V_OK       : Boolean;
   begin
      P_LISTAR_BASES (V_BASES);
      V_ID := Positive (PAK_INTERFAZ.F_LEER_ENTERO ("ID de base> ", 1, C_MAX_BASES));
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("Tipo: 1=Infanteria 2=Artilleria 3=Ingenieros 4=Logistica");
      V_OPC_TIPO := PAK_INTERFAZ.F_LEER_OPCION_MENU (4);
      V_TIPO := T_TIPO_EFECTIVO'Val (V_OPC_TIPO - 1);
      V_CANT := Natural (PAK_INTERFAZ.F_LEER_ENTERO ("Cantidad> ", 1, 200));
      P_DESPLIEGAR_EFECTIVO (V_BASES, V_ID, V_TIPO, V_CANT, V_OK);
      if V_OK then
         PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Efectivos desplegados correctamente.");
      else
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Despliegue rechazado (capacidad o datos).");
      end if;
   end P_MENU_DESPLIEGAR_EFECTIVOS;

   procedure P_MENU_DESPLIEGAR_VEHICULOS is
      V_ID       : Positive;
      V_TIPO     : T_TIPO_VEHICULO;
      V_CANT     : Natural;
      V_OPC_TIPO : Positive;
      V_OK       : Boolean;
   begin
      P_LISTAR_BASES (V_BASES);
      V_ID := Positive (PAK_INTERFAZ.F_LEER_ENTERO ("ID de base> ", 1, C_MAX_BASES));
      PAK_INTERFAZ.P_ESCRIBIR_LINEA ("Tipo: 1=Tanque 2=Blindado 3=Transporte 4=Artillado");
      V_OPC_TIPO := PAK_INTERFAZ.F_LEER_OPCION_MENU (4);
      V_TIPO := T_TIPO_VEHICULO'Val (V_OPC_TIPO - 1);
      V_CANT := Natural (PAK_INTERFAZ.F_LEER_ENTERO ("Cantidad> ", 1, 20));
      P_DESPLIEGAR_VEHICULO (V_BASES, V_ID, V_TIPO, V_CANT, V_OK);
      if V_OK then
         PAK_INTERFAZ.P_ESCRIBIR_EXITO ("Vehiculos asignados a la base.");
      else
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Sin capacidad en parque motorizado.");
      end if;
   end P_MENU_DESPLIEGAR_VEHICULOS;

   procedure P_MENU_ESTADO_BASE is
      V_ID : Positive;
   begin
      P_LISTAR_BASES (V_BASES);
      V_ID := Positive (PAK_INTERFAZ.F_LEER_ENTERO ("ID de base> ", 1, C_MAX_BASES));
      P_MOSTRAR_ESTADO_BASE (F_OBTENER_BASE (V_BASES, V_ID));
   end P_MENU_ESTADO_BASE;

   procedure P_MENU_COMPARAR_BASES is
      V_ID_A : Positive;
      V_ID_B : Positive;
   begin
      P_LISTAR_BASES (V_BASES);
      V_ID_A := Positive (PAK_INTERFAZ.F_LEER_ENTERO ("ID base A> ", 1, C_MAX_BASES));
      V_ID_B := Positive (PAK_INTERFAZ.F_LEER_ENTERO ("ID base B> ", 1, C_MAX_BASES));
      if V_ID_A = V_ID_B then
         PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Seleccione dos bases distintas.");
      else
         P_COMPARAR_BASES (V_BASES, V_ID_A, V_ID_B);
      end if;
   end P_MENU_COMPARAR_BASES;

   procedure P_EJECUTAR_BUCLE_PRINCIPAL is
      V_OPCION : Integer;
   begin
      while not V_SALIR loop
         PAK_INTERFAZ.P_LIMPIAR_PANTALLA;
         P_MOSTRAR_MENU;
         V_OPCION := PAK_INTERFAZ.F_LEER_ENTERO ("Opcion> ", 0, 15);

         case V_OPCION is
            when 1 =>
               P_DIBUJAR_MAPA_ESPANA (V_BASES);
               P_DIBUJAR_LEYENDA;
               P_LISTAR_BASES (V_BASES);
            when 2 =>
               P_LISTAR_BASES_CON_CAPACIDAD (V_BASES);
            when 3 =>
               P_MENU_DESPLIEGAR_EFECTIVOS;
            when 4 =>
               P_MENU_DESPLIEGAR_VEHICULOS;
            when 5 =>
               P_MENU_ESTADO_BASE;
            when 6 =>
               P_MOSTRAR_RESUMEN_FUERZAS (V_BASES);
            when 7 =>
               P_SIMULAR_DESPLIEGUE_OPERATIVO (V_BASES);
            when 8 =>
               P_SIMULAR_REDESPLIEGUE_TANQUES (V_BASES);
            when 9 =>
               P_EJECUTAR_EJEMPLO (V_BASES);
            when 10 =>
               P_EXPORTAR_INFORME (V_BASES);
            when 11 =>
               P_REINICIAR_DESPLIEGUE (V_BASES);
            when 12 =>
               P_MOSTRAR_ALERTAS_CAPACIDAD (V_BASES);
            when 13 =>
               P_MENU_COMPARAR_BASES;
            when 14 =>
               PAK_BITACORA.P_MOSTRAR_ULTIMOS_EVENTOS;
            when 15 =>
               PAK_INTERFAZ.P_MOSTRAR_AYUDA_SISTEMA;
            when 0 =>
               P_EXPORTAR_INFORME (V_BASES);
               V_SALIR := True;
            when others =>
               PAK_INTERFAZ.P_ESCRIBIR_ERROR ("Opcion no reconocida.");
         end case;

         if not V_SALIR and V_OPCION /= 0 then
            PAK_INTERFAZ.P_PAUSA;
         end if;
      end loop;
   end P_EJECUTAR_BUCLE_PRINCIPAL;

begin
   PAK_INTERFAZ.P_INICIALIZAR_TERMINAL;
   P_INICIALIZAR_BASES (V_BASES);
   PAK_BITACORA.P_REGISTRAR_EVENTO ("SISTEMA S.I.D.E. INICIADO");
   P_EJECUTAR_BUCLE_PRINCIPAL;
   PAK_INTERFAZ.P_LIMPIAR_PANTALLA;
   PAK_INTERFAZ.P_ESCRIBIR_LINEA ("Sistema finalizado. Hasta pronto.");
   PAK_INTERFAZ.P_RESTAURAR_TERMINAL;
exception
   when others =>
      PAK_INTERFAZ.P_RESTAURAR_TERMINAL;
      raise;
end DESPLIEGUE_TANQUES;
