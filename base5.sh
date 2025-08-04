base5_to_decimal() {
    base5=$1
    decimal=0
    length=${#base5}
    
    for ((i = 0; i < length; i++)); do
        digit=${base5:$i:1}
        decimal=$((decimal + digit * 5 ** (length - i - 1)))
    done
    
    echo "Decimal: $decimal"
}

# Read user input
read -p "Enter a number: " num
base5_to_decimal $num
