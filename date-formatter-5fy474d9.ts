import { Pipe, PipeTransform } from '@angular/core';

/**
 * Angular管道用于格式化日期
 * 支持多种日期格式化选项
 */
@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  /**
   * 格式化日期
   * @param value - 输入的日期值（Date对象、时间戳或日期字符串）
   * @param format - 日期格式选项 ('short', 'long', 'medium', 'full', 'dd/mm/yyyy', 'mm/dd/yyyy', 'yyyy-mm-dd')
   * @returns 格式化后的日期字符串
   */
  transform(value: Date | string | number, format: string = 'short'): string {
    if (value === null || value === undefined) {
      return '';
    }

    let date: Date;

    // 将输入值转换为Date对象
    if (value instanceof Date) {
      date = value;
    } else if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      date = new Date(value);
    } else {
      return '';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式选项格式化日期
    switch (format) {
      case 'short':
        return date.toLocaleDateString();
      case 'long':
        return date.toLocaleDateString('en-US', { 
          weekday: 'long', 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric' 
        });
      case 'medium':
        return date.toLocaleDateString('en-US', { 
          year: 'numeric', 
          month: 'short', 
          day: 'numeric' 
        });
      case 'full':
        return date.toLocaleDateString('en-US', { 
          weekday: 'long', 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric',
          hour: '2-digit',
          minute: '2-digit'
        });
      case 'dd/mm/yyyy':
        return `${date.getDate().toString().padStart(2, '0')}/${(date.getMonth() + 1).toString().padStart(2, '0')}/${date.getFullYear()}`;
      case 'mm/dd/yyyy':
        return `${(date.getMonth() + 1).toString().padStart(2, '0')}/${date.getDate().toString().padStart(2, '0')}/${date.getFullYear()}`;
      case 'yyyy-mm-dd':
        return `${date.getFullYear()}-${(date.getMonth() + 1).toString().padStart(2, '0')}-${date.getDate().toString().padStart(2, '0')}`;
      case 'dd-mm-yyyy':
        return `${date.getDate().toString().padStart(2, '0')}-${(date.getMonth() + 1).toString().padStart(2, '0')}-${date.getFullYear()}`;
      case 'time':
        return date.toLocaleTimeString();
      case 'datetime':
        return date.toLocaleString();
      default:
        // 如果提供了自定义格式，则使用toLocaleDateString并尝试匹配
        return date.toLocaleDateString();
    }
  }
}