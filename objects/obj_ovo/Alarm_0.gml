var inst_sombra = instance_find(obj_sombra,0);

var  inst_personagem = instance_create_layer(inst_sombra.x+20,  inst_sombra.y-5,"Instances", obj_personagem);



inst_sombra.image_alpha = 1;

global.nasceu = true;
inst_personagem.depth =-10;
layer_set_visible("Interface",true);
sprite_index = noone;