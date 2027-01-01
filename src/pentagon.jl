progress = 0


while progress < 100
    limit = min(progress + 20, 100)
    global progress = rand((progress + 1):limit)
    
    println("Pentagon hack progress: $progress%")
    
    sleep(1)
end

if rand(1:30) > 20
    println("Pentagon hack: Completed successfully.")
else
    println("Pentagon hack: Failed.")
end


