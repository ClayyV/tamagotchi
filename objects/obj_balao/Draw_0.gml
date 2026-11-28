
if(global.estado_atual !=ESTADOS.MORTO and global.estado_atual != ESTADOS.BRINCANDO and global.estado_atual != ESTADOS.COMENDO and global.estado_atual != ESTADOS.BANHO and global.alternando == false and global.estado_atual != noone)
{
draw_self();

draw_set_colour(#165563);
draw_set_font(fnt_personalizada);
draw_set_halign(fa_center);
draw_set_valign(fa_center);

//draw_text(x,y,texto_para_exibicao);

draw_text_ext(x,y,texto_para_exibicao,35, 450);

draw_set_halign(-1);
draw_set_valign(-1);
draw_set_colour(-1);
draw_set_font(-1);
}