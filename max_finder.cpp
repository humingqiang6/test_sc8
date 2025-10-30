#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "output_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate 10 random characters
    for (int i = 0; i < 10; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt";
    return result;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    if (arr.empty()) {
        std::cout << "Array is empty!" << std::endl;
        return 1;
    }
    
    // Find maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element in the array: " << maxElement << std::endl;
    
    // Generate random file name
    std::string fileName = generateRandomFileName();
    
    // Write the maximum element to the file
    std::ofstream outFile(fileName);
    if (outFile.is_open()) {
        outFile << "Maximum element in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Result saved to file: " << fileName << std::endl;
    } else {
        std::cout << "Unable to open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}