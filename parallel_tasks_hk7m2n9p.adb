with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure parallel_tasks_hk7m2n9p is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Integer := Printer_Task'Identity;
      Start_Time : Ada.Calendar.Time := Ada.Calendar.Clock;
      End_Time : Ada.Calendar.Time;
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         Ada.Delay.Delay_For(Ada.Duration(0.5));  -- 延迟半秒
      end loop;
      End_Time := Ada.Calendar.Clock;
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Task_Id) & " completed in" & 
                           Duration'Image(Ada.Calendar."-"(End_Time, Start_Time)) & " seconds");
   end Printer_Task;

   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Main program started");
   Ada.Text_IO.Put_Line("Creating 3 parallel tasks...");
   
   -- 等待所有任务完成
   delay 5.0;
   
   Ada.Text_IO.Put_Line("Main program ending");
end parallel_tasks_hk7m2n9p;