set i 1
while {$i < 11} {
    puts "$i² = [expr {$i * $i}]"
    incr i
}

# Funcionamento Passo a Passo:
# 1 - set i 1 → i começa valendo 1
# 2 - Verifica se 1 < 11 → SIM
# 3 - Mostra 1² = 1
# 4 - incr i → i vira 2
# 5 - Volta para passo 2
# 6 - Verifica se 2 < 11 → SIM
# 7 - Mostra 2² = 4
# 8 - incr i → i vira 3
# 9 - ... continua até i = 11
# 10 - Verifica se 11 < 11 → NÃO
# 11 - Para de repetir

# while {condição} {
#     # código que repete
# }



# Quando Usar while?

# Use while quando:
# - Não sabe quantas vezes vai repetir
# - A condição depende de algo que muda durante o loop

# Continua pedindo entrada até usuário digitar "sair"
set entrada ""
while {$entrada ne "sair"} {
    puts "Digite algo (ou 'sair' para terminar):"
    gets stdin entrada
    puts "Você digitou: $entrada"
}