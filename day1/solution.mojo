from std.sys import argv
from shared.helper_functions import (
    readInputLines,
    printSolution1,
    printSolution2,
)


def main() raises:
    var args = argv()
    var test_mode = Int(args[1]) if len(args) > 1 else 0
    var lines = readInputLines(".", test_mode)

    var id_counts: Dict[Int, Int] = {}
    for line in lines:
        var id = Int(line)
        if id not in id_counts:
            id_counts[Int(line)] = 1
            continue
        id_counts[id] += 1

    var count_ids: Dict[Int, List[Int]] = {}
    for id_count in id_counts.items():
        if id_count.value in count_ids:
            count_ids[id_count.value].append(id_count.key)
            continue
        count_ids[id_count.value] = [id_count.key]

    var values: List[Int] = []
    for value in count_ids.keys():
        values.append(value)

    sort(values)

    var first = values[len(values) - 1]
    var second = values[len(values) - 2]

    printSolution1(
        count_ids[first][0] * count_ids[second][0] * count_ids[second][1]
    )

    var leastFirst = values[0]
    var leastSecond = values[1]

    printSolution2(
        count_ids[leastFirst][0]
        * count_ids[leastFirst][1]
        * count_ids[leastSecond][0]
    )
