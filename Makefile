# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Regla para guardar el nombre del ejecutable en un archivo con nombre aleatorio
save_random_name:
	@echo $(EXECUTABLE_NAME) > $$(mktemp /tmp/executable.XXXXXX)

.PHONY: save_random_name