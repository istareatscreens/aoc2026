from shared.helpers import (
    is_test_mode,
    read_input_lines,
    print_solution_1,
    print_solution_2,
)

from shared.helper_functions import (
    safeAccessIndex,
    split2dArrayString,
    print2d,
    ACCESS_ERROR,
)

comptime TREE = "#"
comptime GROUND = "."


def main() raises:
    var test_mode = is_test_mode()
    var lines = read_input_lines(test_mode)
    var map = split2dArrayString(lines)

    var solution_p1 = 0

    for i in range(0, len(map)):
        for j in range(0, len(map[i]) - 1):
            for k in range(j + 1, len(map[i])):
                if is_square(map, i, j, k):
                    solution_p1 += 1

    print_solution_1(solution_p1)

    var solution_p2 = 0

    for i in range(len(map)):
        for j in range(len(map[i])):
            for k in range(len(map)):
                for m in range(len(map[k])):
                    if i == k and j == m or (k - i) == 0 and (m - j) == 0:
                        continue

                    var dr = k - i
                    var dc = m - j
                    var r3 = i - dc
                    var c3 = j + dr
                    var r4 = k - dc
                    var c4 = m + dr
                    if (
                        (k < i or (k == i and m < j))
                        or (r3 < i or (r3 == i and c3 < j))
                        or (r4 < i or (r4 == i and c4 < j))
                    ) or (
                        not (in_bounds(r3, c3, map) and in_bounds(r4, c4, map))
                    ):
                        continue

                    var contains_only_trees = True
                    for point in [
                        map[i][j],
                        map[k][m],
                        map[r3][c3],
                        map[r4][c4],
                    ]:
                        if point != TREE:
                            contains_only_trees = False
                            break
                    if contains_only_trees and is_square_of_any_rotation(
                        (i, j), (k, m), (r3, c3), (r4, c4)
                    ):
                        solution_p2 += 1

    print_solution_2(solution_p2)


def square_distance(x: Tuple[Int, Int], y: Tuple[Int, Int]) -> Int:
    var diff_row = x[0] - y[0]
    var diff_col = x[1] - y[1]
    return (diff_row**2) + (diff_col**2)


def in_bounds(row: Int, col: Int, map: List[List[String]]) -> Bool:
    return 0 <= row < len(map) and 0 <= col < len(map[row])


def is_square_of_any_rotation(
    p1: Tuple[Int, Int],
    p2: Tuple[Int, Int],
    p3: Tuple[Int, Int],
    p4: Tuple[Int, Int],
) -> Bool:
    var distances = [
        square_distance(p1, p2),
        square_distance(p1, p3),
        square_distance(p1, p4),
        square_distance(p2, p3),
        square_distance(p2, p4),
        square_distance(p3, p4),
    ]
    sort(distances)
    return (
        distances[0] > 0
        and distances[0] == distances[1] == distances[2] == distances[3]
        and distances[4] == distances[5] == 2 * distances[0]
    )


def is_square(
    map: List[List[String]],
    i: Int,
    j: Int,
    k: Int,
) -> Bool:
    var distance = k - j
    return (
        safeAccessIndex([i, j], map) == TREE
        and safeAccessIndex([i, k], map) == TREE
        and safeAccessIndex([i + distance, j], map) == TREE
        and safeAccessIndex([i + distance, k], map) == TREE
    )
