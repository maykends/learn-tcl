# ==================================================
# SIMULAÇÃO DE DECAIMENTO RADIOATIVO
# ==================================================
# Programa que simula o decaimento de material radioativo
# usando a fórmula: remaining = initial * (1 - decayConstant)^time
# ==================================================

# Parâmetros da simulação
set quantidade_inicial 100.0    ;# Quantidade inicial em gramas
set constante_decaimento 0.5    ;# Constante de decaimento (0 a 1)
set passo_tempo 0.5             ;# Intervalo de tempo em segundos
set tempo_maximo 10.0           ;# Tempo máximo de simulação em segundos
set limite_seguranca 1.0        ;# Limite de segurança em gramas

puts "=== SIMULAÇÃO DE DECAIMENTO RADIOATIVO ==="
puts "Quantidade inicial: $quantidade_inicial g"
puts "Constante de decaimento: $constante_decaimento"
puts "Passo de tempo: $passo_tempo s"
puts "Tempo máximo: $tempo_maximo s"
puts "Limite de segurança: $limite_seguranca g"
puts "=========================================="

# Variáveis de controle
set tempo_atual 0.0
set quantidade_atual $quantidade_inicial
set atingiu_limite 0

# Loop principal de simulação
while {$tempo_atual <= $tempo_maximo} {
    
    # Calcula a quantidade restante usando a fórmula de decaimento
    set quantidade_atual [expr {$quantidade_inicial * pow((1 - $constante_decaimento), $tempo_atual)}]
    set quantidade_atual [format "%.4f" $quantidade_atual]
    
    # Mostra os resultados do passo atual
    puts "Tempo: [format "%.1f" $tempo_atual]s - Quantidade: $quantidade_atual g"
    
    # Verifica se atingiu o limite de segurança
    if {$quantidade_atual < $limite_seguranca} {
        puts "✅ AMBIENTE SUFICIENTEMENTE LIMPO!"
        puts "Quantidade residual: $quantidade_atual g (abaixo de $limite_seguranca g)"
        set atingiu_limite 1
        break  ;# Sai do loop
    }
    
    # Incrementa o tempo
    set tempo_atual [expr {$tempo_atual + $passo_tempo}]
    
    # Pequena pausa para visualização
    after 300
}

# Mensagem se atingiu o tempo máximo sem chegar no limite
if {!$atingiu_limite} {
    puts "⏰ SIMULAÇÃO ATINGIU O TEMPO MÁXIMO DE $tempo_maximo s"
    puts "Quantidade final: $quantidade_atual g"
}

puts "=========================================="
puts "Simulação concluída!"