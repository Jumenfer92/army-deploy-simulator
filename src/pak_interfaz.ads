--  INTERFAZ DE TERMINAL: FONDO OSCURO Y TEXTO BLANCO (ANSI)

package PAK_INTERFAZ is

   procedure P_INICIALIZAR_TERMINAL;

   procedure P_RESTAURAR_TERMINAL;

   procedure P_LIMPIAR_PANTALLA;

   procedure P_ESCRIBIR_LINEA (P_TEXTO : String);

   procedure P_ESCRIBIR_TITULO (P_TEXTO : String);

   procedure P_ESCRIBIR_SEPARADOR (P_ANCHO : Positive := 70);

   procedure P_ESCRIBIR_ERROR (P_TEXTO : String);

   procedure P_ESCRIBIR_EXITO (P_TEXTO : String);

   procedure P_PAUSA;

   function F_LEER_ENTERO
     (P_MENSAJE : String; P_MIN : Integer; P_MAX : Integer) return Integer;

   function F_LEER_OPCION_MENU (P_MAX_OPCION : Positive) return Positive;

   procedure P_IMPRIMIR_ENTERO (P_VALOR : Integer);

   procedure P_IMPRIMIR_NATURAL (P_VALOR : Natural);

   procedure P_DIBUJAR_BARRA_CAPACIDAD
     (P_ETIQUETA : String;
      P_ACTUAL   : Natural;
      P_MAXIMO   : Natural;
      P_ANCHO    : Positive := 24);

   procedure P_MOSTRAR_AYUDA_SISTEMA;

end PAK_INTERFAZ;
