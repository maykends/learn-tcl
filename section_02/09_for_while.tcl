# =============================================
# SISTEMA DE CONTROLE DE TEMPERatura AUTOMATIZADO
# =============================================
# Este programa simula um sistema que controla
# o ar condicionado por 24 horas, ligando apenas
# quando a temperatura está acima de 23°C
# =============================================

# Loop principal que simula as 24 horas do dia
# for {inicialização} {condição} {incremento}
for {set h 0} {$h < 24} {incr h} {
    
    # --------------------------------------------------
    # SIMULA A LEITURA DA TEMPERATURA (de um sensor)
    # Gera temperatura aleatória entre 20°C e 30°C
    # --------------------------------------------------
    # rand() → número entre 0.0 e 1.0
    # rand() * 11 → entre 0.0 e 11.0  
    # int(...) → converte para número inteiro (0 a 10)
    # 20 + ... → soma 20 para ficar entre 20°C e 30°C
    # --------------------------------------------------
    set temp [expr {20 + int(rand() * 11)}]
    
    # Mostra a hora atual e temperatura lida
    puts "Hora $h: $temp°C"
    
    # --------------------------------------------------
    # INICIALIZA O CONTADOR DE MINUTOS
    # Conta quantos minutos o ar condicionado ficou ligado
    # --------------------------------------------------
    set min 0
    
    # --------------------------------------------------
    # LOOP DO AR CONDICIONADO
    # while {condição1 E condição2}
    # --------------------------------------------------
    # Condição 1: $temp > 23 → temperatura acima do ideal
    # Condição 2: $min < 10 → máximo de 10 minutos ligado
    # O ar só fica ligado se AMBAS condições forem verdadeiras
    # --------------------------------------------------
    while {$temp > 23 && $min < 10} {
        
        # Mostra que o ar condicionado está ligado
        # e por quantos minutos já está funcionando
        puts "  AR ligado ($min min)"
        
        # --------------------------------------------------
        # SIMULA O RESFRIAMENTO
        # Reduz a temperatura em 1°C a cada minuto
        # (Em sistema real, isso seria medido por sensor)
        # --------------------------------------------------
        set temp [expr {$temp - 1}]
        
        # --------------------------------------------------
        # INCREMENTA O CONTADOR DE MINUTOS
        # Aumenta em 1 o tempo que o ar está ligado
        # --------------------------------------------------
        incr min
        
    } ;# FIM DO WHILE - ar desliga aqui
    
    # --------------------------------------------------
    # PAUSA ENTLE CADA HORA
    # Espera 500 milissegundos (0.5 segundo)
    # Em sistema real seria: after 3600000 (1 hora)
    # --------------------------------------------------
    after 500
    
} ;# FIM DO FOR - terminaram as 24 horas

# =============================================
# FIM DO PROGRAMA
# =============================================