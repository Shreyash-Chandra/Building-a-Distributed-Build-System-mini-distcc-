echo "--- Starting Distributed Build ---"

for file in *.c; do
    ./mini-distcc.sh "$file" &
done

wait

echo "--- Linking Final App ---"
gcc *.o -o myapp
echo "--- Success! Run ./myapp to test ---"