int [][]table={
        {3,3,3,3,0,3,0,3,0,3,0,3,0,3,3,3,3},
        {3,3,3,0,3,0,3,0,3,0,3,0,3,0,3,3,3},
        {3,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,3},
        {3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3},
        {0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0},
        {3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3},
        {3,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,3},
        {3,3,3,0,3,0,3,0,3,0,3,0,3,0,3,3,3},
        {3,3,3,3,0,3,0,3,0,3,0,3,0,3,3,3,3}};
		
int [][]map={
        {3,3,3,3,1,3,1,3,1,3,1,3,1,3,3,3,3},
        {3,3,3,1,3,1,3,1,3,1,3,1,3,1,3,3,3},
        {3,3,0,3,0,3,1,3,1,3,1,3,0,3,0,3,3},
        {3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3},
        {0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0},
        {3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3},
        {3,3,0,3,0,3,2,3,2,3,2,3,0,3,0,3,3},
        {3,3,3,2,3,2,3,2,3,2,3,2,3,2,3,3,3},
        {3,3,3,3,2,3,2,3,2,3,2,3,2,3,3,3,3}};		
		
int w,h;
int r=48;
int tour = 1;
int score_player_1 = 0, score_player_2 = 0;

//Pion j1_pion[14],j2_pion[14];
ArrayList<Pion> j1_pion = new ArrayList<Pion>();
ArrayList<Pion> j2_pion = new ArrayList<Pion>();
ArrayList<Pion> pions = new ArrayList<Pion>();
ArrayList<Pion> selected = new ArrayList<Pion>();
ArrayList<Pion> selected_temp = new ArrayList<Pion>();
ArrayList<Pion> selected_par_ordre = new ArrayList<Pion>();
ArrayList<Pion> selected_autre = new ArrayList<Pion>();

void init_pions(){
int p1=0,p2=0;
for(int i=0;i<9;i++){
	for(int j=0;j<17;j++){
	
		if(map[i][j]==1){
			j1_pion.add(new Pion(i,j,p1,1)); //println("j1_pion " + i + " " + j );
			pions.add(p1 , new Pion(i,j,p1,1));// println("pions pos  " + p1 + " " + i + " " + j );
			p1++;
		}
		if(map[i][j]==2){
			j2_pion.add(new Pion(i,j,p2,2));// println("j2_pion " + i + " " + j );
			pions.add(14 + p2 , new Pion(i,j,p2,2));// println("pions pos" + (14+p2) + " " + i + " " + j );
			p2++;
		}
	}
	

}
}

boolean distance_OK(int i,int j, int x, int y){
	
	if(   (i==x) && ((j-2)==y)
		||(i==x) && ((j+2)==y)
		||((i-1)==x) && ((j-1)==y)
		||((i-1)==x) && ((j+1)==y)
		||((i+1)==x) && ((j-1)==y)
		||((i+1)==x) && ((j+1)==y)  ) return true;
		
	else 
		return false;
			
		
}

boolean fleche_distance_OK(int i,int j, int x, int y){
	
	
	if(   ((i-1)==x) && ((j-1)==y)
		||((i-1)==x) && ((j+1)==y)
		||((i+1)==x) && ((j-1)==y)
		||((i+1)==x) && ((j+1)==y)  ) return true;
		
	else 
		return false;	
		
}


void divide(){
  for(int i=0;i<w;i++){
    for(int j=0;j<h;j++){
      if(i%r==0 && j%r==0) {
        if(table[j/r][i/r]==0 || table[j/r][i/r]==1 || table[j/r][i/r]==2){
          fill(220);stroke(0);
        }else{
          fill(200);noStroke();
        }
		
		
		
		
        rect(i,j,r,r);}
    }
	
	
  }
  
  for(int i=0;i<17;i++){
		for(int j=0;j<9;j++){
			if(map[j][i]==1){
					fill(0,0,0);
					//noStroke();
					ellipse(i*r+r/2,j*r+r/2,r,r);
					
			}
			if(map[j][i]==2){
					fill(255,255,255);
					//noStroke();
					ellipse(i*r+r/2,j*r+r/2,r,r);
					
			}
		}	
	}
	
	for(int i=0;i<selected.size();i++){
		fill(0,255,0);
		ellipse(selected.get(i).y*r+r/2,selected.get(i).x*r+r/2,r,r);
	}
}

// int chercher_id(int i , int j){
	
	// for(int i=0;i<j1_pion.size();i++){
		
	// }
// }

void select(int x, int y){
	
	Pion p = null;
	for(int i=0;i<pions.size();i++){
		if(pions.get(i).equals(x,y))
			p = new Pion(x,y,pions.get(i).id,pions.get(i).player);
	}
	
	if((p != null)&&(!selected.contains(p)) ){
		
		selected.add(p);
		println(p.toString());
	}
}

void deselect_all(){
	selected.clear();
	selected_temp.clear();
}

boolean deplacement_Autorise(ArrayList<Pion> selected,int x,int y){
	
	selected_temp.clear();
	arrayList_cpy(selected_temp,selected);
	println("selected_temp : ___");
	for(int i=0;i<selected_temp.size();i++){
		println(selected_temp.get(i).toString());
	}
	
	if(selected.size() == 1){
		if(distance_OK(selected.get(0).x ,selected.get(0).y , x, y) && map[x][y]==0){
			//println("TRUE");
			mise_a_jour_pions(selected,x,y ,0, 0);
			return true;
		} else 
				return false;
	}
	
	if(selected.size() == 2){
		trier_selected(selected);
		int x0,x1,y0,y1;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		//println("deplacement_Autorise 2 pions  y="+y+" y0="+y0+" y1="+y1 );
		if(aligner(selected).equals("H_2")){
			//trier_selected(selected);
			//println(" == H_2");
			if(x0 == x && x1 == x){
				//println("x1 == x");
				if((y0 - y) == 2 ){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,0);
					return true;
				}
				if((y1 - y) == -2 ){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,1,tour);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			}
			
		}
		
		if(aligner(selected).equals("DG_2")){
			//trier_selected(selected);
			//println(" == H_2");
			
				//println("x1 == x");
				if((x0 - x == 1 ) && ( y0 - y == 1)){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,0);
					return true;
				}
				if((x1 - x == -1 ) && ( y1 - y == -1)){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,1,tour);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			
			
		}
		
		if(aligner(selected).equals("DD_2")){
			//trier_selected(selected);
			//println(" == H_2");
			
				//println("x1 == x");
				if((x0 - x == -1 ) && ( y0 - y == 1)){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,0);
					return true;
				}
				if((x1 - x == 1 ) && ( y1 - y == -1)){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,1,tour);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			
			
		}
		
		// déplacement en flèches
		selected.clear();
		arrayList_cpy(selected,selected_par_ordre);
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		int diff_x = x - x1;
		int diff_y = y - y1;
		//println("x0="+x0+" y0="+y0+" x1="+x1+" y1="+y1+" x="+x+" y="+y +" diff_x="+diff_x+" diff_y="+diff_y);
		//println("map["+x+"]["+y+"]="+map[x][y] + " map["+(x0 + diff_x)+"]["+(y0 + diff_y)+"]="+map[x0 + diff_x][y0 + diff_y]);
		if(   (fleche_distance_OK(x1,y1,x,y) && map[x][y]==0 )
		    &&(fleche_distance_OK(x0,y0,x0 + diff_x, y0 + diff_y) && map[x0 + diff_x][y0 + diff_y]==0 ) ) {
				
			println("fleche_2 ok");
			mise_a_jour_pions(selected,x,y,1,0);
			mise_a_jour_pions(selected,x0 + diff_x , y0 + diff_y,0,0);
			
			return true;
			
		}
		
	}
	
	if(selected.size() == 3){
		
		trier_selected(selected);
		int x0,x1,x2,y0,y1,y2;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		x2 = selected.get(2).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		y2 = selected.get(2).y;
		//println("deplacement_Autorise 2 pions  y="+y+" y0="+y0+" y1="+y1 );
		if(aligner(selected).equals("H_3")){
			//trier_selected(selected);
			//println(" == H_2");
			if(x0 == x && x1 == x && x2 == x){
				//println("x1 == x");
				if((y0 - y) == 2 ){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,tour);
					mise_a_jour_pions(selected,x1,y1,2,0);
					return true;
				}
				if((y2 - y) == -2 ){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,2,tour);
					mise_a_jour_pions(selected,x2,y2,1,0);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			}
			
		}
		
		if(aligner(selected).equals("DG_3")){
			//trier_selected(selected);
			//println(" == H_2");
			
				//println("x1 == x");
				if((x0 - x == 1 ) && ( y0 - y == 1)){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,tour);
					mise_a_jour_pions(selected,x1,y1,2,0);
					return true;
				}
				if((x2 - x == -1 ) && ( y2 - y == -1)){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,2,tour);
					mise_a_jour_pions(selected,x2,y2,1,0);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			
			
		}
		
		if(aligner(selected).equals("DD_3")){
			//trier_selected(selected);
			//println(" == H_2");
			
				//println("x1 == x");
				if((x0 - x == -1 ) && ( y0 - y == 1)){  // deplacement à gauche
					mise_a_jour_pions(selected,x,y,0,tour);
					mise_a_jour_pions(selected,x0,y0,1,tour);
					mise_a_jour_pions(selected,x1,y1,2,0);
					return true;
				}
				if((x2 - x == 1 ) && ( y2 - y == -1)){ // deplacement à droite
					mise_a_jour_pions(selected,x,y,2,tour);
					mise_a_jour_pions(selected,x2,y2,1,0);
					mise_a_jour_pions(selected,x1,y1,0,0);
					return true;
				} 
			
			
		}
		
		// déplacement en flèches
		selected.clear();
		arrayList_cpy(selected,selected_par_ordre);
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		x2 = selected.get(2).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		y2 = selected.get(2).y;
		int diff_x = x - x2;
		int diff_y = y - y2;
		//println("x0="+x0+" y0="+y0+" x1="+x1+" y1="+y1+" x="+x+" y="+y +" diff_x="+diff_x+" diff_y="+diff_y);
		//println("map["+x+"]["+y+"]="+map[x][y] + " map["+(x0 + diff_x)+"]["+(y0 + diff_y)+"]="+map[x0 + diff_x][y0 + diff_y]);
		if(   (fleche_distance_OK(x2,y2,x,y) && map[x][y]==0 )
		    &&(fleche_distance_OK(x1,y1,x1 + diff_x, y1 + diff_y) && map[x1 + diff_x][y1 + diff_y]==0 )
			&&(fleche_distance_OK(x0,y0,x0 + diff_x, y0 + diff_y) && map[x0 + diff_x][y0 + diff_y]==0 )		) {
				
			println("fleche_3 ok");
			mise_a_jour_pions(selected,x,y,2,0);
			mise_a_jour_pions(selected,x1 + diff_x , y1 + diff_y,1,0);
			mise_a_jour_pions(selected,x0 + diff_x , y0 + diff_y,0,0);
			
			return true;
			
		}
	}
	
	println("non autorisé !!!");
	
	return false;
}

boolean poussee_Autorisee(int x , int y){
	
	if(selected.size() == 2){
		trier_selected(selected);
		int x0,x1,y0,y1;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		//println("deplacement_Autorise 2 pions  y="+y+" y0="+y0+" y1="+y1 );
		if(aligner(selected).equals("H_2")){
			
			if(x0 == x && x1 == x){
				
				if((y0 - y == 2) && (map[x][y]== autre_tour()) ){  // pousser à gauche
					
					selected_autre.clear();
					selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
					
					if(y >= 2){  // pour éviter index de map < 0
						
						if( map[x][y - 2]== 0 ){
							
							deplacement_Autorise(selected_autre,x, y-2);  // pousser le pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						if( map[x][y - 2]== 3 ){  //sortir le pion adverse
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} else{ // pion adverse est à la limite gauche de la map 
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
					
				}
				
				
				if((y1 - y) == -2 ){ // pousser à droite
				
					selected_autre.clear();
					selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
					
					if(y <= 14){  // pour éviter index de map > 16
						
						if( map[x][y + 2]== 0 ){
							
							deplacement_Autorise(selected_autre,x, y+2);  // pousser le pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						if( map[x][y + 2]== 3 ){  //sortir le pion adverse
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} else{  // pion adverse est à la limite droite de la map 
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
					
				} 
			}
			
		}
		
		
		
		if(aligner(selected).equals("DG_2")){
			
			if((x0 - x == 1 ) && (y0 - y == 1) && (map[x][y]== autre_tour()) ){  // pousser à gauche
				
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x >= 1) && (y >= 1) ){  // pour éviter index de map < 0
					
					if( map[x - 1][y - 1]== 0 ){
						
						deplacement_Autorise(selected_autre, x-1, y-1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x - 1][y - 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
				} else{  // pion adverse est à la limite haute de la map ou bien map[4][0] 
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			}
			
			
			if((x1 - x == -1 ) && ( y1 - y == -1)){ // pousser à droite
			
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x <= 7) && (y <= 15) ){  // pour éviter index de map > 16 ou > 8
					
					if( map[x + 1][y + 1]== 0 ){
						
						deplacement_Autorise(selected_autre,x+1, y+1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x + 1][y + 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
				} else{  // pion adverse est à la limite basse de la map ou bien map[4][16]
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			} 
			
			
		}
		
		
		if(aligner(selected).equals("DD_2")){
			
			if((x0 - x == -1 ) && (y0 - y == 1) && (map[x][y]== autre_tour()) ){  // pousser à gauche
				
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x <= 7) && (y >= 1) ){  // pour éviter index de map > 8 ou < 0
					
					if( map[x + 1][y - 1]== 0 ){
						
						deplacement_Autorise(selected_autre, x+1, y-1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x + 1][y - 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
				} else{  // pion adverse est à la limite haute de la map ou bien map[4][0] 
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			}
			
			
			if((x1 - x == 1 ) && ( y1 - y == -1)){ // pousser à droite
			
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x >= 1) && (y <= 15) ){  // pour éviter index de map > 16 ou > 8
					
					if( map[x - 1][y + 1]== 0 ){
						
						deplacement_Autorise(selected_autre,x-1, y+1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x - 1][y + 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
				} else{  // pion adverse est à la limite basse de la map ou bien map[4][16]
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			} 
			
			
		}  
		
	}
	
	
	if(selected.size() == 3){
		trier_selected(selected);
		int x0,x1,x2,y0,y1,y2;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		x2 = selected.get(2).x;
		y0 = selected.get(0).y;
		y1 = selected.get(1).y;
		y2 = selected.get(2).y;
		//println("deplacement_Autorise 2 pions  y="+y+" y0="+y0+" y1="+y1 );
		if(aligner(selected).equals("H_3")){
			
			if(x0 == x && x1 == x && x2 == x){
				
				if((y0 - y == 2) && (map[x][y]== autre_tour()) ){  // pousser à gauche
					
					selected_autre.clear();
					selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
					
					if(y >= 2){  // pour éviter index de map < 0
						
						if( map[x][y - 2]== 0 ){
							
							deplacement_Autorise(selected_autre,x, y-2);  // pousser le pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						if( map[x][y - 2]== 3 ){  //sortir le pion adverse
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						///////////////////////////////////////////////////////////////////////////
						if( map[x][y - 2] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
							
							selected_autre.add( new Pion(x,y-2,trouver_id_dans_pions(x,y-2),autre_tour()) );
							
							if(y >= 4){  // pour éviter index de map < 0
						
								if( map[x][y - 4]== 0 ){
									println("if( map[x][y - 4]== 0 ");
									trier_selected(selected_autre);
									afficher_arrayList(selected_autre);
									deplacement_Autorise(selected_autre,x, y-4);  // pousser les pions adverses
									//deplacement_Autorise(selected_autre,x, y-2);  // pousser le 1er pion adverse
									deplacement_Autorise(selected,x,y);
									return true;
								}
								
								if( map[x][y - 4]== 3 ){  //sortir le pion adverse
									
									mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
									score_plus(tour);
									mise_a_jour_pions(selected_autre,x,y-2,0,0); // pousser le 1er pion adverse
									deplacement_Autorise(selected,x,y);
									return true;
								}
								
							}else{ // pion adverse est à la limite gauche de la map 
							
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x,y-2,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
						
					} else{ // pion adverse est à la limite gauche de la map  //////// 3 vs 1 continue
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
					
				}
				
				
				if((y2 - y) == -2 ){ // pousser à droite
				
					selected_autre.clear();
					selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
					
					if(y <= 14){  // pour éviter index de map > 16
						
						if( map[x][y + 2]== 0 ){
							
							deplacement_Autorise(selected_autre,x, y+2);  // pousser le pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						if( map[x][y + 2]== 3 ){  //sortir le pion adverse
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
						///////////////////////////////////////////////////////////////////////////
						if( map[x][y + 2] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
							
							selected_autre.add( new Pion(x,y+2,trouver_id_dans_pions(x,y+2),autre_tour()) );
							
							if(y <= 12){  // pour éviter index de map < 0
						
								if( map[x][y + 4]== 0 ){
									
									trier_selected(selected_autre);
									//afficher_arrayList(selected_autre);
									deplacement_Autorise(selected_autre,x, y+4);  // pousser les pions adverses
									deplacement_Autorise(selected,x,y);
									return true;
								}
								
								if( map[x][y + 4]== 3 ){  //sortir le pion adverse
									
									mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
									score_plus(tour);
									mise_a_jour_pions(selected_autre,x,y+2,0,0); // pousser le 1er pion adverse
									deplacement_Autorise(selected,x,y);
									return true;
								}
								
							}else{ // pion adverse est à la limite gauche de la map 
							
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x,y+2,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
						
					} else{  // pion adverse est à la limite droite de la map 
							
							mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
							score_plus(tour);
							deplacement_Autorise(selected,x,y);
							return true;
						}
					
				} 
			}
			
		}
		
		
		
		if(aligner(selected).equals("DG_3")){
			
			if((x0 - x == 1 ) && (y0 - y == 1) && (map[x][y]== autre_tour()) ){  // pousser à gauche
				
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x >= 1) && (y >= 1) ){  // pour éviter index de map < 0
					
					if( map[x - 1][y - 1]== 0 ){
						
						deplacement_Autorise(selected_autre, x-1, y-1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x - 1][y - 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					///////////////////////////////////////////////////////////////////////////
					if( map[x - 1][y - 1] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
						
						selected_autre.add( new Pion(x-1,y-1,trouver_id_dans_pions(x-1,y-1),autre_tour()) );
						
						if((x >= 2) && (y >= 2)){  // pour éviter index de map < 0
					
							if( map[x - 2][y - 2]== 0 ){
								
								trier_selected(selected_autre);
								afficher_arrayList(selected_autre);
								deplacement_Autorise(selected_autre,x-2, y-2);  // pousser les pions adverses
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
							if( map[x - 2][y - 2]== 3 ){  //sortir le pion adverse
								
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x-1,y-1,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						}else{ // pion adverse est à la limite gauche de la map 
						
							mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
							score_plus(tour);
							mise_a_jour_pions(selected_autre,x-1,y-1,0,0); // pousser le 1er pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
					
				} else{  // pion adverse est à la limite haute de la map ou bien map[4][0] 
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			}
			
			if((x2 - x == -1 ) && ( y2 - y == -1)){ // pousser à droite
			
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x <= 7) && (y <= 15) ){  // pour éviter index de map > 16 ou > 8
					
					if( map[x + 1][y + 1]== 0 ){
						
						deplacement_Autorise(selected_autre,x+1, y+1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x + 1][y + 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					///////////////////////////////////////////////////////////////////////////
					if( map[x + 1][y + 1] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
						
						selected_autre.add( new Pion(x+1,y+1,trouver_id_dans_pions(x+1,y+1),autre_tour()) );
						
						if( (x <= 6) && (y <= 14) ){  // pour éviter index de map < 0
					
							if( map[x + 2][y + 2]== 0 ){
								
								trier_selected(selected_autre);
								afficher_arrayList(selected_autre);
								deplacement_Autorise(selected_autre,x+2, y+2); // pousser les pions adverses
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
							if( map[x + 2][y + 2]== 3 ){  //sortir le pion adverse
								
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x+1,y+1,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						}else{ // pion adverse est à la limite gauche de la map 
						
							mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
							score_plus(tour);
							mise_a_jour_pions(selected_autre,x+1,y+1,0,0); // pousser le 1er pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
					
				} else{  // pion adverse est à la limite basse de la map ou bien map[4][16]
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			} 
			
			
			
			
			
		}
		
		
		if(aligner(selected).equals("DD_3")){
			
			if((x0 - x == -1 ) && (y0 - y == 1) && (map[x][y]== autre_tour()) ){  // pousser à gauche
				
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x <= 7) && (y >= 1) ){  // pour éviter index de map > 8 ou < 0
					
					if( map[x + 1][y - 1]== 0 ){
						
						deplacement_Autorise(selected_autre, x+1, y-1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x + 1][y - 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					///////////////////////////////////////////////////////////////////////////
					if( map[x + 1][y - 1] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
						
						selected_autre.add( new Pion(x+1,y-1,trouver_id_dans_pions(x+1,y-1),autre_tour()) );
						
						if( (x <= 6) && (y >= 2) ){  // pour éviter index de map < 0 ou > 8
					
							if( map[x + 2][y - 2]== 0 ){
								
								trier_selected(selected_autre);
								afficher_arrayList(selected_autre);
								deplacement_Autorise(selected_autre,x-2, y-2);  // pousser les pions adverses
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
							if( map[x + 2][y - 2]== 3 ){  //sortir le pion adverse
								
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x+1,y-1,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						}else{ // pion adverse est à la limite gauche de la map 
						
							mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
							score_plus(tour);
							mise_a_jour_pions(selected_autre,x+1,y-1,0,0); // pousser le 1er pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
					
				} else{  // pion adverse est à la limite haute de la map ou bien map[4][0] 
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			}
			
			
			if((x2 - x == 1 ) && ( y2 - y == -1)){ // pousser à droite
			
				selected_autre.clear();
				selected_autre.add( new Pion(x,y,trouver_id_dans_pions(x,y),autre_tour()) );
				
				if( (x >= 2) && (y <= 14) ){  // pour éviter index de map < 0 ou > 16
					
					if( map[x - 1][y + 1]== 0 ){
						
						deplacement_Autorise(selected_autre,x-1, y+1);  // pousser le pion adverse
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					if( map[x - 1][y + 1]== 3 ){  //sortir le pion adverse
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
					
					///////////////////////////////////////////////////////////////////////////
					if( map[x - 1][y + 1] == autre_tour() ){  ////////////////  cas de 3 VS 2  /////////////////////////////
						
						selected_autre.add( new Pion(x-1,y+1,trouver_id_dans_pions(x-1,y+1),autre_tour()) );
						
						if( (x >= 2) && (y <= 14) ){  // pour éviter index de map < 0 ou > 16
					
							if( map[x - 2][y + 2]== 0 ){
								
								trier_selected(selected_autre);
								afficher_arrayList(selected_autre);
								deplacement_Autorise(selected_autre,x-2, y+2);  // pousser les pions adverses
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
							if( map[x - 2][y + 2]== 3 ){  //sortir le pion adverse
								
								mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
								score_plus(tour);
								mise_a_jour_pions(selected_autre,x-1,y+1,0,0); // pousser le 1er pion adverse
								deplacement_Autorise(selected,x,y);
								return true;
							}
							
						}else{ // pion adverse est à la limite gauche de la map 
						
							mise_a_jour_pions(selected_autre,-1,-1,1,0); // faire sortir le 2ème pion adverse
							score_plus(tour);
							mise_a_jour_pions(selected_autre,x-1,y+1,0,0); // pousser le 1er pion adverse
							deplacement_Autorise(selected,x,y);
							return true;
						}
						
					} /////////////////////////// fin du cas 3 vs 2 //////////////////////////////
					
				} else{  // pion adverse est à la limite basse de la map ou bien map[4][16]
						
						mise_a_jour_pions(selected_autre,-1,-1,0,0); // faire sortir le pion adverse
						score_plus(tour);
						deplacement_Autorise(selected,x,y);
						return true;
					}
				
			} 
			
			
		}  
		
	}

	return false;
}

void mise_a_jour_pions(ArrayList<Pion> selected, int x, int y ,int i, int val_case_initiale_du_deplacement){ // i==position du pion à déplacer dans selected
	
	//val = 0;
	
	//for(int i=0;i<selected.size();i++){
		
		for(int p1=0;p1<j1_pion.size();p1++){
			//println("selected("+i+")  j1_pion("+p1);
			if(selected.get(i).equals(j1_pion.get(p1).x,j1_pion.get(p1).y)){
				j1_pion.get(p1).x = x;
				j1_pion.get(p1).y = y;
			}
		}
		
		for(int p2=0;p2<j2_pion.size();p2++){
			//println("selected("+i+")  j2_pion("+p2);
			if(selected.get(i).equals(j2_pion.get(p2).x,j2_pion.get(p2).y)){
				j2_pion.get(p2).x = x;
				j2_pion.get(p2).y = y;
			}
		}
		
		int indice_pion = -1;
		
		for(int p=0;p<pions.size();p++){
			//println("selected("+i+")  pions("+p);
			if(selected.get(i).equals(pions.get(p).x,pions.get(p).y)){
				pions.get(p).x = x;
				pions.get(p).y = y;
				indice_pion = p;
			}
		}
		
		map[selected.get(i).x][selected.get(i).y] = val_case_initiale_du_deplacement;
		
		if(x>=0 && y>=0){
			map[x][y] = selected.get(i).player;
			
		} else  // cas de sorti du pion
			println("mise à jour pions sorti " + pions.get(indice_pion).toString() );
		
	//}
	
	
}

int trouver_id_dans_pions(int x, int y){
	
	
	for(int p=0;p<pions.size();p++){
			//println("selected("+i+")  pions("+p);
			if(pions.get(p).equals(x,y)){
				
				return pions.get(p).id;
			}
		}
		
	return -1;	
}

void tour_suivant(){
	
	if(tour == 1)
		tour = 2;
	else 
		tour = 1;
}

int autre_tour(){
	
	if(tour == 1)
		return 2;
	
	return 1;
}

void arrayList_cpy(ArrayList<Pion> destination, ArrayList<Pion> source){
	
	for(int i=0;i<source.size();i++){
		destination.add( source.get(i));
	}
}

void afficher_arrayList(ArrayList<Pion> a){
	
	for(int i=0;i<a.size();i++){
		println(a.get(i).toString());
		
	}
}

void trier_selected(ArrayList<Pion> selected){
	 int min_y = 20, indice_min=0;
	
	ArrayList<Pion> selected_trie = new ArrayList<Pion>();
	while(selected.size() != 0){
		
			min_y = 20;
			for(int i=0;i<selected.size();i++){
				
					 if(selected.get(i).y < min_y){
						min_y = selected.get(i).y;
						indice_min = i;
						
					 }	
					
				
			}
			
			//println("min_y= "+min_y + " indice_min= " + indice_min);
			selected_trie.add( selected.get(indice_min));
			selected.remove(indice_min);
			
	}	
	
	//selected = selected_trie;
	arrayList_cpy(selected,selected_trie);
	// for(int i=0;i<selected.size();i++){
		// println("selected "+selected.get(i).toString());
		// println("selected_trie "+selected_trie.get(i).toString());
	// }
}



String aligner(ArrayList<Pion> selected){
	trier_selected(selected);
	if(selected.size()==2){
		int x0,x1;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		
		if( (x1 - x0) == 0 ) return "H_2";
		if( (x1 - x0) == 1 ) return "DG_2";
		if( (x1 - x0) == -1 ) return "DD_2";
		
				
	}
	
	if(selected.size()==3){
		int x0,x1,x2;
		x0 = selected.get(0).x;
		x1 = selected.get(1).x;
		x2 = selected.get(2).x;
		
		if( ( (x1 - x0) == 0 ) && (x2 - x1) == 0 )   return "H_3";
		if( ( (x1 - x0) == 1 ) && (x2 - x1) == 1 )   return "DG_3";
		if( ( (x1 - x0) == -1 ) && (x2 - x1) == -1 )   return "DD_3";
		
	}
	
	return "FAUX";
}




void mouseClicked(){
	
	if(map[mouseY/r][mouseX/r]==tour){
		if(mouseButton==LEFT){
			
			//println("Pion " + mouseY/r +" " + mouseX/r);
			if(selected.size()==0){
				select(mouseY/r , mouseX/r );
			}
			
			if(selected.size()==1){
				
				if(distance_OK(selected.get(0).x ,selected.get(0).y , mouseY/r , mouseX/r)){
					select(mouseY/r , mouseX/r );
					selected_par_ordre.clear();
					arrayList_cpy(selected_par_ordre,selected);
					println( aligner(selected));
				}
				
			}
			
			if(selected.size()==2){
				selected_temp.clear();
				if((selected.get(0).y != mouseX/r) && (selected.get(1).y != mouseX/r)){
					arrayList_cpy(selected_temp,selected); //pour réstaurer au cas où alignement FAUX
					
					
					select(mouseY/r , mouseX/r );
					
					if(!aligner(selected).equals("FAUX")){
						println(aligner(selected));
						
						for(int i=0;i<pions.size();i++){ // pour ajouter le dernier pion aligné dans selected_par_ordre et chercher son id
							if(pions.get(i).equals(mouseY/r , mouseX/r))
								selected_par_ordre.add( new Pion(mouseY/r , mouseX/r,pions.get(i).id,pions.get(i).player));
						}
					}else {
						println("FAUX");
						selected.clear();
						arrayList_cpy(selected,selected_temp); //réstaurer selected à 2 éléments
						for(int i=0;i<selected.size();i++){
						println("selected "+selected.get(i).toString());
						
					}
					}
				}
				
			}
			
			
		}
	}	
	
	if(map[mouseY/r][mouseX/r]==0){  /////////////////////////// deplacement
		
		if(selected.size() == 1){
			if(deplacement_Autorise(selected, mouseY/r,mouseX/r )){
				println("TRUE");
				// mise_a_jour_pions(selected,mouseY/r,mouseX/r ,0, 0);
				deselect_all();
				tour_suivant();
			}
		}
		
		if(selected.size() == 2){
			if(deplacement_Autorise(selected, mouseY/r,mouseX/r )){
				println("TRUE");
				//mise_a_jour_pions(selected,mouseY/r,mouseX/r ,0, 0);
				deselect_all();
				tour_suivant();
			}
		}
		
		if(selected.size() == 3){
			if(deplacement_Autorise(selected, mouseY/r,mouseX/r )){
				println("TRUE");
				//mise_a_jour_pions(selected,mouseY/r,mouseX/r ,0, 0);
				deselect_all();
				tour_suivant();
			}
		}
		
	}
	
	
	if(map[mouseY/r][mouseX/r]==autre_tour()){  /////////////////////////// pousser le pion adverse
	
		if(selected.size() == 2){
			if(poussee_Autorisee(mouseY/r,mouseX/r )){
				println("TRUE");
				//mise_a_jour_pions(selected,mouseY/r,mouseX/r ,0, 0);
				deselect_all();
				tour_suivant();
			}
		}
		
		if(selected.size() == 3){
			if(poussee_Autorisee(mouseY/r,mouseX/r )){
				println("TRUE");
				//mise_a_jour_pions(selected,mouseY/r,mouseX/r ,0, 0);
				deselect_all();
				tour_suivant();
			}
		}
	
	}
	
	
	
	if(mouseButton==RIGHT){
			
		deselect_all();	
	}
}

// void dessine(){
    // fill(this.couleur);
    // noStroke();
    // ellipse(this.x*this.r+this.r/2,this.y*this.r+this.r/2,this.r,this.r);
  // }
		
void score_plus(int tour){
	if(tour == 1)
		score_player_1 ++;
	else
		score_player_2 ++;
}		
		
void texts(){
  fill(150);
  rect(w,0,width-w,h);
  w=816;h=432;
  fill(0);
  textSize(20);
  text("Player 1",816,50);
  text("score: "+score_player_1,816,70);
  if(tour==2) fill(150,0,0);
  text("tour ="+tour,816,230);
  fill(150,0,0);
  text("Player 2",816,400);
  text("score: "+score_player_2,816,420);
}

void keyPressed(){
  if(key=='t')
	  tour_suivant();
}
		
void matrice(){
   divide();
  // for(int i=0;i<all.size();i++){
    // Jeton j=all.get(i);
    // j.dessine();
  // }
  // texts();
}

void setup(){
  w=816;h=432; 
  size(930,432);
  // putA();putB();
  //tour=(int)random(1,3);
  /*select(getJ(8,2));
  select(getJ(9,1));*/
  init_pions();
  //println( distance_OK(6,6,6,5));
  matrice();
  
}
void draw(){
  matrice();
  texts();
}