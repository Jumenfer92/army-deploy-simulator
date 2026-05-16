--  TIPOS COMPARTIDOS DEL SIMULADOR DE DESPLIEGUE
--  Ada 95 - Convencion: identificadores en CASTELLANO y MAYUSCULAS

package PAK_TIPOS is

   C_MAX_BASES          : constant := 8;
   C_MAX_NOMBRE_BASE    : constant := 28;
   C_FILAS_MAPA         : constant := 22;
   C_COLUMNAS_MAPA      : constant := 68;
   C_CAPACIDAD_EFECTIVOS : constant := 500;
   C_CAPACIDAD_VEHICULOS : constant := 60;
   C_UMBRAL_ALERTA       : constant := 80;

   type T_TIPO_EFECTIVO is (
      INFANTERIA,
      ARTILLERIA,
      INGENIEROS,
      LOGISTICA
   );

   type T_TIPO_VEHICULO is (
      TANQUE,
      BLINDADO,
      TRANSPORTE,
      ARTILLADO
   );

   subtype T_NOMBRE_BASE is String (1 .. C_MAX_NOMBRE_BASE);

   type T_BASE_MILITAR is record
      ID                    : Positive;
      NOMBRE                : T_NOMBRE_BASE;
      LONGITUD_NOMBRE       : Natural;
      FILA                  : Positive;
      COLUMNA               : Positive;
      EFECTIVOS_INFANTERIA  : Natural := 0;
      EFECTIVOS_ARTILLERIA  : Natural := 0;
      EFECTIVOS_INGENIEROS  : Natural := 0;
      EFECTIVOS_LOGISTICA   : Natural := 0;
      VEHICULOS_TANQUE      : Natural := 0;
      VEHICULOS_BLINDADO    : Natural := 0;
      VEHICULOS_TRANSPORTE  : Natural := 0;
      VEHICULOS_ARTILLADO   : Natural := 0;
   end record;

   type T_VECTOR_BASES is array (1 .. C_MAX_BASES) of T_BASE_MILITAR;

   function F_TOTAL_EFECTIVOS (P_BASE : T_BASE_MILITAR) return Natural;

   function F_TOTAL_VEHICULOS (P_BASE : T_BASE_MILITAR) return Natural;

end PAK_TIPOS;
