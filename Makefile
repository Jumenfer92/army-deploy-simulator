# Compilacion del simulador S.I.D.E. (Ada 95)
# Requiere GNAT: sudo pacman -S gcc-gnat   (Arch)
#                 sudo apt install gnat    (Debian/Ubuntu)

PROYECTO   = despliegue_tanques
SRC        = src/despliegue_tanques.adb
GNAT_HOME  = .toolchain/gnat-x86_64-linux-15.2.0-1
export PATH := $(abspath $(GNAT_HOME))/bin:$(PATH)
GNATFLAGS  = -gnat95 -O2 -gnatwa

.PHONY: all clean run toolchain

all: $(PROYECTO)

toolchain:
	@test -x $(GNAT_HOME)/bin/gnatmake || \
	 (echo "Ejecute: make descargar-toolchain" && exit 1)

$(PROYECTO): toolchain $(SRC) src/*.ads src/*.adb
	cd src && gnatmake $(GNATFLAGS) -o ../$(PROYECTO) despliegue_tanques.adb

run: $(PROYECTO)
	./$(PROYECTO)

clean:
	rm -f $(PROYECTO) *.o *.ali b~*.ad?
