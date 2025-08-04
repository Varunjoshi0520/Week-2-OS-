is_palindrome() {
    number=$1
    reversed=0
    original=$number

    while [ $number -gt 0 ]; do
        remainder=$((number % 10))
        reversed=$((reversed * 10 + remainder))
        number=$((number / 10))
    done

    if [ $reversed -eq $original ]; then
        echo "$original is a palindrome."
    else
        echo "$original is not a palindrome."
    fi
}
read -p "Enter a palindrome number: " num
is_palindrome $num
