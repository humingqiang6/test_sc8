Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Define a planilha ativa
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preenche o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome de arquivo aleatório
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    
    ' Define o caminho para salvar o arquivo
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    ' Escreve os dados no arquivo
    For i = 1 To UBound(dadosArray, 1)
        Dim linha As String
        linha = ""
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linha = dadosArray(i, j)
            Else
                linha = linha & vbTab & dadosArray(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    
    Close #fileNum
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

' Sub-rotina de exemplo para preencher dados de teste
Sub PreencherDadosTeste()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Limpa a planilha
    ws.Cells.Clear
    
    ' Preenche com dados de exemplo
    ws.Cells(1, 1).Value = "Nome"
    ws.Cells(1, 2).Value = "Idade"
    ws.Cells(1, 3).Value = "Cidade"
    
    ws.Cells(2, 1).Value = "João"
    ws.Cells(2, 2).Value = 25
    ws.Cells(2, 3).Value = "São Paulo"
    
    ws.Cells(3, 1).Value = "Maria"
    ws.Cells(3, 2).Value = 30
    ws.Cells(3, 3).Value = "Rio de Janeiro"
    
    ws.Cells(4, 1).Value = "Pedro"
    ws.Cells(4, 2).Value = 22
    ws.Cells(4, 3).Value = "Belo Horizonte"
    
    MsgBox "Dados de teste preenchidos na planilha!"
End Sub