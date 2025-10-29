#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "output_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate 10 random characters for the filename
    for (int i = 0; i < 10; ++i) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt";
    return filename;
}

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty!");
    }
    
    int max_val = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }
    return max_val;
}

int main() {
    // Define an array of integers
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6, 10, -2, 15, 12};
    
    std::cout << "Array: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    try {
        // Find the maximum value
        int max_value = findMax(numbers);
        std::cout << "Maximum value in the array: " << max_value << std::endl;
        
        // Generate a random filename
        std::string filename = generateRandomFilename();
        std::cout << "Saving to file: " << filename << std::endl;
        
        // Save the maximum value to the file
        std::ofstream file(filename);
        if (file.is_open()) {
            file << max_value << std::endl;
            file.close();
            std::cout << "Successfully saved maximum value to " << filename << std::endl;
        } else {
            std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}