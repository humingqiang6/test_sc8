package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 短暂延迟以便观察协程效果
	}
}

func main() {
	// 启动一个协程来执行printNumbers函数
	go printNumbers()

	// 等待一段时间以确保协程有足够时间执行
	time.Sleep(2 * time.Second)
}