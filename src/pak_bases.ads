with PAK_TIPOS;
use PAK_TIPOS;

package PAK_BASES is

   procedure P_INICIALIZAR_BASES (P_BASES : out T_VECTOR_BASES);

   procedure P_REINICIAR_DESPLIEGUE (P_BASES : out T_VECTOR_BASES);

   procedure P_LISTAR_BASES (P_BASES : T_VECTOR_BASES);

   procedure P_LISTAR_BASES_CON_CAPACIDAD (P_BASES : T_VECTOR_BASES);

   function F_OBTENER_BASE
     (P_BASES : T_VECTOR_BASES; P_ID : Positive) return T_BASE_MILITAR;

   procedure P_ACTUALIZAR_BASE
     (P_BASES : in out T_VECTOR_BASES;
      P_BASE  : T_BASE_MILITAR);

   procedure P_DESPLIEGAR_EFECTIVO
     (P_BASES       : in out T_VECTOR_BASES;
      P_ID_BASE     : Positive;
      P_TIPO        : T_TIPO_EFECTIVO;
      P_CANTIDAD    : Natural;
      P_EXITO       : out Boolean);

   procedure P_DESPLIEGAR_VEHICULO
     (P_BASES       : in out T_VECTOR_BASES;
      P_ID_BASE     : Positive;
      P_TIPO        : T_TIPO_VEHICULO;
      P_CANTIDAD    : Natural;
      P_EXITO       : out Boolean);

   procedure P_MOSTRAR_ESTADO_BASE (P_BASE : T_BASE_MILITAR);

   procedure P_MOSTRAR_RESUMEN_FUERZAS (P_BASES : T_VECTOR_BASES);

   procedure P_EXPORTAR_INFORME
     (P_BASES : T_VECTOR_BASES;
      P_RUTA  : String := "informe_despliegue.txt");

   function F_PORCENTAJE (P_ACTUAL : Natural; P_MAXIMO : Natural) return Natural;

   procedure P_MOSTRAR_ALERTAS_CAPACIDAD (P_BASES : T_VECTOR_BASES);

   procedure P_COMPARAR_BASES
     (P_BASES : T_VECTOR_BASES; P_ID_A : Positive; P_ID_B : Positive);

end PAK_BASES;
