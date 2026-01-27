#!/usr/bin/perl
use strict;
use warnings;
use List::Util 'shuffle';

# Texto de exemplo para contar palavras
my $texto = <<'TEXTO';
Este é um exemplo de texto para contar palavras. O texto contém algumas palavras repetidas 
como "palavras", "texto" e "contar". Vamos ver quantas vezes cada palavra aparece!
TEXTO

print "Texto original:\n$texto\n";

# Criar um hash para contar as palavras
my %contador;

# Separar o texto em palavras (ignorando pontuação)
my @palavras = $texto =~ /\b\w+\b/g;

# Contar cada palavra (case-insensitive)
foreach my $palavra (@palavras) {
    my $palavra_minuscula = lc($palavra);
    $contador{$palavra_minuscula}++;
}

# Exibir os resultados
print "\nContagem de palavras:\n";
foreach my $palavra (sort keys %contador) {
    print "$palavra: $contador{$palavra}\n";
}

# Gerar nome aleatório para o arquivo
my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
my $nome_arquivo = "";
$nome_arquivo .= $caracteres[rand @caracteres] for 1..10;
$nome_arquivo .= ".txt";

# Salvar os resultados em um arquivo
open(my $fh, '>', $nome_arquivo) or die "Não foi possível criar o arquivo: $!";
print $fh "Contagem de palavras - Resultados:\n";
print $fh "=" x 40 . "\n\n";

foreach my $palavra (sort keys %contador) {
    print $fh sprintf("%-20s : %d vezes\n", $palavra, $contador{$palavra});
}

close($fh);

print "\nResultados salvos no arquivo: $nome_arquivo\n";

# Mostrar conteúdo do arquivo criado
print "\nConteúdo do arquivo:\n";
print "-" x 40 . "\n";
system("cat", $nome_arquivo);