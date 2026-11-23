programa
{
	
	funcao inicio()
	{
		const inteiro MAX=100
		cadeia lista[MAX]

		inteiro i,cont


		escreva("quantos produtos vai ter na lista?(quantidade máxima =100!) :")
		leia(i)

		se(i>100 ou i<1){
			escreva("\n")
			escreva("digite uma quantidade entre 1 e 100 itens! :(")
			}

		para(cont=0;cont<=i-1;cont++){
			escreva("digite o produto ." , cont+1 , " : ")
			leia(lista[cont])
			
			
			}
		escreva("\n")
		escreva("sua lista :")
		para(cont=0;cont<=i-1;cont++){
			escreva("\n")
			escreva(lista[cont])
			}
		
	
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 416; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */