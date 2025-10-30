# Variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE := $(shell mktemp --suffix=.txt)

# Regla para crear el archivo con el nombre aleatorio
create_random_file:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en: $(RANDOM_FILE)"

# Regla por defecto
.PHONY: all create_random_file
all: create_random_file