# Criando um array chamado "carros"
# A chave do array será o nome do carro
# O valor do array será a cor do carro
array set carros {
    Ferrari "Red"
    "Nissan Skyline" "Blue"
    Lamborghini "Black"
}

# Exibindo um carro específico
puts "A Ferrari é de cor: $carros(Ferrari)"
puts "O Nissan Skyline é de cor: $carros(Nissan Skyline)"
puts "A Lamborghini é de cor: $carros(Lamborghini)"

# Converte o array em uma lista de pares chave-valor
puts "Chave-valor:[array get carros]"

puts "\n--- Listando todos os carros e suas cores ---"

# Percorrendo o array com foreach
foreach nomeCarro [array names carros] {
    puts "O carro $nomeCarro tem a cor $carros($nomeCarro)"
}

# Mostrando quantos carros existem no array
set quantidade [array size carros]
puts "\nQuantidade de carros cadastrados: $quantidade"

# Verificando se existe um carro específico
if {[info exists carros(Ferrari)]} {
    puts "Sim! Existe uma Ferrari cadastrada."
} else {
    puts "Não existe Ferrari no cadastro."
}

######################MORE INFO############################


array set pets {
    Sara pig
    Jay rabbit
    Amy cat
    Joe dog
}

# Método 1
puts "\nMétodo 1:"
set keys [array names pets]
foreach person $keys {
    puts "Person: $person Pet: $pets($person)"
}

# Método 2
puts "\nMétodo 2:"
set petList [array get pets]
foreach {key value} $petList {
    puts "Person: $key Pet: $value"
}
