# Criando uma lista simples
set minha_lista {maçã banana laranja}

# Outra forma: usando o comando list
set outra_lista [list cachorro gato passaro]

# Acessando elementos da lista

set frutas {maçã banana laranja}
puts [lindex $frutas 0]   ;# imprime "maçã"
puts [lindex $frutas 2]   ;# imprime "laranja"

# Comprimento da lista

set frutas {maçã banana laranja}
puts [llength $frutas]   ;# imprime 3

# Adicionar elementos

set frutas {maçã banana}
lappend frutas laranja
puts $frutas    ;# saída: maçã banana laranja

# Sublistas

set numeros {10 20 30 40 50}
puts [lrange $numeros 1 3]   ;# saída: 20 30 40

# Alterar elemento

set cores {azul vermelho verde}
lset cores 1 amarelo
puts $cores   ;# saída: azul amarelo verde

# Use [] → quando quiser executar um comando e usar o resultado.
# Use {} → quando quiser armazenar texto ou listas literalmente, sem execução imediata.


# Criando lista de nomes com chaves
set nomes [list {Mayke Kend Gomes Delgado} {Jonas Gomes Barbosa} {Andreia Gomes Delgado}]

# Mostrando a lista completa
puts "Lista de nomes: $nomes"

# Acessando cada nome
puts "Primeiro nome: [lindex $nomes 0]"
puts "Segundo nome:  [lindex $nomes 1]"
puts "Terceiro nome: [lindex $nomes 2]"


# Criando uma lista de frutas
set frutasVermelhas {Morango Cereja Framboesa Melancia}

# Percorrendo a lista com foreach
foreach fruta $frutasVermelhas {
    puts "Eu gosto de $frutasVermelhas"
}

# #------------------------------------------------#

# # Criando uma lista de frutas
# set frutas {maçã banana laranja}

# # Exibindo a lista inteira
# puts "Lista de frutas: $frutas"

# # Pegando o primeiro item (índice 0)
# puts "Primeira fruta: [lindex $frutas 0]"

# # Tamanho da lista
# puts "Quantidade de frutas: [llength $frutas]"

# # Adicionando mais frutas
# lappend frutas uva melancia
# puts "Após adicionar: $frutas"

# # Criando uma sublista (do índice 1 ao 3)
# puts "Sublista: [lrange $frutas 1 3]"

# # Alterando o valor do índice 2
# lset frutas 2 abacaxi
# puts "Lista após alteração: $frutas"
