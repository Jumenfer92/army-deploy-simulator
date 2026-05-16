--  BITACORA DE OPERACIONES DE DESPLIEGUE

package PAK_BITACORA is

   C_ARCHIVO_BITACORA : constant String := "bitacora_operaciones.txt";
   C_MAX_LINEAS_MOSTRAR : constant := 20;

   procedure P_REGISTRAR_EVENTO (P_TEXTO : String);

   procedure P_MOSTRAR_ULTIMOS_EVENTOS;

   procedure P_LIMPIAR_BITACORA;

end PAK_BITACORA;
