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
    my @c = split(//, $code);

    my $stage2 = 0;
    my $a = 'r';

    my $fc = scalar(@c);
    my $fs = '';
    R: while ($fc > 0)
    {
        for my $d (reverse(1..6))
        {
            for my $i (0..$#c)
            {
                next unless defined $c[$i];
                if ($dist{$a,$c[$i]} == $d)
                {
                    $fs .= $a = $c[$i];
                    delete($c[$i]);
                    $fc--;
                    $stage2 += $d;
                    next R;
                }
            }
        }
    }

    say "Stage 2 ($code -> $fs): ", $stage2;
}
