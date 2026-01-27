#!/usr/bin/perl
use strict;
use warnings;

# Check if a file path was provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists and is readable
unless (-r $filename) {
    die "Error: Cannot read file '$filename'\n";
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!\n";

# Hash to store word frequencies
my %word_freq;

# Read the file line by line
while (my $line = <$fh>) {
    # Remove trailing newline
    chomp $line;
    
    # Split the line into words (split on whitespace)
    my @words = split(/\s+/, $line);
    
    # Count each word
    foreach my $word (@words) {
        # Optionally, you can remove punctuation and convert to lowercase
        # $word =~ s/[^\w\s]//g;  # Remove punctuation
        # $word = lc($word);       # Convert to lowercase
        
        $word_freq{$word}++;
    }
}

close($fh);

# Print the word frequencies
print "Word Frequencies:\n";
print "-----------------\n";

# Sort words alphabetically and print with their counts
foreach my $word (sort keys %word_freq) {
    print "$word: $word_freq{$word}\n";
}

print "\nTotal unique words: " . scalar(keys %word_freq) . "\n";