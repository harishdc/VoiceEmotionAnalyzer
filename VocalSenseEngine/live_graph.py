import matplotlib
matplotlib.use("TkAgg")   # Important for macOS GUI

import matplotlib.pyplot as plt
import time
import os

def main():
    plt.ion()
    fig, ax = plt.subplots()

    timestamps = []
    values = []

    last_size = 0

    def get_color(conf):
        if conf >= 0.90:
            return "green"
        elif conf >= 0.70:
            return "blue"
        elif conf >= 0.50:
            return "yellow"
        elif conf >= 0.25:
            return "orange"
        else:
            return "red"

    plt.show(block=False)
    print("📊 Graph viewer running... waiting for updates...")

    while True:
        if os.path.exists("confidence_log.txt"):

            with open("confidence_log.txt", "r") as f:
                lines = f.readlines()

            if len(lines) != last_size:
                last_size = len(lines)
                values = [float(x.strip()) for x in lines]
                timestamps = list(range(len(values)))

                colors = [get_color(v) for v in values]

                ax.clear()
                ax.scatter(timestamps, values, c=colors, s=60)
                ax.plot(timestamps, values, color="black", linewidth=1)

                ax.set_ylim(0, 1)
                ax.set_title("Live Emotion Confidence")
                ax.set_xlabel("Update #")
                ax.set_ylabel("Confidence")

                fig.canvas.draw()
                fig.canvas.flush_events()

        time.sleep(0.3)

if __name__ == "__main__":
    main()
