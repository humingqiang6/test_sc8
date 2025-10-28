#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    print "如果未指定输出文件路径，则生成随机命名的.pl文件\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1];

# 如果没有指定输出文件，则生成随机命名的文件
if (!$output_file) {
    $output_file = generate_random_filename();
}

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误关键词（不区分大小写）
    if ($line =~ /error|exception|fail|fatal|critical|traceback|stacktrace/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 统计警告
    if ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    
    # 统计严重错误
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果到控制台
print "日志文件分析结果:\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";

# 创建输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

# 写入Perl脚本内容到输出文件
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志分析结果\n";
print $out_fh "# 源日志文件: $log_file\n\n";

print $out_fh "# 错误统计变量\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# 错误详情\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义特殊字符
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 输出统计结果\n";
print $out_fh "print \"日志文件分析结果:\\n\";\n";
print $out_fh "print \"总错误数: \$error_count\\n\";\n";
print $out_fh "print \"警告数: \$warning_count\\n\";\n";
print $out_fh "print \"严重错误数: \$critical_count\\n\";\n";
print $out_fh "print \"检测到的错误行数: \" . scalar(\@error_lines) . \"\\n\";\n\n";

print $out_fh "# 如果需要，可以输出具体的错误行\n";
print $out_fh "if (\@error_lines) {\n";
print $out_fh "    print \"\\n发现的错误行:\\n\";\n";
print $out_fh "    foreach my \$line (\@error_lines) {\n";
print $out_fh "        print \"  \$line\\n\";\n";
print $out_fh "    }\n";
print $out_fh "}\n";

close($out_fh);

print "分析结果已保存到: $output_file\n";

# 如果用户请求，可以创建一个示例日志文件用于测试
if ($log_file eq "sample.log") {
    open(my $sample_fh, '>', 'sample.log') or die "无法创建示例日志文件: $!";
    print $sample_fh "2023-01-01 10:00:01 INFO Application started\n";
    print $sample_fh "2023-01-01 10:00:05 ERROR Database connection failed\n";
    print $sample_fh "2023-01-01 10:00:10 WARNING Memory usage high\n";
    print $sample_fh "2023-01-01 10:00:15 INFO User login successful\n";
    print $sample_fh "2023-01-01 10:00:20 ERROR Failed to process request\n";
    print $sample_fh "2023-01-01 10:00:25 CRITICAL Server overload\n";
    print $sample_fh "2023-01-01 10:00:30 FATAL System shutdown\n";
    close($sample_fh);
    print "已创建示例日志文件 'sample.log' 用于测试\n";
}