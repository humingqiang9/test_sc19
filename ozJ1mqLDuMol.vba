Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming column with "date" in header)
    Dim cell As Range
    For Each cell In Rows(1).UsedRange
        If InStr(LCase(cell.Value), "date") > 0 Then
            Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format currency columns if any (assuming column with "amount", "price", "cost", or "revenue" in header)
    For Each cell In Rows(1).UsedRange
        If InStr(LCase(cell.Value), "amount") > 0 Or _
           InStr(LCase(cell.Value), "price") > 0 Or _
           InStr(LCase(cell.Value), "cost") > 0 Or _
           InStr(LCase(cell.Value), "revenue") > 0 Then
            Columns(cell.Column).NumberFormat = "$#,##0.00"
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub