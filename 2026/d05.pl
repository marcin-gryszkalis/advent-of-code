#!/usr/bin/perl
use warnings;
use strict;
use feature qw/state signatures say multidimensional/;
use File::Slurp;
use Data::Dumper;
use List::Util qw/min max first sum sum0 product all any uniq head tail reduce pairs pairmap pairgrep pairfirst pairkeys pairvalues zip mesh/;
use List::MoreUtils qw/firstidx frequency mode pairwise slide minmax minmaxstr/;
use Algorithm::Combinatorics qw/combinations permutations variations variations_with_repetition/;
use POSIX qw/ceil floor/;
use Clone qw/clone/;
$; = ',';

my $f = read_file(\*STDIN, chomp => 1);

$f =~ s/[\[\]]//g;
my @bs = split/\s+/, $f;

my %found = (0 => 1);
my %found_stage1 = (0 => 1);

my @s = (0);
my @sl = (1);

while (@s)
{
    my $v0 = shift(@s);
    my $lvl = shift(@sl);

    for (@bs)
    {
        my $v = $v0;

        if (/^\d+$/)
        {
            $v = $v.$_;
        }
        elsif (/^\*(\d+)/)
        {
            $v *= $1;
        }
        elsif (/^\/(\d+)/)
        {
            $v /= $1;
        }
        elsif (/^(\d+)->(\d+)/)
        {
            my ($m,$n) = ($1,$2);
            $v =~ s/$m/$n/g;
        }
        elsif (/oct/)
        {
            $v = sprintf("%o", $v);
        }
        elsif (/bksp/)
        {
            $v =~ s/.$//;
        }
        else
        {
            die "invalid button";
        }

        $v = int("0$v");

        next if $found{$v} or length($v) > 4;

        $found_stage1{$v} = $lvl if !exists $found_stage1{$v} && $lvl < 4;
        $found{$v} = 1;

        push(@s, $v);
        push(@sl, $lvl + 1);
    }
}

say "Stage 1: ", sum keys %found_stage1;
say "Stage 2: ", sum keys %found;

