def average(values):
    """Return the average of a list of numbers, or None if it is empty."""
    if not values:
        return None
    return sum(values) / len(values)


def report(grades):
    """Print the average grade of each student."""
    for student, scores in grades.items():
        result = average(scores)
        if result is None:
            print("{}: N/A".format(student))
        else:
            print("{}: {:.1f}".format(student, result))


def main():
    grades = {
        "Alice": [90, 85, 77],
        "Bob": [70, 65],
        "Carla": [],
    }
    report(grades)


if __name__ == "__main__":
    main()
