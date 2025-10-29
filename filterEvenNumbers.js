/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('Array must contain only numbers');
        }
        return num % 2 === 0;
    });
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [prefix='filtered'] - 文件名前缀
 * @returns {string} - 生成的文件名
 */
function saveEvenNumbersToFile(arr, prefix = 'filtered') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const randomString = Math.random().toString(36).substring(2, 10);
    const fileName = `${prefix}_${randomString}.json`;
    
    // 将结果转换为JSON格式并保存到文件
    const fs = require('fs');
    const content = JSON.stringify(evenNumbers, null, 2);
    
    fs.writeFileSync(fileName, content);
    
    console.log(`偶数数组已保存到文件: ${fileName}`);
    console.log('偶数:', evenNumbers);
    
    return fileName;
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('偶数:', evenNumbers);

// 保存到随机命名的文件
saveEvenNumbersToFile(numbers, 'even_numbers');

// 导出函数以便其他模块使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };