#!/usr/bin/perl
use warnings;
use strict;
use feature qw/state signatures say multidimensional/;
use File::Slurp;
use Data::Dumper;
use List::Util qw/min max first sum sum0 product all any uniq head tail reduce pairs pairmap pairgrep pairfirst pairkeys pairvalues zip mesh shuffle sample/;
use List::MoreUtils qw/firstidx frequency mode pairwise slide minmax minmaxstr/;
# use Algorithm::Combinatorics qw/combinations permutations variations/;
use POSIX qw/ceil floor/;
use Clone qw/clone/;
$; = ',';

my $expect;
$expect->{1}->{col} = 47;
$expect->{1}->{row} = 30;
$expect->{2}->{col} = 29;
$expect->{2}->{row} = 59;
$expect->{3}->{col} = 56;
$expect->{3}->{row} = 35;
my $stage2search = 2026;

# for test case
# $expect->{1}->{col} = 11;
# $expect->{1}->{row} = 20;
# $expect->{2}->{col} = 10;
# $expect->{2}->{row} = 22;
# $expect->{3}->{col} = 12;
# $expect->{3}->{row} = 20;
# $stage2search = 7;

my @f = read_file(\*STDIN, chomp => 1);

my $stage1 = 0;
my $stage2 = 0;

my $r;
for (@f)
{
    my @a=split/\D/;
    my $q = shift @a;
    for (@a)
    {
        $r->{$q}->{$_} = 1;
        $r->{$_}->{$q} = 1;
    }
}

my $uniqv = scalar keys %$r;
my $side = sqrt($uniqv);
my $middle = int($side/2);

while (1) # use randomization until we find proper alignment ;)
{

    my $start = sample(1, grep { scalar keys %{$r->{$_}} == 2 } keys %$r);

    my %found;

    my @q = ($start);

    my $prev;
    my $next;
    while (@q)
    {
        my $e = shift @q;
        next if exists $found{$e};
        $found{$e} = 1;

        my @p = grep { exists $found{$_} } keys %{$r->{$e}};
        my @n = grep { not exists $found{$_} } keys %{$r->{$e}};

        $prev->{$e}->{$_} = 1 for @p;
        $next->{$e}->{$_} = 1 for @n;
        push(@q, @n);
    }

    %found = ($start => 1);

    my $pos;
    $pos->{$start}->{col} = 0;
    $pos->{$start}->{row} = 0;

    # first 2 nexts are special, they can be swapped without consequence
    my @n1 = keys %{$next->{$start}};
    $found{$n1[0]} = $found{$n1[1]} = 1;
    $pos->{$n1[0]}->{col} = 0;
    $pos->{$n1[0]}->{row} = 1;
    $pos->{$n1[1]}->{col} = 1;
    $pos->{$n1[1]}->{row} = 0;

    @q = ();
    push(@q, keys %{$next->{$n1[0]}}, keys %{$next->{$n1[1]}});

    while (@q)
    {
        my $e = shift @q;
        next if exists $found{$e};
        $found{$e} = 1;

        if (scalar keys %{$prev->{$e}} == 1) # on the edge
        {
            my $pe = (keys %{$prev->{$e}})[0];
            if ($pos->{$pe}->{row} == 0)
            {
                $pos->{$e}->{row} = 0;
                $pos->{$e}->{col} = $pos->{$pe}->{col} + 1;
            }
            else
            {
                $pos->{$e}->{row} = $pos->{$pe}->{row} + 1;
                $pos->{$e}->{col} = 0;
            }

        }
        else
        {
            my $pe1 = (keys %{$prev->{$e}})[0];
            my $pe2 = (keys %{$prev->{$e}})[1];
            $pos->{$e}->{row} = max($pos->{$pe1}->{row}, $pos->{$pe2}->{row});
            $pos->{$e}->{col} = max($pos->{$pe1}->{col}, $pos->{$pe2}->{col});
        }

        push(@q, keys %{$next->{$e}});

        $stage1 = $e if $pos->{$e}->{col} == $middle && $pos->{$e}->{row} == $middle;
    }

    my $dcol = $expect->{1}->{col} - $pos->{1}->{col};
    my $drow = $expect->{1}->{row} - $pos->{1}->{row};

    $stage2 = join(",", $pos->{$stage2search}->{col} + $dcol,$pos->{$stage2search}->{row} + $drow);
    last if
        all {
            $pos->{$_}->{col} + $dcol == $expect->{$_}->{col} &&
            $pos->{$_}->{row} + $drow == $expect->{$_}->{row}
        } (1..3);

}

say "Stage 1: $stage1";
say "Stage 2: $stage2";
