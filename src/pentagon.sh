function random_range {
    local min=$1
    local max=$2
    
    echo $(( min + RANDOM % (max - min + 1) ))
}

progress=0


while (( progress < 100 )); do
    limit=$(( progress + 20 ))

    if (( limit > 100 )); then
        limit=100
    fi

    progress=$( random_range $(( progress + 1 )) $limit )

    echo "Pentagon hack progress: $progress%"

    sleep 1
done

if (( $( random_range 1 30 ) > 20 )); then
    echo "Pentagon hack: Completed successfully."
    
else
    echo "Pentagon hack: Failed."
fi
