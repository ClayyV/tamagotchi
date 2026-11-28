var _frase_aleatoria = noone;

switch(global.estado_atual)
{
	case ESTADOS.FELIZ:
	_frase_aleatoria = choose(frases_feliz[0],frases_feliz[1], frases_feliz[2], frases_feliz[3], frases_feliz[4], frases_feliz[5]);
	break;
	
	case ESTADOS.ENTEDIADO:
	_frase_aleatoria = choose(frases_entediado[0],frases_entediado[1], frases_entediado[2], frases_entediado[3],frases_entediado[4]);
	break;
	
	case ESTADOS.SUJO:
	_frase_aleatoria = choose(frases_sujo[0],frases_sujo[1], frases_sujo[2]);
	break;
	
	case ESTADOS.FOME:
		_frase_aleatoria = choose(frases_fome[0],frases_fome[1], frases_fome[2]);
	break;
	

	
	
}


if(_frase_aleatoria != noone) 
{
	var _inst_balao = instance_create_layer(x+80,y - sprite_height*1.30,"Instances", obj_balao);	
	_inst_balao.texto_para_exibicao = _frase_aleatoria;
	
	
}

alarm[1] = 12*60;

