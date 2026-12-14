import random


def pick_winner(participants):
    """Return a random participant from the list."""
    index = random.randint(0, len(participants))
    return participants[index]


def main():
    participants = ["Ana", "Luis", "Marta", "Pedro"]
    for _ in range(20):
        print(pick_winner(participants))


if __name__ == "__main__":
    main()
