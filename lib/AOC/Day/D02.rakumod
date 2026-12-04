unit module AOC::Day::D02;

my constant @COLOURS = <r o y g b v>;
my constant %POS     = @COLOURS.antipairs;
my constant $N   = 6;

# Total distance for one robot program, starting at red
our sub distance(Str $program --> Int) {
    my $total = 0;
    my $pos   = 0;
    for $program.trim.comb -> $colour {
        my $next = %POS{$colour};
        $total += distance_between($pos, $next);
        $pos = $next;
    }
    $total
}

our sub distance_between(Int $pos1, Int $pos2 --> Int) {
    (($pos2 - $pos1 - 1) % $N) + 1
}

our sub decreasing_distance(Int $current_pos --> List) {
    my @list;
    for 0..$N-1 -> $i {
        @list.push(($current_pos - $i) % $N);
    }
    @list
}

# The input is a single line, so the program is that line.
# join tolerates a trailing blank line or a wrapped program.
our sub part1(@lines) { distance(@lines[0]) }

our sub part2(@lines) {
    my $bag = @lines[0].comb.BagHash;
    my $pos = 0;
    my $total = 0;
    while $bag {
        say "bag = $bag";
        say "total = $total";
        for decreasing_distance($pos) -> $i {
            my $next = $i;
            say 'next = ' ~ @COLOURS[$next];
            if $bag{@COLOURS[$next]} {
                my $disyance = distance_between($pos, $next);
                say "distance = $disyance";
                $total += $disyance;
                $pos = $next;
                $bag{@COLOURS[$pos]}--;
                last;
            }
        }
    }
    $total
}
