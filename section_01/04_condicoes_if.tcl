
# Condicionais (if / else / elseif)

# O que são condicionais?
# Condicionais permitem que o programa execute diferentes blocos de código dependendo de uma condição.

# Sintaxe básica:

# if {condição} {
#     # código se condição for verdadeira
# } else {
#     # código se nenhuma condição for verdadeira
# }

set ligado 1
if {$ligado ==1} {
    puts "Está ligado!"
} else {
    puts "Está desligado!"
}


# Boas práticas

# - Sempre use { } nas condições.
# - Evite usar parênteses () como em outras linguagens.
# - Indente o código para facilitar a leitura.
# - Use elseif ao invés de else if (Tcl não reconhece else if).