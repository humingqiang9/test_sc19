package main

import (
	"fmt"
)

func printNumber(start, end int, ch chan int) {
	for i := start; i <= end; i++ {
		ch <- i
	}
	close(ch)
}

func main() {
	ch := make(chan int)
	
	// 启动协程来发送数字
	go printNumber(1, 10, ch)
	
	// 从通道接收数字并打印
	for num := range ch {
		fmt.Println(num)
	}
}