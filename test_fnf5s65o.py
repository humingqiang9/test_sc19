def reverse_string(s):
    """Reverse a given string."""
    return s[::-1]


def test_reverse_string():
    """Test the string reversal function."""
    assert reverse_string("hello") == "olleh"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("racecar") == "racecar"
    assert reverse_string("Python") == "nohtyP"
