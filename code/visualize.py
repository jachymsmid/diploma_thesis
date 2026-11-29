import matplotlib.pyplot as plt
import numpy as np
import sys
from decimal import Decimal

def load_data(file_path):

    header = []
    data = []

    try:
        with open(file_path, 'r') as file:

            header_line = next(file).strip()
            header = header_line.split(" ")

            for line in file:
                line = line.strip()
                # decimal type preserves floating points
                data.append(Decimal(line))

            return header,data

    except FileNotFoundError:
        print(f"Error: The file at {file_path} was not found.")
        return 0.0
    except ValueError:
        print(f"Error: Could not parse data in {file_path}. Ensure it is numbers separated by a comma.")
        return 0.0


def main():

    # user supplied data file
    if len(sys.argv) > 1:
        path = str(sys.argv[1])
    else:
        path = "data.dat"

    # read file and parse data
    file = load_data(path)
    header = file[0]
    data = file[1]

    # create x values
    x = np.arange(float(header[0]), float(header[1]), float(header[2]))

    # plot the data
    plt.plot(x,data)
    plt.show()

if __name__ == "__main__":
    main()
