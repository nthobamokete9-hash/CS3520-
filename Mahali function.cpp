#include <iostream>
using namespace std;

int main() {
    int n;

    // Ask the user for height
    cout << "Enter height n: ";
    cin >> n;

    // Outer loop: goes from 1 up to n (rows)
    for (int i = 1; i <= n; i++) {
        // Print leading spaces (to center the triangle)
        for (int space = 1; space <= n - i; space++) {
            cout << " ";
        }

        // Print stars (odd count: 1, 3, 5, ...)
        for (int j = 1; j <= (2 * i - 1); j++) {
            cout << "*";
        }

        // Move to next line after each row
        cout << endl;
    }

    return 0; // Exit program
}
