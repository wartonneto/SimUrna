.data
	numerocandidatosprimeirocargo: .asciiz "Candidato 1: 12345\nCandidato 2: 54321\nCandidato 3: 13542\nDigite: 0 (zero) para sair.\nQualquer outro número diferente de nulo resultará em voto NULO\n\n"
	numerocandidatossegundocargo: .asciiz "Candidato 1: 24135\nCandidato 2: 15234\nCandidato 3: 23415\nDigite: 0 (zero) para sair.\nQualquer outro número diferente de nulo resultará em voto NULO\n\n"
	msgprimeirocargo: .asciiz "Digite o número do candidato do: primeiro cargo \n"
	msg: .asciiz "O numero digitado foi: "
	msgsegundocargo: .asciiz "Digite o número do candidato do: segundo cargo \n"
	msgcomputadocomsucesso: .asciiz "\nSeu voto foi computado com sucesso \n\n\n"
	msgok: .asciiz "Você votou em :"
	#numero1: .word 15
	#numero2: .word 5
	candidato1: .asciiz "Você votou no candidato 1 no primeiro cargo\n"
	candidato2: .asciiz "Você votou no candidato 2 no primeiro cargo\n"
	candidato3: .asciiz "Você votou no candidato 3 no primeiro cargo\n"
	candidatosegundo1: .asciiz "Você votou no candidato 1 no segundo cargo\n"
	candidatosegundo2: .asciiz "Você votou no candidato 2 no segundo cargo\n"
	candidatosegundo3: .asciiz "Você votou no candidato 3 no segundo cargo\n"
	exibirc1: .asciiz "\nQuantidade de votos do candidato 1 do primeiro cargo: "
	exibirc2: .asciiz "\nQuantidade de votos do candidato 2 do primeiro cargo: "
	exibirc3: .asciiz "\nQuantidade de votos do candidato 3 do primeiro cargo: "
	exibirsegundo1: .asciiz "\nQuantidade de votos do candidato 1 do segundo cargo: "
	exibirsegundo2: .asciiz "\nQuantidade de votos do candidato 2 do segundo cargo: "
	exibirsegundo3: .asciiz "\nQuantidade de votos do candidato 3 do segundo cargo: "
	votounulo: .asciiz "Você votou NULO \n\n\n"
	nulos: .asciiz "\nA quantidade de nulos foi: "
	totaldevotos: .asciiz "\nO total de votos foi de :"
	msgfinal: .asciiz "\n\n\n\nSessão encerrada\n\n\n\n"
 
.text
li $t1, 0 # Candidato 1
li $t2, 0 # Candidato 2
li $t3, 0 # Candidato 3
li $t4, 0 # Candidato segundo 1
li $t5, 0 # Candidato segundo 2
li $t6, 0 # Candidato segundo 3
li $t7, 0 # Nulos
li $t8, 0 #total de votos
principal:
    	# Essa função serve para saber se o numero que a pessoa digitou bate com os numeros dos candidatos listados *somente para o primeiro cargo*
	primeirocargo:
		li $v0, 4
		la $a0, numerocandidatosprimeirocargo # Ler mensagem para primeiro cargo
		syscall
		li $v0, 4
		la $a0, msgprimeirocargo # Ler mensagem para primeiro cargo
		syscall
		li $v0, 5
		syscall
		move $t0, $v0
		beq $t0, 12345, primeirocandidato# Verificar se é o numero do candidato 1 do primeiro turno
		beq $t0, 54321, segundocandidato# Verificar se é o numero do candidato 2 do primeiro turno
		beq $t0, 13542, terceirocandidato# Verificar se é o numero do candidato 3 do primeiro turno
		beq $t0, 00000, encerramento# Verificar se é o numero de encerrar os votos
		
	
	nuloscargo1: # Função para adicionar um voto nulo no primeiro cargo
		add $t7, $t7, 1#Armazena no registrador $t7 um voto a mais : t7+=1
		li $v0, 4
		la $a0, votounulo
		syscall 
		j votonuloturno1 #Pula para fazer o som dos bips e ser encaminhado para o segundo cargo
		
		
	primeirocandidato: # Função para adicionar um voto para o primeiro candidato do primeiro cargo
		li $v0, 4
		la $a0, candidato1#Carrega  a mensagem de voto computado para o candidato 1 do primeiro cargo
		syscall
		add $t1,$t1,1 # Um voto para terceiro candidato $t1+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso#carrega a mensagem de computado com sucesso logo após ser incrementado o voto
		syscall
		j votoprimeirocargo#pula para o segundo cargo
		
	segundocandidato: # Função para adicionar um voto para o segundo candidato do primeiro cargo
		li $v0, 4
		la $a0, candidato2 #Carrega  a mensagem de voto computado para o candidato 2 do primeiro cargo
		syscall
		add $t2, $t2, 1 # Um voto para segundo candidato $t2+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso#carrega a mensagem de computado com sucesso logo após ser incrementado o voto
		syscall
		j votoprimeirocargo#pula para o segundo cargo
		
	terceirocandidato: # Função para adicionar um voto para o terceiro candidato do primeiro cargo
		li $v0, 4
		la $a0, candidato3#Ccarrega  a mensagem de voto computado para o candidato 3 do primeiro cargo
		syscall
		add $t3,$t3, 1 # Um voto para terceiro candidato $t3+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso#carrega a mensagem de computado com sucesso logo após ser incrementado o voto
		syscall
		j votoprimeirocargo#pula para o segundo cargo
		
	segundocargo: # Função para realizar o voto do segundo cargo 
		li $v0,4
		la $a0, numerocandidatossegundocargo # ler mensagem para segundo cargo
		syscall
		li $v0,4
		la $a0, msgsegundocargo # ler mensagem para segundo cargo
		syscall
		li $v0, 5
		syscall
		move $t0, $v0
		beq $t0, 24135,primeiroturno2
		beq $t0, 15234,segundoturno2
		beq $t0, 23415,terceiroturno2
		beq $t0, 00000, encerramento
		
	nuloscargo2: # Função para adicionar um voto nulo para o segundo cargo
		add $t7, $t7, 1
		li $v0, 4
		la $a0, votounulo
		syscall
		j votonuloturno2
				
	primeiroturno2: # Função para adicionar um voto para o primeiro candidato do segundo cargo
		li $v0, 4
		la $a0, candidatosegundo1
		syscall
		add $t4, $t4, 1 # Um voto para primeiro candidato do segundo cargo. $t4+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso
		syscall
		j votosegundocargo
		
	segundoturno2: # Função para adicionar um voto para o segundo candidato do segundo cargo
		li $v0, 4
		la $a0, candidatosegundo2
		syscall
		add $t5, $t5, 1 # Um voto para segundo candidato do segundo cargo. $t5+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso
		syscall
		j votosegundocargo	
	
	terceiroturno2: # Função para adicionar um voto para o terceiro candidato do segundo cargo
		li $v0, 4
		la $a0, candidatosegundo3
		syscall
		add $t6, $t6, 1 # Um voto para terceiro candidato do segundo cargo. $t6+=1
		li $v0, 4
		la $a0, msgcomputadocomsucesso
		syscall
		j votosegundocargo
		
	final:#Exibição dos valores de cada candidato e total de votos
		li $v0, 4
		la $a0, exibirc1 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t1
		syscall # Exibir total de votos candidato 1 primeiro cargo
		
		li $v0, 4
		la $a0, exibirc2 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t2
		syscall # Exibir total de votos candidato 2 primeiro cargo
		
		li $v0, 4
		la $a0, exibirc3 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t3
		syscall # Exibir total de votos candidato 3 primeiro cargo
				
		li $v0, 4
		la $a0, exibirsegundo1 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t4
		syscall # Exibir total de votos candidato 1 segundo cargo
		
		li $v0, 4
		la $a0, exibirsegundo2 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t5
		syscall # Exibir total de votos candidato 2 segundo cargo
		
		li $v0, 4
		la $a0, exibirsegundo3 # Mensagem candidato
		syscall
		li $v0, 1
		move $a0, $t6
		syscall # Exibir total de votos candidato 3 segundo cargo
		
		li $v0, 4
		la $a0, nulos # Mensagem nulo
		syscall
		li $v0, 1
		move $a0, $t7 
		syscall # Exibir total de votos nulos
		#carregando total de votos de cada candidato e guardando em $t
		add $t8, $t8, $t1
		add $t8, $t8, $t2
		add $t8, $t8, $t3
		add $t8, $t8, $t4
		add $t8, $t8, $t5
		add $t8, $t8, $t6
		add $t8, $t8, $t7
		li $v0, 4
		la $a0, totaldevotos
		syscall #exibe o totsl de votos
		li $v0, 1
		move $a0,$t8
		syscall 
		j fim
	
	encerramento: # Bips de encerramento, quando se digita 00000, com um pulo para o fim da execução, exibindo o total de votos 
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 400 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall 
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 400 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 400 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 400 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		j final# Pulo para o fim, para que serja exibido os valores totais.
		
	votosegundocargo:# Emite Bips para os votos do segundo cargo, que embora sejam iguais aos bips do primeiro cargo, possui jump diferente
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		j principal	
	
	votoprimeirocargo:# Emite Bips para os votos do primeiro cargo, que embora sejam iguais aos bips do segundo cargo, possui jump diferente
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 98 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 96 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		j segundocargo
		
	votonuloturno1:#bips especiais para votos nulos, junto com um pulo para a escolha do candidato do segundo cargo
		li $v0, 33  # Comando do som
		li $a0, 80 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 80 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		j segundocargo
		
	votonuloturno2: ##bips especiais para votos nulos, junto com um pulo para a escolha do candidato do primeiro cargo
		li $v0, 33  # Comando do som
		li $a0, 80 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		li $v0, 33  # Comando do som
		li $a0, 80 # Pitch
		li $a1, 100 # Duração
		li $a2,	70 #Instrumento
		li $a3,	100 #Volume
		syscall
		j principal
	
	fim:
		li $v0, 4
		la $a0, msgfinal#Ccarrega  a mensagem de sessão encerrada
		syscall
		
		
