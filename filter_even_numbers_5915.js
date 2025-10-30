/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 要保存的文件名
 */
function saveEvenNumbersToFile(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    const fs = require('fs');
    
    // 将偶数数组转换为JSON字符串并保存到文件
    fs.writeFileSync(filename, JSON.stringify(evenNumbers, null, 2));
    console.log(`偶数数组已保存到 ${filename}:`, evenNumbers);
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const randomFileName = `even_numbers_${Math.floor(Math.random() * 100000)}.json`;

saveEvenNumbersToFile(numbers, randomFileName);

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };