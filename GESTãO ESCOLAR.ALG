algoritmo "Avaliação educacional"
//
//
// Descrição   : programa que ajuda no cadastrado e lançamento de notas de alunos.
// Autores    : 1º)Domingas Pedro Lucas
//              2º)Lando Alberto Pedro
//              3º)Lando Kazinga José
//              4º)Soares Esteves Fernando
//              5º)Simão Pedro Macia
// Data atual : 02/04/2026
var
      opcao, quant, i, j: inteiro
      nome: vetor[1..50] de caractere
      numero: vetor[1..50] de inteiro
      n1,n2,n3,n4,media:vetor[1..50] de real
      estado: vetor[1..50] de caractere
      somMedia, medTurm, temp: real
      totRepro, totAprov: inteiro
      auxNome: caractere
      
funcao calcMediaVet(n1, n2, n3, n4:real): real
inicio
    retorne (n1 + n2 + n3 + n4 ) / 4
fimfuncao

inicio
      escreval("=========================================")
      escreval("==================MENU===================")
      escreval("=========================================")
      escreval("==========[1] CADASTRAR ALUNOS===========")
      escreval("==========[2] LANÇAR NOTAS    ===========")
      escreval("=========================================")
      escreval("=========================================")
      leia(opcao)

      escolha opcao
      
           caso 1
              quant <- 0
              limpatela
              escreval("================================")
              escreval("======CADASTRO DE ALUNOS========")
              escreval("================================")
              escreva("Quantos alunos deseja cadastrar?[max 50]: ")
              leia(quant)

              para i de 1 ate quant faca
                 escreval("Aluno ", i)
                 escreva("Nome: ")
                 leia(nome[i])
                 escreva("Nº matrícula: ")
                 leia(numero[i])
              fimpara

              limpatela
              escreval("================================")
              escreval("========LISTA DE ALUNOS=========")
              escreval("================================")
              para i de 1 ate quant faca
                 escreval("================================")
                 escreval("NOME ALUNO: ", nome[i])
                 escreval("Nº MATRÍCULA : ", numero[i])
                 escreval("================================")
              fimpara

        caso 2
           somMedia <- 0
           totAprov <- 0
           totRepro <- 0

           limpatela
           escreva("Quantos alunos vai lançar notas?[max 50]: ")
           leia(quant)

           limpatela
           para i de 1 ate quant faca
              escreval("ALUNO ", i, ":")
              escreva("NOME: ")
              leia(nome[i])
              escreva("Digite a primeira nota: ")
              leia(n1[i])
              escreva("Digite a segunda nota: ")
              leia(n2[i])
              escreva("Digite a terceira nota: ")
              leia(n3[i])
              escreva("Digite a quarta nota: ")
              leia(n4[i])

              media[i]<- calcMediaVet( n1[i], n2[i], n3[i], n4[i])
              somMedia <- somMedia + media[i]

              se media[i] < 10 entao
                 estado[i] <- "REPROVADO"
                 totRepro <- totRepro + 1
              senao
                 estado[i] <- "APROVADO"
                 totAprov <- totAprov + 1
              fimse

              limpatela
           fimpara

           medTurm <- somMedia / quant

           limpatela
           escreval("==============RELATÓRIO INDIVIDUAL===============")
           escreval("=================================================")
           escreval("|  NOME COMPLETO  |  MÉDIA  |  ESTADO  |")
           escreval("=================================================")
           para i de 1 ate quant faca
              escreval(   "|",  nome[i]:17, "|",    media[i]:0:2,     "   ",   " |", estado[i], " |" )
              escreval("=================================================")
           fimpara

           escreval("==============RELATÓRIO GERAL DA TURMA===========")
           escreval("=================================================")
           escreval("MÉDIA DA TURMA|", medTurm:0:2 , "|")
           escreval("-------------------------------------------------")
           escreval("TOTAL APROVADOS|", totAprov , "|")
           escreval("-------------------------------------------------")
           escreval("TOTAL REPROVADOS| ", totRepro , "|")
           escreval("=================================================")

           // ===== RANKING =====
           para i de 1 ate quant-1 faca
              para j de i+1 ate quant faca
                 se media[i] < media[j] entao

                    // troca média
                    temp <- media[i]
                    media[i] <- media[j]
                    media[j] <- temp

                    // troca nome
                    auxNome <- nome[i]
                    nome[i] <- nome[j]
                    nome[j] <- auxNome

                 fimse
              fimpara
           fimpara

           escreval("==============RANKING DOS ALUNOS=================")
           escreval("=================================================")
           para i de 1 ate quant faca
              escreval(i, "º lugar: ", nome[i]:20, media[i]:0:2)
           fimpara
           escreval("=================================================")

           outrocaso
           escreval("OPÇÃO INVÁLIDA!! DIGITE APENAS 1 OU 2.")

   fimescolha
fimalgoritmo
