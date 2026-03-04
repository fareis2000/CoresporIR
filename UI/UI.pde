import processing.serial.*

Serial myPort;
int valor = 0;
color coraual = color(30);
String cornome = "Aguardando cor.....";

void setup(){
  size(600, 400);
  smooth();
  
  myPort = new Serial(this, "COMX", 9600);
  
  myPort.bufferUntil('\n');
}

void draw(){
  background(40);
  
  if(valor > 850){
    coratual = color(255);
    cornome = "BRANCO";
  } else if (valor > 600 && valor <=850){
      coratual = color(255, 200, 0);
      cornome = "AMARELO / CLARO";
  } else if (valor > 350 && valor <=600){
      coratual = color(200, 50, 50);
      cornome = "vermelho";
  } else if (valor > 100 && valor <=350){
      coratual = color(50, 50, 200);
      cornome = "azul";
  } else{
      coratual = color(0);
      cornome = "preto";
  }
  
  noStroke();
  fill(coratual);
  rect(50, 50, 300, 250, 15);
  
  fill(80);
  rect(420, 50, 60, 250, 5);
  
  float alturabarra = map(valor, 0, 1023, 0, 1023);
  fill(0, 200, 150);
  rect(420, 300 - alturabarra, 60, alturabarra, 5);
  
  fill(255);
  textSize(20);
  textAlign(LEFT);
  text("Valor da refletancia: " + valor, 420, 330);
  
  textSize(24);
  text("cor estimada: " + cornome, 50, 340);
}

void serialRevent(Serial myPort){
  String inString = myPort.readStringUntil('\n');
  
  if (inString != null){
    inString = trim(inString);
    try {
      valor = int(inString);
    } catch(Exception e){
    }
  }
}
