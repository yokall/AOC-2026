unit module AOC::Grid;

constant @DIRS4 = (0,1), (1,0), (0,-1), (-1,0);
constant @DIRS8 = (-1,-1), (-1,0), (-1,1), (0,-1), (0,1), (1,-1), (1,0), (1,1);

sub in-bounds(@grid, Int $r, Int $c --> Bool) is export {
    0 <= $r < @grid.elems && 0 <= $c < @grid[$r].elems
}

sub neighbours4(@grid, Int $r, Int $c) is export {
    @DIRS4.map(-> ($dr, $dc) { ($r + $dr, $c + $dc) })
          .grep(-> ($nr, $nc) { in-bounds(@grid, $nr, $nc) })
}

sub neighbours8(@grid, Int $r, Int $c) is export {
    @DIRS8.map(-> ($dr, $dc) { ($r + $dr, $c + $dc) })
          .grep(-> ($nr, $nc) { in-bounds(@grid, $nr, $nc) })
}

#| All (row, col) positions holding a given value
sub find-all(@grid, $needle) is export {
    gather for @grid.kv -> $r, @row {
        for @row.kv -> $c, $v { take ($r, $c) if $v eq $needle }
    }
}