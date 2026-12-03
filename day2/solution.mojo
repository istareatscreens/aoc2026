from shared.helpers import (
    is_test_mode,
    read_input_lines,
    print_solution_1,
    print_solution_2,
)

from shared.helper_functions import swap_graphemes

comptime PATTERN = "roygbv"


def main() raises:
    var test_mode = is_test_mode()
    var instructions = read_input_lines(test_mode)[0]

    # print(instructions)
    print_solution_1(move_robot(instructions, PATTERN))
    print_solution_2(move_robot(instructions, PATTERN, True))


def get_distance_and_position(
    track_pattern: String,
    current_pos: Int,
    instruction_index: Int,
    instructions: String,
) -> Tuple[Int, Int]:
    var distance = 0
    var max_length = track_pattern.byte_length()
    var found_next_pos = track_pattern.find(
        instructions[grapheme=instruction_index]
    )

    # Same instruction
    if found_next_pos == current_pos:
        # current_pos stays the same
        # previous_pos stays the same
        return (6, current_pos)

    # Different instruction in next pattern
    if found_next_pos > current_pos:
        distance = found_next_pos - current_pos

    # Different instruction in same pattern
    # ((index max) - current pos) + next pos
    if found_next_pos < current_pos:
        distance = ((max_length) - current_pos) + found_next_pos

    return (distance, found_next_pos)


def move_robot(
    mut instructions: String,
    track_pattern: String,
    dynamic_positioning: Bool = False,
) -> Int:
    var current_pos: Int = 0
    var distance: Int = 0
    var full_insturctions = PATTERN

    for i in range(instructions.count_graphemes()):
        if dynamic_positioning and (instructions.byte_length() != (i + 1)):
            var max_distance = -1
            var swap_instruction_loc_index: Int = -1
            for instruction in full_insturctions:
                var instruction_loc_index = instructions.find(
                    instruction, (i + 1)
                )
                # Handle case where instruction is no longer available
                if instruction_loc_index == -1:
                    continue
                var calc_distance, _ = get_distance_and_position(
                    track_pattern, current_pos, 0, String(instruction)
                )
                if calc_distance > max_distance:
                    max_distance = calc_distance
                    swap_instruction_loc_index = instruction_loc_index

            instructions = swap_graphemes(
                instructions, i, swap_instruction_loc_index
            )

        var additional_distance, new_current_pos = get_distance_and_position(
            track_pattern, current_pos, i, instructions
        )
        distance += additional_distance
        current_pos = new_current_pos

    return distance
