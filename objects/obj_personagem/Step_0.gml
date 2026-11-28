


if(global.estado_atual == ESTADOS.FELIZ)
{
	global.nivel_feliz -= taxa_diminuicao_feliz;
	global.nivel_alimento -= taxa_diminuicao_fome;
	global.nivel_limpeza -= taxa_diminuicao_limpeza;
		
}else if(global.estado_atual == ESTADOS.ENTEDIADO) global.nivel_feliz -= taxa_diminuicao_feliz;
else if(global.estado_atual == ESTADOS.FOME) global.nivel_alimento-= taxa_diminuicao_fome;
else if(global.estado_atual == ESTADOS.SUJO) global.nivel_limpeza -= taxa_diminuicao_limpeza;



var _altera_felicidade = verifica_nivel(global.nivel_feliz);
var _altera_alimento = verifica_nivel(global.nivel_alimento);
var _altera_limpeza = verifica_nivel(global.nivel_limpeza);

switch (global.estado_atual)
{
	case ESTADOS.FELIZ:
	#region case feliz
	if(_altera_felicidade == -1)
	{
		global.alternando = true;
		
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -=1;	
		}
		else
		{
			global.estado_atual = ESTADOS.ENTEDIADO;
			delay_alterna_estados = 60;
		}	
	}else if (_altera_alimento == -1)
	{
			global.alternando = true;
		
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -=1;	
		}
		else
		{
			global.estado_atual = ESTADOS.FOME;
			delay_alterna_estados = 60;
		}	
		
	} else if(_altera_limpeza == -1)
	{
			global.alternando = true;
		
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -=1;	
		}
		else
		{
			global.estado_atual = ESTADOS.SUJO;
			delay_alterna_estados = 60;
		}	
		
	}
	
	break;
	#endregion
	
	case ESTADOS.ENTEDIADO:
	#region case entediado
	if(_altera_felicidade == 0)
	{
		global.alternando = true;
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.MORTO;
			delay_alterna_estados = 60;
		}
	}else if (_altera_felicidade == 1)
	{
		global.alternando = true	
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.BRINCANDO;
			delay_alterna_estados = 60;
		}
	}
	
	
	break;
	#endregion
	
	case ESTADOS.BRINCANDO:
	#region case brincando
	if(tempo_brincando > 0)
	{
		if(tempo_brincando == 60)
		{
			global.alternando = true;	
		}
		tempo_brincando -=1;
		
		
	}
	else
	{
		tempo_brincando = 10*60;
		global.estado_atual = ESTADOS.FELIZ;
	}

	break;
	#endregion
	
	case ESTADOS.FOME:
	#region case fome
	if(_altera_alimento == 0)
	{
		global.alternando = true;
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.MORTO;
			delay_alterna_estados = 60;
		}
	}else if (_altera_alimento == 1)
	{
		global.alternando = true	
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.COMENDO;
			delay_alterna_estados = 60;
		}
	}
	
	break;
	#endregion
	
	case ESTADOS.COMENDO:
	#region case comendo
	if(tempo_comendo > 0)
	{
		if(tempo_comendo == 60)
		{
			global.alternando = true;	
		}
		tempo_comendo-=1;
		
		
	}
	else
	{
		tempo_comendo = 6*60;
		global.estado_atual = ESTADOS.FELIZ;
	}
	
	break;
	#endregion
	
	case ESTADOS.SUJO:
	#region Sujo
	if(_altera_limpeza == 0)
	{
		global.alternando = true;
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.MORTO;
			delay_alterna_estados = 60;
		}
	}else if (_altera_limpeza == 1)
	{
		global.alternando = true	
		if(delay_alterna_estados > 0)
		{
			delay_alterna_estados -= 1;	
		}
		else
		{
			global.estado_atual = ESTADOS.BANHO;
			delay_alterna_estados = 60;
		}
	}
	
	break;
	#endregion
	case ESTADOS.BANHO:
	#region banho
	if(tempo_banho > 0)
	{
		if(tempo_banho == 60)
		{
			global.alternando = true;	
		}
		tempo_banho-=1;
		
		
	}
	else
	{
		tempo_banho = 8*60;
		global.estado_atual = ESTADOS.FELIZ;
	}
	
	
	break;
	#endregion
	case ESTADOS.MORTO:
	alarm[0] = 1;
	alarm[3] = 5*60; 
	global.estado_atual = noone;
	break;
	
}

altera_animacao(global.estado_atual);