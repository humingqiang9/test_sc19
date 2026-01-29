<?php

/**
 * Valida si una cadena es un correo electrónico válido
 * 
 * @param string $email El correo electrónico a validar
 * @return bool Retorna true si es válido, false en caso contrario
 */
function validarEmail($email) {
    // Verifica que el email no esté vacío
    if (empty($email)) {
        return false;
    }
    
    // Utiliza filter_var para validar el formato del email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return false;
    }
    
    return true;
}

// Ejemplo de uso:
// $email = "ejemplo@dominio.com";
// if (validarEmail($email)) {
//     echo "El correo electrónico es válido";
// } else {
//     echo "El correo electrónico no es válido";
// }

?>
