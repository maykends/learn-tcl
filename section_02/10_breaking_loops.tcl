
# 1. Saindo do Loop Quando Encontra um Valor
# Procura o número 5 em uma lista
set numeros {1 2 3 4 5 6 7 8 9 10}

foreach num $numeros {
    puts "Verificando: $num"
    
    if {$num == 5} {
        puts "Número 5 encontrado! Saindo..."
        break
    }
}
puts "Continua após o loop"


# 2. Limite de Tentativas

# Máximo de 3 tentativas
set tentativas 0

while {$tentativas < 10} {
    incr tentativas
    puts "Tentativa $tentativas"
    
    # Simula sucesso na 3ª tentativa
    if {$tentativas == 3} {
        puts "Sucesso! Saindo..."
        break
    }
}

# 3. Temperatura Muito Alta (Emergência)

# Sistema de refrigeração com segurança
for {set minuto 0} {$minuto < 60} {incr minuto} {
    
    # Simula leitura de temperatura
    set temp [expr {30 + rand() * 15}]
    set temp [format "%.1f" $temp]
    
    puts "Minuto $minuto: $temp°C"
    
    # EMERGÊNCIA: temperatura crítica
    if {$temp > 40} {
        puts "⛔ TEMPERATURA CRÍTICA! Desligando sistema..."
        break  ;# Sai imediatamente do for
    }
    
    # Controle normal de temperatura
    if {$temp > 25} {
        puts "  - Ligando ventilador"
    }
    
    after 100  ;# Espera 0.1 segundo
}