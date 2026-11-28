
if(!global.nasceu)
{
var _frase = choose("Quebre o ovo!", "Alo? tem alguém ai?", "Clique, clique, clique!");

// cria o balão acima do ovo
var _balao = instance_create_layer(x + 200, y - 550, "Instances", obj_balao);
_balao.texto_para_exibicao = _frase;

// chama de novo depois de um tempo
//alarm[1] = irandom_range(60 * 3, 60* 6);

alarm[1] = 12*60;

}