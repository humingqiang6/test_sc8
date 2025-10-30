Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    ws.Columns(1).Font.Bold = True
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any cells with numbers to have 2 decimal places
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value <> Int(cell.Value) Then
                cell.NumberFormat = "0.00"
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub