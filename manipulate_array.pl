#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with some sample data
my @array = (1..10);

print "Original array: " . join(", ", @array) . "\n";

# Manipulate the array in various ways
push @array, 11;  # Add element to end
print "After push: " . join(", ", @array) . "\n";

unshift @array, 0;  # Add element to beginning
print "After unshift: " . join(", ", @array) . "\n";

pop @array;  # Remove last element
print "After pop: " . join(", ", @array) . "\n";

shift @array;  # Remove first element
print "After shift: " . join(", ", @array) . "\n";

# Shuffle the array
@array = shuffle(@array);
print "After shuffle: " . join(", ", @array) . "\n";

# Reverse the array
@array = reverse @array;
print "After reverse: " . join(", ", @array) . "\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the file
open my $fh, '>', $random_filename or die "Could not open file '$random_filename' $!";
print $fh "Final array: " . join(", ", @array) . "\n";
close $fh;

print "Array saved to file: $random_filename\n";