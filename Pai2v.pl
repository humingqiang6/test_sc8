#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename was provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # Using \s+ to split on one or more whitespace characters
    # Using regex to extract only word characters (a-z, A-Z, 0-9, and underscore)
    my @words = $line =~ /\b\w+\b/g;
    
    foreach my $word (@words) {
        # Convert to lowercase for case-insensitive counting
        $word = lc($word);
        $word_count{$word}++;
    }
}

# Close the file handle
close($fh);

# Print the word frequencies in descending order of frequency
print "Word frequencies in '$filename':\n";
print "-" x 40 . "\n";

# Sort by frequency (descending) and then alphabetically for ties
foreach my $word (sort { $word_count{$b} <=> $word_count{$a} || $a cmp $b } keys %word_count) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}

print "\nTotal unique words: " . scalar(keys %word_count) . "\n";
print "Total words: " . (sum(values %word_count)) . "\n";

# Helper function to sum values
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}