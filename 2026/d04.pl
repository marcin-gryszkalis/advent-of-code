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

my $stage1 = 0;
my $stage2 = 0;

for (@f)
{
    #s/\?/./g;
    my $l = length;
    my @b = split//;
    push(@b, ('?') x $l));

    BL: for my $bl (1..$l)
    {
        my @p = ('?') x $bl;
        for my $bi (0..ceil($l/$bl))
        {
            say "$bl -- $bi: ", @p;
            for my $i (0..$bl-1)
            {
                next BL if (
                    $p[$i] ne '?' &&
                    $b[$bi * $bl +$i] ne '?' &&
                    $b[$bi * $bl +$i] ne $p[$i]
                    );

                $p[$i] = $b[$bi * $bl +$i] if ($b[$bi * $bl +$i] ne '?');
            }
        }

        $stage1 += $bl;
        last;
    }
}

say "Stage 1: ", $stage1;
say "Stage 2: ", $stage2;