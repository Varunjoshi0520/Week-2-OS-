
is_armstrong() {
    number=$1
    sum=0
    original=$number
    length=${#number}

    while [ $number -gt 0 ]; do
        remainder=$((number % 10))
        sum=$((sum + remainder ** length))
        number=$((number / 10))
    done

    if [ $sum -eq $original ]; then
        echo "$original is an Armstrong number."
    else
        echo "$original is not an Armstrong number."
    fi
}
read -p "Enter a number: " num
is_armstrong $num
