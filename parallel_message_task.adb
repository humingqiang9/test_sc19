with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is

   -- 定义一个任务类型，用于并行打印消息
   task type Message_Printer (Task_Id : Integer) is
      entry Start;
   end Message_Printer;

   -- 任务的具体实现
   task body Message_Printer is
      use Ada.Text_IO;
      use Ada.Integer_Text_IO;
      use Ada.Task_Identification;
   begin
      accept Start;
      for I in 1..3 loop
         Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         delay 0.1; -- 稍微延迟以显示并行性
      end loop;
   end Message_Printer;

   -- 声明任务实例
   Task1 : Message_Printer (1);
   Task2 : Message_Printer (2);
   Task3 : Message_Printer (3);

begin
   -- 启动所有任务
   Task1.Start;
   Task2.Start;
   Task3.Start;

   -- 等待所有任务完成
   delay 2.0;

   Put_Line("All tasks completed.");
end Parallel_Message_Task;