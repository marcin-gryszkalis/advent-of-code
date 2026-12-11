#!/usr/bin/perl
use warnings;
use strict;
use feature qw/state signatures say multidimensional/;
use File::Slurp;
use Data::Dumper;
use List::Util qw/min max first sum sum0 product all any uniq head tail reduce pairs pairmap pairgrep pairfirst pairkeys pairvalues zip mesh shuffle sample/;
use List::MoreUtils qw/firstidx frequency mode pairwise slide minmax minmaxstr/;
# use Algorithm::Combinatorics qw/combinations permutations variations variations_with_repetition/;
use POSIX qw/ceil floor/;
use Clone qw/clone/;
$; = ',';

my $code = read_file(\*STDIN, chomp => 1);
$code =~ s/\n/;\n/g;
$code =~ s/acc/\$acc/g;

my $acc = 2026;
eval $code;

my $i = 9411264-10000;
#$i = 0;
my $d = 1;
my @pos;
my $fac = 2;
my $found = 0;
while (1)
{
    $acc = $i;
    eval $code;
    say "$i $acc";
    if ($acc == 2026)
    {
        $d *= 2;
        $found = 1;
    }
    elsif ($found)
    {
        last if $d == 1;
        $d /= 2;
        shift(@pos);
        $i = $pos[0];
    }

    $i += $d;
    unshift(@pos, $i);
}
say "Stage 1: ", $acc;
