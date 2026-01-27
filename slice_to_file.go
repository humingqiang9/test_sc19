package main

import (
	"encoding/json"
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	// Crear un slice vacío de strings
	var mySlice []string

	// Agregar elementos al slice
	mySlice = append(mySlice, "Primero")
	mySlice = append(mySlice, "Segundo")
	mySlice = append(mySlice, "Tercero")
	mySlice = append(mySlice, "Cuarto")

	// Generar nombre aleatorio para el archivo
	rand.Seed(time.Now().UnixNano())
	randomName := fmt.Sprintf("datos_%d.json", rand.Intn(100000))

	// Guardar el slice en un archivo JSON
	file, err := os.Create(randomName)
	if err != nil {
		fmt.Printf("Error creando el archivo: %v\n", err)
		return
	}
	defer file.Close()

	encoder := json.NewEncoder(file)
	err = encoder.Encode(mySlice)
	if err != nil {
		fmt.Printf("Error escribiendo en el archivo: %v\n", err)
		return
	}

	fmt.Printf("Slice guardado exitosamente en '%s'\n", randomName)
	fmt.Printf("Contenido del slice: %v\n", mySlice)
}