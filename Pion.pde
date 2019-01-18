public class Pion{
	
int id;
int x,y;
int player;

public Pion(){};

public Pion(int x,int y,int id,int player){
	this.x=x;
	this.y=y;
	this.id=id;
	this.player=player;
}	

boolean equals(Object o){
    Pion j=(Pion) o;
    if(this.x==j.x && this.y==j.y) return true;
    return false;
  }
  
boolean equals(int x,int y){
    
    if(this.x==x && this.y==y) return true;
    return false;
  }  

public String toString(){
    return "Pion id= "+ id +" x="+ x+" y="+y +" player"+player;
  }  
}
