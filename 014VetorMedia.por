programa
{
	
	funcao inicio()
	{
		real notas[4]
		real soma=0
		real media=0
		inteiro contador

		para(contador=0 ; contador<=3 ; contador++){
			
			escreva("digite a nota do aluno :")
		leia(notas[contador])
		escreva("\n")

		soma=(notas[contador]+soma)
			
			}

	media=(soma/4)
	escreva("\n")
	escreva("a média do aluno foi :",media)

	escreva("\n")

	se(media <6){
		escreva("o aluno esta reprovado!")
		}senao{
			escreva("o aluno esta na média ou acima da média!")
			}
	
		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 472; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */