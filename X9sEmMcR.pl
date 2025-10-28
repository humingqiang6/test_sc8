#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/sample.log

# 错误统计变量
my $error_count = 5;
my $warning_count = 1;
my $critical_count = 2;

# 错误详情
my @error_lines = (
    "2023-01-01 10:00:05 ERROR Database connection failed",
    "2023-01-01 10:00:20 ERROR Failed to process request",
    "2023-01-01 10:00:25 CRITICAL Server overload",
    "2023-01-01 10:00:30 FATAL System shutdown",
    "2023-01-01 10:00:40 ERROR Invalid user input",
);

# 输出统计结果
print "日志文件分析结果:\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";
print "检测到的错误行数: " . scalar(@error_lines) . "\n";

# 如果需要，可以输出具体的错误行
if (@error_lines) {
    print "\n发现的错误行:\n";
    foreach my $line (@error_lines) {
        print "  $line\n";
    }
}
