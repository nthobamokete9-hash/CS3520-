#include <iostream>
using namespace std;

int main() {
    int dayNum;

    // Array of Sesotho day names
    string days[7] = {
        "Mantaha",     // Monday
        "Labobeli",    // Tuesday
        "Laboraro",    // Wednesday
        "Labone",      // Thursday
        "Labohlano",   // Friday
        "Moqebelo",    // Saturday
        "Sontaha"      // Sunday
    };


    cout << "Enter a number (1-7): ";
    cin >> dayNum;


    if (dayNum < 1 || dayNum > 7) {
        cout << "Error: Invalid input. Please enter 1-7." << endl;
        return 0; // exit program
    }

    // Print the corresponding day
    cout << days[dayNum - 1] << endl;

    return 0;
}
