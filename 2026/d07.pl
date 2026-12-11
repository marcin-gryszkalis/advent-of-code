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

my $coord;
my $walk;
my $between;

for (@f)
{
    if (/(\S+) is at (\d+),(\d+)/)
    {
        $coord->{$1}->{x} = $2;
        $coord->{$1}->{y} = $3;
    }
    elsif (/(\S+) is ([+-]\d+),([+-]\d+) from (\S+)/)
    {
        $walk->{$1}->{from} = $4;
        $walk->{$1}->{x} = $2;
        $walk->{$1}->{y} = $3;

        $walk->{$4}->{from} = $1;
        $walk->{$1}->{x} = -$2;
        $walk->{$1}->{y} = -$3;

    }
    elsif (/(\S+) is between (\S+) and (\S+)/)
    {
        $between->{$1}->{a} = $2;
        $between->{$1}->{b} = $3;
    }
    else
    {
        die $_;
    }
}

sub loc($e)
{
    say "LOC($e)";
    if (exists $coord->{$e})
    {
        return $coord->{$e}
    }
    elsif (exists $walk->{$e})
    {
        my $o = loc($walk->{$e}->{from});
        $coord->{$e}->{x} = $o->{x} + $walk->{$e}->{x};
        $coord->{$e}->{y} = $o->{y} + $walk->{$e}->{y};
        return $coord->{$e};
    }
    elsif (exists $between->{$e})
    {
        my $o = loc($between->{$e}->{a});
        my $p = loc($between->{$e}->{b});
        $coord->{$e}->{x} = abs($o->{x} + $p->{x}) / 2;
        $coord->{$e}->{y} = abs($o->{y} + $p->{y}) / 2;
        return $coord->{$e};
    }
    else
    {
        die "unknown node: $e";
    }
}


$stage1 = loc('SHOVEL');
$stage2 = loc('NQMQK');
#print Dumper $coord;

say "Stage 1: $stage1->{x},$stage1->{y}";
say "Stage 2: $stage2->{x},$stage2->{y}";