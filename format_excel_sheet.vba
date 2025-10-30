Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelWorksheet()
    ' Format an Excel worksheet with common formatting options
    
    ' Set variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the data range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format number columns (assuming columns with numbers need formatting)
    Dim j As Long
    For j = 1 To lastCol
        If IsNumeric(ws.Cells(2, j).Value) Or IsDate(ws.Cells(2, j).Value) Then
            ws.Columns(j).NumberFormat = "#,##0.00"
        End If
    Next j
    
    ' Freeze the top row
    ws.Rows(2).Select
    ActiveWindow.FreezePanes = True
    
    ' Notify user of completion
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub