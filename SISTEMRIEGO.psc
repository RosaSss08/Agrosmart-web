
Algoritmo SistemaRiegoAgroSmart
	
    Definir sueloRaw1, sueloRaw2, aguaRaw Como Entero
    Definir humedadSuelo1, humedadSuelo2 Como Entero
	
    Definir sueloSeco, sueloHumedo, aguaMinima Como Entero
    Definir seco1, mojado1, seco2, mojado2 Como Entero
	
    Definir porcentaje Como Entero
	
    Definir bomba1Activa, bomba2Activa Como Logico
    Definir hayAgua, buzzerActivo Como Logico
    Definir ventiladorActivo Como Logico
	
    Definir continuar Como Caracter
	
    sueloSeco <- 3800
    sueloHumedo <- 2601
    aguaMinima <- 1500
	
    seco1 <- 4000
    mojado1 <- 1400
	
    seco2 <- 4000
    mojado2 <- 1400
	
    bomba1Activa <- Falso
    bomba2Activa <- Falso
	
    ventiladorActivo <- Verdadero
	
    Escribir "================================"
    Escribir "    INVERNADERO INTELIGENTE"
    Escribir "          AGROSMART"
    Escribir "================================"
	
    Repetir
		
        Escribir ""
        Escribir "--- LECTURA DE SENSORES ---"
		
        Escribir "Ingrese lectura del suelo 1:"
        Leer sueloRaw1
		
        Escribir "Ingrese lectura del suelo 2:"
        Leer sueloRaw2
		
        Escribir "Ingrese lectura del sensor de agua:"
        Leer aguaRaw
		
        // CALCULAR HUMEDAD DEL SUELO 1
		
        porcentaje <- (sueloRaw1 - seco1) * 100 / (mojado1 - seco1)
		
        Si porcentaje < 0 Entonces
            porcentaje <- 0
        FinSi
		
        Si porcentaje > 100 Entonces
            porcentaje <- 100
        FinSi
		
        humedadSuelo1 <- porcentaje
		
        // CALCULAR HUMEDAD DEL SUELO 2
		
        porcentaje <- (sueloRaw2 - seco2) * 100 / (mojado2 - seco2)
		
        Si porcentaje < 0 Entonces
            porcentaje <- 0
        FinSi
		
        Si porcentaje > 100 Entonces
            porcentaje <- 100
        FinSi
		
        humedadSuelo2 <- porcentaje
		
        // DETECTAR AGUA
		
        hayAgua <- aguaRaw >= aguaMinima
		
        // CONTROL DE LAS BOMBAS
		
        Si hayAgua = Falso Entonces
			
            bomba1Activa <- Falso
            bomba2Activa <- Falso
			
        SiNo
			
            Si sueloRaw1 >= sueloSeco Entonces
                bomba1Activa <- Verdadero
            FinSi
			
            Si sueloRaw1 <= sueloHumedo Entonces
                bomba1Activa <- Falso
            FinSi
			
            Si sueloRaw2 >= sueloSeco Entonces
                bomba2Activa <- Verdadero
            FinSi
			
            Si sueloRaw2 <= sueloHumedo Entonces
                bomba2Activa <- Falso
            FinSi
			
        FinSi
		
        // CONTROL DEL BUZZER
		
        buzzerActivo <- sueloRaw1 >= sueloSeco O sueloRaw2 >= sueloSeco
		
        // CONTROL DEL VENTILADOR
		
        ventiladorActivo <- Verdadero
		
        // MOSTRAR RESULTADOS
		
        Escribir ""
        Escribir "================================"
        Escribir "       DATOS DEL SISTEMA"
        Escribir "================================"
		
        Escribir "Suelo 1: ", sueloRaw1
        Escribir "Humedad 1: ", humedadSuelo1, "%"
		
        Escribir "Suelo 2: ", sueloRaw2
        Escribir "Humedad 2: ", humedadSuelo2, "%"
		
        Escribir "Agua: ", aguaRaw
		
        Si hayAgua Entonces
            Escribir "Agua detectada: SI"
        SiNo
            Escribir "Agua detectada: NO"
        FinSi
		
        Si bomba1Activa Entonces
            Escribir "Bomba 1: ENCENDIDA"
        SiNo
            Escribir "Bomba 1: APAGADA"
        FinSi
		
        Si bomba2Activa Entonces
            Escribir "Bomba 2: ENCENDIDA"
        SiNo
            Escribir "Bomba 2: APAGADA"
        FinSi
		
        Si ventiladorActivo Entonces
            Escribir "Ventilador: ENCENDIDO"
        SiNo
            Escribir "Ventilador: APAGADO"
        FinSi
		
        Si buzzerActivo Entonces
            Escribir "Buzzer: ENCENDIDO"
        SiNo
            Escribir "Buzzer: APAGADO"
        FinSi
		
        Escribir "================================"
		
        Escribir "Desea realizar otra lectura? (S/N)"
        Leer continuar
		
    Hasta Que continuar = "N" O continuar = "n"
	
    Escribir ""
    Escribir "Sistema AgroSmart finalizado."
	
FinAlgoritmo
