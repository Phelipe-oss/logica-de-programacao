programa
{
	//VARIÁVEIS GLOBAIS :essas variáveis vão salvar as informações obtidas nas funções,
	//de modo que possamos cruzar informações para chegar em um resultado
	cadeia itens[100]
	cadeia quantidadeItens[100]
	inteiro totalItens = 0
	cadeia arquivoEstoque = "./estoque_dados.txt" 
	
	
	
	funcao inicio(){
	Menu()
	selecaoMenu()
	}
	
	
	funcao Menu(){		//essa é a parte grafica, que mostra as opções do menu na tela.
		inteiro selecao
		cadeia menu[7]
		inteiro x
		
		menu[0]= "        Menu :       " 
		menu[1]="1 cadastrar produtos"
		menu[2]="2 Adicionar quantidade ao estoque"
		menu[3]="3 Retirar produtos (itens ou quantidade)"
		menu[4]="4 Consultar estoque"
		menu[5]="5 Listar produtos"
		menu[6]="#Digite qualquer outra tecla para sair#"
			para (x=0 ; x <=6 ; x++){
			escreva(menu[x] , "\n","\n")
			}
			}

	funcao selecaoMenu(){		//essa parte linca a opção selecionada pelo usuário à sua respectiva função
		inteiro selecao=0
		cadeia adicionarProduto =" "
		escreva("\n Selecione uma opção :")
		leia(selecao)

		escolha(selecao){
		caso 1 :
			cadastroProdutos(adicionarProduto)
		pare
		caso 2 :
			adicionarQuantidade()
			
		pare
		caso 3 :
			retirarProdutos()
		pare
		caso 4 :
			consultarEstoque()
		pare
		caso 5 :
			listarProdutos()
			
		}
			
		
	}
		 

		
	funcao  cadastroProdutos(cadeia n){ //essa funçao é responsavel por cadastrar os produtos do usuário
		inteiro tLista
		inteiro contador
		inteiro selecao = 1
		escreva("defina o numero de itens para registro :")
		leia(tLista)

		para (contador = 0 ; contador < tLista ; contador++){
			escreva("item ." ,contador +1 , ":")
			leia(itens[totalItens])
			totalItens++
		}
		escreva("\n","digite 1 para voltar ao menu ou outra tecla para sair :")
		leia(selecao)
			escolha ( selecao ){
				caso 1 :  limpa()
						Menu()
						selecaoMenu()
				pare
			
			}
		
		}

	funcao adicionarQuantidade(){
		inteiro contador,selecao = 0
		escreva("defina a quantidade dos itens :","\n")
		para (contador = 0 ; contador < totalItens ; contador++ ){
		escreva("item :" ,contador+1 , "-" , itens[contador] , " quant. "  )
		leia(quantidadeItens[contador])
		}
		escreva("\n","digite 1 para voltar ao menu ou outra tecla para sair","\n")
		leia(selecao)
			escolha(selecao){
				caso 1 : limpa()
						Menu()
						selecaoMenu()
				pare
				}
			
		}

	funcao retirarProdutos(){
		inteiro i,selecao = 0
		cadeia nomeBusca
		logico encontrado = falso
			escreva("Digite o nome do produto que vc deseja alterar :")
			leia(nomeBusca)
			para (i = 0 ; i < totalItens ; i++){
				se (itens[i] == nomeBusca){
					encontrado = verdadeiro
					escreva("digite 1 para excluir o iten ou 2 para alterar a quantidade")
					leia(selecao)
					escolha (selecao ){
						caso 1 : itens[i] = " "
						pare
						caso 2 : escreva("Digite a quantidade em estoque")
								leia(quantidadeItens[i])
						pare
						
					}	
				}	
			}
			se (nao encontrado){
				escreva("\n","produto não encontrado no estoque!","\n")
			}
			escreva("\n","digite 1 para voltar ao menu ou outra tecla para sair","\n")
			leia(selecao)
			escolha(selecao){
				caso 1 :  limpa()
						Menu()
						selecaoMenu()
				pare
				}
		}

	funcao consultarEstoque(){
		cadeia nomeBusca
		inteiro i,selecao = 0
		logico encontrado = falso
			escreva("Digite o nome do produto para consulta :")
			leia(nomeBusca)
			para(i = 0 ; i < totalItens ; i++ ){
				se (itens[i] == nomeBusca) {
			 	escreva("\n","item.", i+1 ," .", itens[i] ," quant.",quantidadeItens[i],"\n","\n" )
			 	encontrado = verdadeiro
			 	}
			 }
			se(nao encontrado){
			 		escreva("Produto não encontrado!","\n","\n")
			 }
			escreva("\n","digite 1 para voltar ao menu ou outra tecla para sair","\n")
			leia(selecao)
			escolha(selecao){
				caso 1 : limpa()
						Menu()
						selecaoMenu()
				pare
				}	
	}

	funcao listarProdutos(){
		inteiro contador,selecao = 0
		para (contador=0;contador<totalItens;contador++){
		escreva("item :" ,contador+1," - ",itens[contador] , " quant. ",quantidadeItens[contador],"\n")	
			}
		escreva("\n","digite 1 para voltar ao menu, ou outra tecla para sair :")
		leia(selecao)
		escolha(selecao){
			caso 1 :  limpa()
					Menu()
					selecaoMenu()
			pare
					
			}
		}
		
		
}
	 
		

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 310; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */