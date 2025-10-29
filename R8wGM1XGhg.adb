with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure R8wGM1XGhg is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   -- 声明任务类型
   task type Worker_Task is
      entry Start(ID: in Integer);
   end Worker_Task;
   
   -- 任务实现
   task body Worker_Task is
      My_ID : Integer;
      Gen : Generator;
      Delay_Time : Integer;
   begin
      accept Start(ID: in Integer) do
         My_ID := ID;
      end Start;
      
      -- 生成随机延迟以模拟不同任务的不同执行时间
      Reset(Gen);
      Delay_Time := Random(Gen) mod 5 + 1; -- 随机延迟1-5秒
      
      delay Duration(Delay_Time);
      
      for I in 1..3 loop
         Put_Line("Task" & Integer'Image(My_ID) & " - Message" & Integer'Image(I));
         delay 0.5; -- 短暂延迟以显示并行性
      end loop;
      
      Put_Line("Task" & Integer'Image(My_ID) & " completed.");
   end Worker_Task;
   
   -- 创建任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待所有任务完成
   null; -- 实际上任务会在程序结束前完成
   
   Put_Line("Main procedure completed.");
end R8wGM1XGhg;