' VBA代码：使用循环填充Excel单元格
' 此代码填充A1到E10区域的单元格

Sub FillCellsWithLoop()
    Dim row As Integer
    Dim col As Integer
    Dim value As Integer
    
    ' 初始化值
    value = 1
    
    ' 使用嵌套循环填充A1到E10区域
    For row = 1 To 10
        For col = 1 To 5
            ' 将值写入单元格
            Cells(row, col).Value = value
            
            ' 值递增
            value = value + 1
        Next col
    Next row
    
    ' 可选：格式化区域
    Range("A1:E10").Columns.AutoFit
    
    ' 提示完成
    MsgBox "单元格填充完成！", vbInformation
End Sub

' 另一种方法：使用For Each循环遍历选定区域
Sub FillCellsWithForEach()
    Dim cell As Range
    Dim counter As Integer
    
    counter = 1
    
    ' 遍历A1:E10区域的每个单元格
    For Each cell In Range("A1:E10")
        cell.Value = counter
        counter = counter + 1
    Next cell
    
    MsgBox "使用For Each循环填充完成！", vbInformation
End Sub

' 使用Do While循环填充
Sub FillCellsWithDoWhile()
    Dim row As Integer
    Dim col As Integer
    Dim value As Integer
    
    row = 1
    col = 1
    value = 1
    
    Do While row <= 10
        Do While col <= 5
            Cells(row, col).Value = value
            value = value + 1
            col = col + 1
        Loop
        col = 1
        row = row + 1
    Loop
    
    MsgBox "使用Do While循环填充完成！", vbInformation
End Sub
