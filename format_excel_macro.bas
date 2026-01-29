Attribute VB_Name = "FormatSheet"
' VBA Macro to format an Excel worksheet
' This macro applies formatting to the active sheet

Public Sub FormatWorksheet()
    ' Format the active worksheet with styled headers and data
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    Dim rng As Range
    Dim headerRow As Range
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Find the last used cell
    lastRow = ws.Cells(ws.Rows.Count, ws.Columns.Count).End(xlUp).Row
    lastCol = ws.Cells(ws.Rows.Count, ws.Columns.Count).End(xlToLeft).Column
    
    ' Set the data range
    Set rng = ws.Range("A1", ws.Cells(lastRow, lastCol))
    
    ' Format header row (first row)
    Set headerRow = ws.Rows(1)
    With headerRow
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(41, 128, 185) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
        .VerticalAlignment = xlCenter
        .RowHeight = 25
    End With
    
    ' Apply borders to the data range
    With rng.Borders
        .LineStyle = xlContinuous
        .Color = RGB(192, 192, 192) ' Gray border
        .Weight = xlThin
    End With
    
    ' Auto-fit columns
    rng.EntireColumn.AutoFit
    
    ' Optional: Apply alternating row colors for better readability
    With rng.Offset(1, 0).Resize(rng.Rows.Count - 1, rng.Columns.Count)
        .FormatConditions.Delete
        .FormatConditions.Add Type:=xlExpression, Formula1:="=MOD(ROW(),2)=0"
        .FormatConditions(1).Interior.Color = RGB(242, 242, 242) ' Light gray
    End With
    
    ' Freeze the header row
    ws.Range("A2").Select
    ActiveWindow.FreezePanes = True
    
    ' Notify user
    MsgBox "Worksheet formatted successfully!", vbInformation, "Formatting Complete"
End Sub
