#!/usr/bin/env raku
use AOC::Input;

sub MAIN(Int $day, Int :$part = 0, Str :$input) {
    my $id   = $day.fmt('%02d');
    my $name = "AOC::Day::D$id";
    my $mod  = (require ::($name));
    my @lines = read-lines($input // "inputs/$id.txt");

    for 1, 2 -> $p {
        next if $part && $part != $p;
        say "Day $id part $p: ", $mod.WHO{"&part$p"}.(@lines);
    }
}