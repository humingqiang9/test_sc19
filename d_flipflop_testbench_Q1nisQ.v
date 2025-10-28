// Тестовая плата для D-триггера
module d_flipflop_testbench;
    // Объявление сигналов
    reg clk;
    reg rst;
    reg D;
    wire Q;
    
    // Создание экземпляра тестируемого модуля (предполагаем, что он называется d_flipflop)
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .D(D),
        .Q(Q)
    );
    
    // Генерация тактового сигнала (период 10 времени)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Инвертируем clk каждые 5 времени
    end
    
    // Тестирование
    initial begin
        // Инициализация сигналов
        rst = 1;
        D = 0;
        
        // Сброс
        #10;
        rst = 0;
        
        // Тест 1: D = 0
        D = 0;
        #10;  // Ждем одного периода тактового сигнала
        
        // Тест 2: D = 1
        D = 1;
        #10;
        
        // Тест 3: D = 0
        D = 0;
        #10;
        
        // Тест 4: D = 1
        D = 1;
        #10;
        
        // Повторный сброс
        rst = 1;
        #10;
        rst = 0;
        
        // Завершение
        #20;
        $finish;
    end
    
    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b | RST: %b | D: %b | Q: %b", $time, clk, rst, D, Q);
    end
endmodule