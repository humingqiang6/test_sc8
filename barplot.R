# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 生成随机文件名
random_name <- paste0("barplot_", sample(1000:9999, 1), ".r")

# 绘制柱状图
png(random_name, width = 800, height = 600)
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = rainbow(length(categories)))
dev.off()

# 输出保存的文件名
cat("Bar plot saved to:", random_name, "\n")
