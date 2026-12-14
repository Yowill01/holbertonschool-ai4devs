def last_n(items, n):
    """Return the last n items of a list."""
    if n <= 0:
        return []
    start = len(items) - n + 1
    return items[start:]


def main():
    numbers = [10, 20, 30, 40, 50]
    print(last_n(numbers, 2))
    print(last_n(numbers, 5))
    print(last_n(numbers, 1))


if __name__ == "__main__":
    main()
