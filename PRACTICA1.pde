import processing.serial.*;
Serial puerto;
float dato = 0.0, dato1=0.0, dato2=0.0;
String valor = "";
ArrayList<Float> graf1=new ArrayList<Float>();
ArrayList<Float> graf2=new ArrayList<Float>();
ArrayList<Float> graf3=new ArrayList<Float>();
int max = 200;

void setup(){
  size(600,600); 
  puerto=new Serial(this,"COM3",115200);
  puerto.bufferUntil('\n');
}

void draw(){
  background(0);
  textSize(16);

  fill(255,255,255);
  text("Dato Original: " + dato, 10, 20);

  fill(255,255,255);
  text("Dato Mapeado 1-50: " + dato1, 10, 120);

  fill(255,255,255);
  text("Dato Mapeado 50-100: " + dato2, 10, 220);
  noFill();

  stroke(100,255,255);
  beginShape();
  for(int i=0;i<graf3.size();i++){
    float y = 100 - map(graf3.get(i), 0, 500, 0, 50);
    vertex(i * (width / float(max)), y);
  }
  endShape();

  stroke(100,255,255);
  beginShape();
  for(int i=0;i<graf1.size();i++){
    float y = 200 - graf1.get(i);
    vertex(i * (width / float(max)), y);
  }
  endShape();

  stroke(100,255,255);
  beginShape();
  for(int i=0;i<graf2.size();i++){
    float y = 360 - graf2.get(i);   
    vertex(i * (width / float(max)), y);
  }
  endShape();
}

void serialEvent(Serial puerto){
  valor = puerto.readStringUntil('\n');
  if(valor != null){
    dato = float(valor);
    dato1 = map(dato,1,500,1,50);
    dato2 = map(dato,1,500,50,100);

    graf1.add(dato1);
    graf2.add(dato2);
    graf3.add(dato);

    if(graf1.size()> max) graf1.remove(0);
    if(graf2.size()> max) graf2.remove(0);
    if(graf3.size()> max) graf3.remove(0);
  }
}
