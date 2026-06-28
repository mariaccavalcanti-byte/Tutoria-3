programa
{
	funcao inicio()
	{
		// Variáveis (Etapa 3 - Exigência 1)
		inteiro opcao = 0
		logico livroEmprestado = falso
		cadeia nomeLivro = "Nenhum"
		inteiro diasAtraso = 0
		real valorMulta = 0.0

		// Estrutura de repetição (Etapa 3 - Exigência 4)
		enquanto (opcao != 4)
		{
			// Menu com 4 opções (Etapa 3 - Exigência 7)
			escreva("\n====================================\n")
			escreva("     SISTEMA DA BIBLIOTECA ESCOLAR    \n")
			escreva("====================================\n")
			escreva("1 - Registrar Empréstimo\n")
			escreva("2 - Registrar Devolução (com cálculo de multa)\n")
			escreva("3 - Consultar Status do Livro\n")
			escreva("4 - Sair do Sistema\n")
			escreva("Escolha uma opção: ")
			leia(opcao)
			limpa()

			// Estrutura escolha/caso (Etapa 3 - Exigência 5)
			escolha (opcao)
			{
				caso 1:
					// Estrutura condicional (Etapa 3 - Exigência 3)
					// Operador relacional == (Etapa 3 - Exigência 2)
					se (livroEmprestado == verdadeiro)
					{
						escreva("Alerta: O livro '", nomeLivro, "' já está emprestado no momento!\n")
					}
					senao
					{
						escreva("Digite o nome do livro que deseja emprestar: ")
						leia(nomeLivro)
						livroEmprestado = verdadeiro
						escreva("Sucesso: Empréstimo do livro '", nomeLivro, "' registrado!\n")
					}
					pare

				caso 2:
					se (livroEmprestado == falso)
					{
						escreva("Aviso: Não há nenhum livro pendente de devolução.\n")
					}
					senao
					{
						escreva("O livro devolvido é o '", nomeLivro, "'?\n")
						escreva("Quantos dias de atraso na devolução? (Digite 0 se não atrasou): ")
						leia(diasAtraso)

						// Operador relacional > e Estrutura condicional
						se (diasAtraso > 0)
						{
							// Cálculo matemático e Operadores aritméticos (Etapa 3 - Exigência 6 e 2)
							valorMulta = diasAtraso * 2.00
							escreva("Atenção! Livro devolvido com atraso.\n")
							escreva("Multa gerada: R$ ", valorMulta, "\n")
						}
						senao
						{
							escreva("Sucesso: Livro devolvido dentro do prazo. Sem multas!\n")
						}
						
						// Reseta as variáveis do livro
						livroEmprestado = falso
						nomeLivro = "Nenhum"
					}
					pare

				caso 3:
					escreva("----- STATUS ATUAL -----\n")
					escreva("Livro no sistema: ", nomeLivro, "\n")
					
					se (livroEmprestado == verdadeiro)
					{
						escreva("Situação: INDISPONÍVEL (Emprestado)\n")
					}
					senao
					{
						escreva("Situação: DISPONÍVEL para empréstimo\n")
					}
					pare

				caso 4:
					escreva("Encerrando o sistema da biblioteca. Até logo!\n")
					pare

				caso contrario:
					escreva("Opção inválida! Escolha um número de 1 a 4.\n")
					pare
			}
		}
	}
}

    
  
