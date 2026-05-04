Algoritmo "5182198"


Var
A: vetor [1..3,1..3] de inteiro
i, j: inteiro //contadores
feedback: caractere
validacao: logico
opcao: inteiro


//recebendo os valores para preencher a matriz
procedimento recebervalores ()
inicio
        para i de 1 ate 3 faca
                para j de 1 ate 3 faca
                        escreva ("Digite o valor [", i, ",", j,"]: ")
                        leia (A[i,j])
                fimpara
        fimpara
fimprocedimento


//mostrando a matriz estruturada
procedimento mostrarmatriz ()
inicio
        para i de 1 ate 3 faca
               escreva ("   ")
               para j de 1 ate 3 faca
                      escreva (A[i, j]:3)
               fimpara
               escreval()
        fimpara
fimprocedimento


//topo para deixar organizado
procedimento topo ()
inicio
        escreval ("------MATRIZ------")
fimprocedimento


//fornecendo tabela de escolha
procedimento tabela ()
inicio
        escreval ("-----ESCOLHA-----")
        escreval ("[1] DIAGONAL PRINCIPAL")
        escreval ("[2] TRIANGULO SUPERIOR")
        escreval ("[3] TRIANGULO INFERIOR")
        escreval ()
fimprocedimento


//processo para verificar se a matriz foi escrita corretamente
procedimento validando ()
inicio
        validacao <- falso
        enquanto (validacao = falso) faca
                       escreva ("A matriz esta correta? [S/N]: ")
                       leia (feedback)
                       se (feedback = "S") entao
                            validacao <- verdadeiro
                       senao
                            validacao <- falso
                            recebervalores ()
                            limpatela
                            topo ()
                            mostrarmatriz ()
                       fimse
         fimenquanto
fimprocedimento


//especificando qual matriz mostrar em cada escolha
procedimento matrizescolhida ()
inicio
        escolha opcao


                caso 1
                        para i de 1 ate 3 faca
                                para j de 1 ate 3 faca
                                        se (i = j) entao
                                                escreva (A[i , j]:3)
                                        senao
                                                escreva ("   ")
                                        fimse
                                fimpara
                                escreval ()
                        fimpara


                caso 2
                        para i de 1 ate 3 faca
                                para j de 1 ate 3 faca
                                        se (i < j) ou (i = j) entao
                                                escreva (A[i,j]:3)
                                        senao
                                                escreva ("   ")
                                        fimse
                                fimpara
                                escreval ()
                        fimpara


                caso 3
                        para i de 1 ate 3 faca
                                para j de 1 ate 3 faca
                                        se (i > j) ou (i = j) entao
                                                escreva (A[i,j]:3)
                                        senao
                                                escreva ("   ")
                                        fimse
                                fimpara
                                escreval ()
                        fimpara


        fimescolha
fimprocedimento


Inicio
        topo ()
        recebervalores ()
        limpatela
        topo ()
        mostrarmatriz ()
        validando ()
        limpatela
        tabela ()
        leia (opcao)
        limpatela
        topo ()
        matrizescolhida ()


Fimalgoritmo