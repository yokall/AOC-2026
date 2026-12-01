unit module AOC::Input;

#| File -> array of lines
sub read-lines(IO() $path --> Array) is export { $path.lines.Array }

#| File -> 2D array of characters
sub read-grid(IO() $path --> Array) is export {
    $path.lines.map(*.comb.Array).Array
}

#| File -> list of ints (one per line)
sub read-ints(IO() $path --> Array) is export { $path.lines.map(*.Int).Array }

#| File -> blank-line separated paragraphs, each an array of lines
sub read-paragraphs(IO() $path --> Array) is export {
    $path.slurp.split(/\n\s*\n/, :skip-empty).map(*.lines.Array).Array
}

#| Same parsers, but from a string (handy in tests)
sub lines-of(Str $s --> Array) is export { $s.trim-trailing.lines.Array }
sub grid-of(Str $s --> Array) is export { $s.trim-trailing.lines.map(*.comb.Array).Array }