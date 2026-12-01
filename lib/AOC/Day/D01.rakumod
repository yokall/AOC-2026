unit module AOC::Day::D01;

# Pairs of value => count, most common first (ties broken by larger value first)
my sub ranked(@lines) {
    @lines.map(*.Int).Bag.sort({ (-.value, -.key) })
}

our sub part1(@lines) {
    [*] ranked(@lines).head(3).map(*.key)
}

our sub part2(@lines) {
    [*] ranked(@lines).tail(3).map(*.key)
}
