# test_sc8

## Função R para Gerar Histograma

Criamos uma função em R que gera um histograma e salva em um arquivo com nome aleatório. O script está localizado em `histogram_function.R`.

### Descrição

A função `generate_and_save_histogram()` faz o seguinte:
- Gera dados aleatórios (ou aceita dados fornecidos pelo usuário)
- Cria um histograma desses dados
- Salva o histograma em um arquivo com nome aleatório
- Suporta formatos PNG, PDF e JPEG
- Permite especificar prefixo do arquivo, extensão e diretório de salvamento

### Como usar

Para usar a função, você precisa ter o R instalado:

```R
# Carregar o script
source("histogram_function.R")

# Gerar histograma com valores padrão
filename <- generate_and_save_histogram()

# Gerar histograma com parâmetros personalizados
filename <- generate_and_save_histogram(n = 200, file_prefix = "meu_histograma", file_extension = "pdf")
```

O nome do arquivo gerado será retornado pela função.