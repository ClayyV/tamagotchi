enum ESTADOS
{
	FELIZ,
	ENTEDIADO,
	BRINCANDO,
	SUJO,
	BANHO,
	FOME,
	COMENDO,
	MORTO,
	OVO
	
	
}

global.estado_atual = ESTADOS.FELIZ;

global.nivel_feliz = random_range(90,110);
global.nivel_limpeza = random_range(90,110);
global.nivel_alimento = random_range(90,110);

taxa_diminuicao_feliz = 0.01;
taxa_diminuicao_limpeza = 0.01;
taxa_diminuicao_fome = 0.01;

alarm[2] = 3*60;

delay_alterna_estados = 60;

tempo_brincando = 10*60;
tempo_comendo = 6*60;
tempo_banho = 8*60;

frases_feliz = ["Qua dia maravilhoso!", "Você é tão especial para mim!", "Estou tão feliz!","A vida é boa demais!", "Estou radiante hoje!", "Nada pode me abalar!"]
frases_entediado = ["Nada para fazer...", "Vamos fazer algo?","Estou morrendo de tédio!","Isso aqui está parado de mais!", "O tempo não passa!"]
frases_fome = ["Minha barriga está roncando!","Que fome!", "Preciso de algo para comer..."]
frases_sujo = ["Eca, que cheiro ruim!", "Preciso de um banho!", "Minha calda está um nojo!"]



alarm[1] = 5*60
randomise();