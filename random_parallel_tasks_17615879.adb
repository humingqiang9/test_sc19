with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Tasks is
   task type Worker_Task(Id : Integer);
   
   task body Worker_Task is
   begin
      for I in 1..3 loop
         Put_Line("Task " & Integer'Image(Id) & " - Message " & Integer'Image(I));
         delay 0.2; -- 稍微延迟以观察并行效果
      end loop;
   end Worker_Task;
   
   -- 创建多个任务
   Task1 : Worker_Task(1);
   Task2 : Worker_Task(2);
   Task3 : Worker_Task(3);
   
begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待
   delay 2.0;
   
   Put_Line("All tasks completed.");
end Parallel_Tasks;