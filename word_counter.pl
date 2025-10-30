#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text - in a real scenario, this could come from a file or input
my $text = "Perl is a powerful programming language. Perl is widely used for text processing. Programming with Perl is fun. Text processing with Perl is efficient.";

# Create a hash to store word counts
my %word_count;

# Split the text into words and count them
foreach my $word (split /\s+/, $text) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;  # Remove non-word characters
    next if $word eq '';   # Skip empty strings
    
    $word = lc($word);     # Convert to lowercase
    $word_count{$word}++;
}

# Generate a random filename
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Results saved to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed. Results saved to $filename\n";