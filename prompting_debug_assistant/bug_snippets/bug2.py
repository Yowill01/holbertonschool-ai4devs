def average(values):
    """Return the average of a list of numbers."""
    return sum(values) / len(values)


def report(grades):
    """Print the average grade of each student."""
    for student, scores in grades.items():
        print("{}: {:.1f}".format(student, average(scores)))


def main():
    grades = {
        "Alice": [90, 85, 77],
        "Bob": [70, 65],
        "Carla": [],
    }
    report(grades)


if __name__ == "__main__":
    main()
