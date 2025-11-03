// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFilename = generateRandomFilename('.json');
    const filePath = `${outputDir}/${randomFilename}`;
    
    const fs = require('fs');
    
    try {
        // Convert the array to JSON string
        const data = JSON.stringify(evenNumbers, null, 2);
        
        // Write the data to the file
        fs.writeFileSync(filePath, data);
        
        console.log(`Filtered even numbers saved to: ${filePath}`);
        console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
        
        return filePath;
    } catch (error) {
        console.error('Error writing file:', error);
        throw error;
    }
}

// Example usage:
if (require.main === module) {
    // Example array with mixed numbers
    const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    
    console.log('Original array:', sampleArray);
    
    // Filter even numbers
    const evenNumbers = filterEvenNumbers(sampleArray);
    console.log('Even numbers:', evenNumbers);
    
    // Save to random file
    saveEvenNumbersToFile(sampleArray);
}

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    generateRandomFilename,
    saveEvenNumbersToFile
};