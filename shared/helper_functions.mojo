from std.os.path import join

comptime ACCESS_ERROR = "ACCESS_ERROR"


def readInputLines(path: String, test: Int) raises -> List[String]:
    if test:
        print("TEST MODE ON")
    var input_lines = List[String]()
    var filename = "test" if test else "input"
    var file_path = join(path, "input", filename)
    with open(file_path, "r") as f:
        for line in f.read().splitlines():
            input_lines.append(String(line))
    return input_lines^


def _toList(x: String) -> List[String]:
    var chars = List[String]()
    for c in x.codepoint_slices():
        chars.append(String(c))
    return chars^


def split2dArrayString(array: List[String]) -> List[List[String]]:
    return split2dArrayString[List[String]](array, _toList)


def split2dArrayString[
    T: Copyable
](array: List[String], cb: def(String) thin -> T) -> List[T]:
    var result = List[T]()
    for x in array:
        result.append(cb(x))
    return result^


def print2d[T: Writable & Copyable](lists: List[T]):
    for arr in lists:
        print(arr)


def withinRange(value: Int, range: List[Int]) -> Bool:
    return range[1] >= value and range[0] <= value


def safeAccessIndex(indices: List[Int], array: List[String]) -> String:
    var i = indices[0]
    var j = indices[1]
    if i < 0 or j < 0 or i >= len(array) or j >= array[i].byte_length():
        return ACCESS_ERROR
    return String(array[i][byte=j])


def swap_graphemes(s: String, idx1: Int, idx2: Int) -> String:
    if idx1 == idx2:
        return s

    var parts = List[String]()
    for g in s.graphemes():
        parts.append(String(g))

    var n = len(parts)
    if idx1 < 0 or idx2 < 0 or idx1 >= n or idx2 >= n:
        return s

    if idx1 != idx2:
        var tmp = parts[idx1].copy()
        parts[idx1] = parts[idx2].copy()
        parts[idx2] = tmp^

    var result = String("")
    for p in parts:
        result += p
    return result^


def printSolution1[T: Writable](result: T):
    print("🎄 P1 Solution: " + String(result) + " 🎄")


def printSolution2[T: Writable](result: T):
    print("🎄 P2 Solution: " + String(result) + " 🎄")
