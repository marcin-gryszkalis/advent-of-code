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

my @l = ();
for (@f)
{
    $x = 0;
    for my $v (split//)
    {
        $t->{$x,$y} = $v;
        push(@l, {x => $x, y => $y}) if $v eq '#';
        $x++;
    }
    $y++;
}

my $h = $y;
my $w = length($f[0]);
my $maxy = $h - 1;
my $maxx = $w - 1;

for my $i (0..$#l-1)
{
    for my $j ($i+1..$#l)
    {
        my $x1 = $l[$i]->{x};
        my $y1 = $l[$i]->{y};

        my $x2 = $l[$j]->{x};
        my $y2 = $l[$j]->{y};

        next if $x2 <= $x1 || $y2 < $y1;

        my $dx = $x2 - $x1;
        my $dy = $y2 - $y1;

        my $x3 = $x1 - $dy;
        my $y3 = $y1 + $dx;

        my $x4 = $x1 + $dx - $dy;
        my $y4 = $y1 + $dx + $dy;

        next unless
            ($t->{$x3,$y3} // '') eq '#' &&
            ($t->{$x4,$y4} // '') eq '#';

        $stage1++ if $y1 == $y2;
        $stage2++;
    }
}

say "Stage 1: ", $stage1;
say "Stage 2: ", $stage2;
