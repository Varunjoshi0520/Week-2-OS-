decimal_to_base5() {
    number=$1
    base5=""
    
    while [ $number -gt 0 ]; do
        base5=$((number % 5))$base5
        number=$((number / 5))
    done

    echo "Base 5: $base5"
}
read -p "Enter a decimal: " num
decimal_to_base5 $num
