
# Array com chave e valores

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

# 01. array names pets:
# - Retorna uma lista com todas as chaves do array pets.
# - Exemplo: Se pets for {Sara pig} {Jay rabbit} {Amy cat} {Joe dog}, array names pets retornará Sara Jay Amy Joe.

# 02. foreach person $keys:
# - Itera sobre cada chave (person) na lista $keys.
# - Dentro do loop, $pets($person) acessa o valor associado à chave atual.

# Método 2
puts "\nMétodo 2:"
set petList [array get pets]
foreach {key value} $petList {
    puts "Person: $key Pet: $value"
}

# 01. array get pets:
# - Retorna uma lista plana no formato {chave1 valor1 chave2 valor2 ...}.
# - Exemplo: Para o mesmo array pets, retornaria Sara pig Jay rabbit Amy cat Joe dog.

# 02. foreach {key value} $petList:
# - Itera em pares, atribuindo alternadamente key e value a cada par chave-valor.
# - Mais eficiente para acessar chaves e valores simultaneamente.