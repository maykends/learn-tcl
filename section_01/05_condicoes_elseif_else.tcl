
# Sintaxe básica:

# if {condição} {
#     # código se condição for verdadeira
# } elseif {outra_condição} {
#     # código se outra_condição for verdadeira
# } else {
#     # código se nenhuma condição for verdadeira
# }

set nota 10

if {$nota >= 9} {
    puts "Excelente"
} elseif {$nota >= 7} {
    puts "Bom"
} else {
    puts "Precisa melhorar"
}
