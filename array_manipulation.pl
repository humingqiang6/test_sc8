#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an initial array
my @array = ('apple', 'banana', 'cherry', 'date', 'elderberry', 'fig', 'grape');

print "Original array: " . join(", ", @array) . "\n";

# Manipulate the array in several ways
# 1. Add elements
push @array, 'honeydew', 'kiwi';

# 2. Remove an element
my $removed = pop @array;

# 3. Sort the array
@array = sort @array;

# 4. Reverse the array
@array = reverse @array;

# 5. Shuffle the array
@array = shuffle @array;

print "Manipulated array: " . join(", ", @array) . "\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Open file and write the array
open my $fh, '>', $random_filename or die "Could not open file '$random_filename' $!";
print $fh "Array after manipulations:\n";
print $fh join(", ", @array);
print $fh "\n";
close $fh;

print "Array saved to file: $random_filename\n";