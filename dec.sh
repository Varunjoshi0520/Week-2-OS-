decimal_to_binary() {
    number=$1
    binary=""
    
    while [ $number -gt 0 ]; do
        binary=$((number % 2))$binary
        number=$((number / 2))
    done

    echo "Binary: $binary"
}
read -p "Enter a decimal: " num
decimal_to_binary $num
