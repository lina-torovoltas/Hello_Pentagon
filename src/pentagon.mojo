from std.random import seed, random_si64
from std.time import sleep



def main():
    seed()
    var progress: Int64 = 0

    while progress < 100:
        var limit = min(progress + 20, 100)
        progress = random_si64(progress + 1, limit)

        print(t"Pentagon hack progress: {progress}%")

        sleep(1.0)

    if random_si64(1, 30) > 20:
        print("Pentagon hack: Completed successfully.")
    
    else:
        print("Pentagon hack: Failed.")
