package main


import (
	"fmt"
	"math/rand"
	"time"
)



func main() {
	progress := 0

	for progress < 100 {
		limit := min(progress + 20, 100)
		progress = rand.Intn(limit - progress) + progress + 1
		
		fmt.Printf("Pentagon hack progress: %d%%\n", progress)

		time.Sleep(1 * time.Second)
	}

	if rand.Intn(30) + 1 > 20 {
		fmt.Println("Pentagon hack: Completed successfully.")
		
	} else {
		fmt.Println("Pentagon hack: Failed.")
	}
}
