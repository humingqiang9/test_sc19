with Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Messages is
   task type Message_Task;
   task body Message_Task is
   begin
      Ada.Text_IO.Put_Line("Hello from task: " & 
         Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task));
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;
   
begin
   Ada.Text_IO.Put_Line("Main program started");
   Ada.Text_IO.Put_Line("All tasks have been created and will print their messages");
   
   -- 等待所有任务完成
   null; -- 在实际应用中，您可能需要同步机制
end Parallel_Messages;