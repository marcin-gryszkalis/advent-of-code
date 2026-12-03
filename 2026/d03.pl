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

my $x = 0;
my $y = 0;
my $t;

for (@f)
{
    $x = 0;
    for my $v (split//)
    {
        $t->{$x,$y} = $v;
        $x++;
    }
    $y++;
}

my $h = $y;
my $w = length($f[0]);
my $maxy = $h - 1;
my $maxx = $w - 1;


for my $sx (0..$maxx-1)
{
    for my $sy (0..$maxy-1)
    {
        next unless $t->{$sx,$sy} eq '#';

        #for my $i (1..min($maxy-$sy, $maxx-$sx))
        for my $i (1..(($maxy-$sy) + ($maxx-$sx)))
        {
            for my $j (0..$i-1)
            {
                my $d1 = $i - $j; # dist on straight
                my $d2 = $j;      # dist after rotation

                my $dx2 = $d1;
                my $dy2 = $d2;
                my $x2 = $sx + $dx2;
                my $y2 = $sy + $dy2;

                my $dx3 = -$d2;
                my $dy3 = $d1;
                my $x3 = $x2 + $dx3;
                my $y3 = $y2 + $dy3;

                my $dx4 = -$d1;
                my $dy4 = -$d2;
                my $x4 = $x3 + $dx4;
                my $y4 = $y3 + $dy4;

                next if $x2 < 0 || $x2 > $maxx;
                next if $x3 < 0 || $x3 > $maxx;
                next if $x4 < 0 || $x4 > $maxx;
                next if $y2 < 0 || $y2 > $maxy;
                next if $y3 < 0 || $y3 > $maxy;
                next if $y4 < 0 || $y4 > $maxy;

                if (
                    $sx == 0 && $sy == 0 && $i == 4
                )
                {
                    say "$sx/$sy/$i/$j :: $x2,$y2=$t->{$x2,$y2} | $x3,$y3=$t->{$x3,$y3} | $x4,$y4=$t->{$x4,$y4}";
                }

                next unless
                    $t->{$x2,$y2} eq '#' &&
                    $t->{$x3,$y3} eq '#' &&
                    $t->{$x4,$y4} eq '#';

                $stage1++ if $j == 0;
                $stage2++;
            }
        }

    }
}





say "Stage 1: ", $stage1;
say "Stage 2: ", $stage2;