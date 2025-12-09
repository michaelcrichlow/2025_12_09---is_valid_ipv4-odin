/*
 * Validates whether a given string is a properly formatted IPv4 address.
 * An IPv4 address must consist of four numeric segments separated by dots,
 * with each segment ranging from 0 to 255 and no leading zeros (except for "0").
 *
 * @param s: The input string to validate as an IPv4 address.
 * @return: true if the string is a valid IPv4 address, false otherwise.
 */
is_valid_ipv4_01 :: proc(s: string) -> bool {
    if p_str.count(s, '.') != 3 {
        return false
    }

    segments := p_str.split(s, ".")
    defer delete(segments)

    if len(segments) != 4 {
        return false
    }

    for val in segments {
        if len(val) == 0 || (p_str.startswith(val, "0") && len(val) > 1) {
            return false
        }

        test_num := int_cast(val)
        if test_num < 0 || test_num > 255 {
            return false
        }
    }

    return true
}
