# Função em R para gerar um histograma e salvar em um arquivo com nome aleatório
generate_and_save_histogram <- function(data = NULL, n = 100, file_prefix = "histogram", file_extension = "png", save_dir = ".") {
  # Carregar o pacote necessário para gerar nomes aleatórios (se necessário)
  # Neste caso, usaremos a função base do R para gerar um nome aleatório
  
  # Gerar dados aleatórios se não forem fornecidos
  if (is.null(data)) {
    data <- rnorm(n)  # Gerar n números aleatórios com distribuição normal
  }
  
  # Gerar um nome de arquivo aleatório
  random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  filename <- paste0(save_dir, "/", file_prefix, "_", random_string, ".", file_extension)
  
  # Salvar o histograma no arquivo
  if (file_extension == "png") {
    png(filename)
  } else if (file_extension == "jpg" || file_extension == "jpeg") {
    # Para JPEG, precisamos do pacote 'jpeg'
    if (!require(jpeg)) {
      stop("Pacote 'jpeg' é necessário para salvar em JPEG")
    }
    jpeg(filename)
  } else if (file_extension == "pdf") {
    pdf(filename)
  } else {
    stop("Formato de arquivo não suportado. Use png, jpg/jpeg ou pdf.")
  }
  
  # Criar o histograma
  hist(data, main = "Histograma Gerado", xlab = "Valores", ylab = "Frequência", 
       col = "lightblue", border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o nome do arquivo salvo
  return(filename)
}

# Exemplo de uso:
# generate_and_save_histogram()