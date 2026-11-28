

if(!global.nasceu) sprite_index = spr_ovo;



if(cliques >= 5 and cliques < 10)
{
	image_index = 1;	
	
}else if(cliques >= 10 and cliques < 15)
{
	image_index = 2;	
	
}else if(cliques >= 15 and cliques < 20)
{
	image_index = 3;	
	
}else if(cliques >= 20 and cliques < 25)
{
	image_index = 4;	

}else if(cliques >= 25 )
{
	global.alternando  =  true;
	alarm[0] = 60; 
	cliques = 0;
	}
else
{
	image_index = 0;	
	
}