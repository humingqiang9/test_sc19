#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = ('apple', 'banana', 'cherry', 'date', 'elderberry');

# Manipular el array: añadir un elemento
push @array, 'fig';

# Manipular el array: eliminar un elemento aleatorio
my $random_index = int(rand(@array));
splice(@array, $random_index, 1);

# Manipular el array: ordenar alfabéticamente
@array = sort @array;

# Generar un nombre de archivo aleatorio
my $random_filename = 'array_output_' . int(rand(10000)) . '.txt';

# Abrir el archivo para escribir
open my $fh, '>', $random_filename or die "No se puede abrir el archivo '$random_filename': $!";

# Escribir el array manipulado en el archivo
foreach my $element (@array) {
    print $fh "$element\n";
}

# Cerrar el archivo
close $fh;

print "Array manipulado guardado en: $random_filename\n";
print "Contenido del array:\n";
foreach my $element (@array) {
    print "  $element\n";
}