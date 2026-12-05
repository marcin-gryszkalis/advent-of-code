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

my $stage1 = 0;
my $stage2 = 0;

$f =~ s/[\[\]]//g;
my @b = split/\s+/, $f;
# scalar context gives an iterator

my %found;
for my $psh (1..3)
{
    my $it = variations_with_repetition(\@b, $psh);

    my $i = 0;
    while (my $bs = $it->next)
    {
        my $v = 0;

        for my $b (@$bs)
        {
            if ($b =~ /^\d+$/)
            {
                $v = $v.$b;
            }
            elsif ($b =~ /^\*(\d+)/)
            {
                $v = $v * $1;
            }
            elsif ($b =~ /^\/(\d+)/)
            {
                $v = $v / $1;
            }
            elsif ($b =~ /^(\d+)->(\d+)/)
            {
                my ($a,$b) = ($1,$2);
                $v =~ s/$a/$b/g;
            }
            elsif ($b =~ /oct/)
            {
                $v = sprintf("%o", $v);
            }
            elsif ($b =~ /bksp/)
            {
                $v =~ s/.$//;
            }
            else
            {
                die "invalid button";
            }

            $v = int("0$v");
        }

        say "$psh $i: ".join(" ", @$bs)." = $v";

        $i++;

        $found{$v} = 1;
    }
}

$stage1 = sum keys %found;
say "Stage 1: ", $stage1;
say "Stage 2: ", $stage2;