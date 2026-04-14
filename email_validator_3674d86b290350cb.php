<?php

/**
 * Valida un correo electrónico.
 *
 * @param string $email El correo electrónico a validar.
 * @return bool true si el correo es válido, false en caso contrario.
 */
function validarEmail($email) {
    // Verificar que no esté vacío y sea una cadena
    if (empty($email) || !is_string($email)) {
        return false;
    }

    // Usar la función filter_var con FILTER_VALIDATE_EMAIL para validación
    if (filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
        return false;
    }

    // Opcional: verificar que el dominio tenga registros MX
    list($usuario, $dominio) = explode('@', $email, 2);
    
    if (!checkdnsrr($dominio, 'MX')) {
        // Si no hay registros MX, verificar al menos registros A
        if (!checkdnsrr($dominio, 'A')) {
            return false;
        }
    }

    return true;
}

// Ejemplos de uso:
// var_dump(validarEmail("usuario@ejemplo.com")); // true
// var_dump(validarEmail("correo-invalido"));     // false
