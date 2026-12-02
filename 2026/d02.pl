#!/usr/bin/perl
use warnings;
use strict;
use feature qw/state signatures say multidimensional/;
use File::Slurp;
use Data::Dumper;
use List::Util qw/min max first sum sum0 product all any uniq head tail reduce pairs pairmap pairgrep pairfirst pairkeys pairvalues zip mesh/;
use List::MoreUtils qw/firstidx frequency mode pairwise slide minmax minmaxstr/;
# use Algorithm::Combinatorics qw/combinations permutations variations/;
use POSIX qw/ceil floor/;
use Clone qw/clone/;
$; = ',';

my @f = read_file(\*STDIN, chomp => 1);

my %dist;
my $p = "roygbv";
my $dp = $p x 2;
my @pe = split(//, $p);
for my $a (@pe)
{
    for my $b (@pe)
    {
        $dp =~ m/$a.*?$b/;
        $dist{$a,$b} = length($&) - 1;
    }
}

for my $code (@f)
{
    my @c = split(//, $code);

    my $stage1 = 0;
    my $x = 'r';
    while (my $y = shift @c)
    {
        $stage1 += $dist{$x,$y};
        $x = $y;
    }

    say "Stage 1 ($code): ", $stage1;
}

for my $code (@f)
{
    my %cfrq = frequency split(//, $code);

    my $stage2 = 0;
    my $x = 'r';
    my $fs = '';
    while (%cfrq)
    {
        my $y = (sort { $dist{$x,$b} <=> $dist{$x,$a} } keys %cfrq)[0];
        $stage2 += $dist{$x,$y} + length($p) * ($cfrq{$y} - 1);
        $fs .= $y;
        delete $cfrq{$y};
        $x = $y;
    }

    say "Stage 2 ($code -> $fs): ", $stage2;
}
