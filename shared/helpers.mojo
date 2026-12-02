from std.pathlib import Path
from std.sys import argv


def is_test_mode() -> Bool:
    """True when the first CLI arg is set and not "0" (`make dayN test=1`)."""
    var args = argv()
    return len(args) > 1 and args[1] != "0"


def read_input(test: Bool) raises -> String:
    """Read input/test or input/input (relative to the day directory)."""
    if test:
        print("TEST MODE ON")
    var file_path = Path("input") / ("test" if test else "input")
    return file_path.read_text()


def read_input_lines(test: Bool) raises -> List[String]:
    var lines = List[String]()
    for line in read_input(test).splitlines():
        lines.append(String(line))
    return lines^


def to_grid(lines: List[String]) -> List[List[String]]:
    """Split each line into a list of single-character strings."""
    var grid = List[List[String]]()
    for line in lines:
        var row = List[String]()
        for c in line.codepoint_slices():
            row.append(String(c))
        grid.append(row^)
    return grid^


def print_solution_1[T: Writable](result: T):
    print("🎄 P1 Solution: ", result, " 🎄", sep="")


def print_solution_2[T: Writable](result: T):
    print("🎄 P2 Solution: ", result, " 🎄", sep="")
