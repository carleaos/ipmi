//CARLOS RODRIGUEZ 
//DECLARAR VARIABLES
  
  int pantalla = 1;

  //ANIMACIÓN TEXTO DESLIZANTE
  float textoX = 0;
  float destinoX = 0;       
  
  //ANIMACIÓN ZOOM IN DEL NOMBRE DEL GRUPO.
  float escala = 1.45;
  
  //ANIMACIÓN FADE IN DE LAS IMAGENES 
  float opacidad = 0;
  
  //ANIMACIÓN FLASH COMO TRANSICIÓN ENTRE PÁGINAS
  float flash = 0;
  
  // PARA AUTOMATIZAR EL CAMBIO DE PÁGINAS, CON UN TIEMPO ESTABLECIDO EN CADA UNA.
  int tiempoInicial = 0;    
  int duracion = 8000; // 8s x página
  
  int direccionEntrada = 1;
//RECURSOS
  PFont titulo; 
  PImage grupo, karina, winter, giselle, ningning, concepto;
  
  
  
void setup () {
 size (640, 480);
 smooth (); 
 titulo = loadFont ("Goldman-Bold-200.vlw");
 textFont(titulo);
 textAlign(CENTER, CENTER);
 
 //TODAS LAS IMÁGENES QUE UTILIZARÉ
 grupo = loadImage ("grupo.jpeg");
 karina = loadImage ("karina.jpg");
 winter = loadImage ("winter.jpg");
 giselle = loadImage ("giselle.jpg");
 ningning = loadImage ("ningning.jpg");
 concepto = loadImage ("concepto.jpg");
 
 //PARA QUE CARGUE UNA SOLA VEZ LA ANIMACIÓN DEL TEXTO EN INICIO DE IZQ A DCHA
 textoX = -width;
 destinoX = width/2;
 
} 

void draw () {
  background(13, 13, 18);
  
  textoX   = textoX + (destinoX - textoX) * 0.07; //EL TEXTO SE ACERCA AL DESTINO
  escala   = escala + (1.0 - escala) * 0.06; //EL TEXTO ESCALA
  opacidad = opacidad + 4; // EFECTO DE EDICIÓN CUANDO LA OPACIDAD VA SUBIENDO GRADUALMENTE HASTA MAX 255
  if (opacidad > 255) {
    opacidad = 255;
  }

 //PANTALLAS
  if (pantalla == 1) inicio();
  if (pantalla == 2) pKarina();
  if (pantalla == 3) pWinter();
  if (pantalla == 4) pGiselle();
  if (pantalla == 5) pNingning();
  if (pantalla == 6) concepto();
  if (pantalla == 7) Final();
  
  
// EFECTO DE TRANSICIÓN FLASH 
    if (flash > 0) {
    noStroke();
    fill(255, flash);
    rect(0, 0, width, height);
    flash = flash - 18;
    if (flash < 0) {
      flash = 0;
    }
  }

//IMPORTANTE LA WEA PARA EL AVANCE AUTOMÁTICO 
if (pantalla >= 2 && pantalla <= 6) {
    if (millis() - tiempoInicial > duracion) {
      flash    = 200;
      pantalla = pantalla + 1;
      tiempoInicial = millis();
      opacidad = 0;
      escala   = 1.45;
   
//ANIMACIONES
   if (direccionEntrada == 1) {
        textoX           = -width;
        direccionEntrada = -1;       //ENTRADA DE TEXTO IZQ A DCHA, VICEVERSA.
      } else {
        textoX           = width * 2;
        direccionEntrada = 1;
      }
   
    if (pantalla >= 2 && pantalla <= 5) { 
        destinoX = width * 0.73;
      }                                     
    
    if (pantalla == 6 || pantalla == 7) { //DE LA ULTIMA PANTALLA TEXTO AL FRENTE
        destinoX = width / 2;
      }
    }
  }
}

// 1° PANTALLA -- GRUPO/INICIO
void inicio() {
  tint(255, opacidad);
  image(grupo, 0, 0, width, height);
  noTint();

//OVERLAY OSCURO
  fill(0, 0, 0, 160);
  rect(0, 0, width, height);

//ANIMACIÓN DE TÍTULO CON ZOOM
 // Título con zoom
  pushMatrix();
    translate(width/2, 45);
    scale(escala);
    fill(255);
    textSize(100);
    text("AESPA", 0, 0);
  popMatrix();
  
 //SUBTEXTO CON LA ANIMACION DESLIZANTE 
  textSize(28);
  fill(180);
  text("Pioneras del concepto 'Metaverso'\n en la industria musical global.",textoX, 250);
  
 //BOTÓN PARA EMPEZAR
 push(); 
  noFill();
  stroke(255, 180);
  strokeWeight(1); 
  rectMode(CENTER); 
  rect(width/2, 310, 160, 50, 4);
  noStroke();
 pop(); 
  
  fill(255);
  textSize(20);
  text("EMPEZAR", width/2, 310);
}

//2° PANTALLA

void pKarina () {
//ANIMACIÓN FADE IN EN MITAD IZQ
  tint(255, opacidad);
  image(karina, 0, 0, width * 0.56, height);
  noTint();

// PANEL OSCURO DERECHO
  fill(9, 9, 11, 240);
  rect(width * 0.56, 0, width * 0.44, height);

//LINEA VERTICAL DE SEPARACIÓN IMAGEN|TEXTO
  stroke(255, 100);
  strokeWeight(1);
  line(width * 0.56 + 2, 50, width * 0.56 + 2, height - 50);
  noStroke();

// NUMERO DE LA PÁGINA
  textSize(11);
  fill(50, 50, 70);
  text("01 / 05", width * 0.785, 28);

// ANIMACION DESLIZANTE DE TEXTO 
  fill(255);
  textSize(42);
  text("KARINA", textoX, height/8);

//LINEA BAJO EL NOMBRE
  stroke(255, 120);
  strokeWeight(1);
  line(textoX - 85, height/6, textoX + 85, height/6);
  noStroke();

//ROL
  textSize(24);
  fill(200, 200, 210);
  text("LIDER\n Bailarina Principal\n Centro", textoX + 22, height/3);

//DATOS REALES
  textSize(22);
  fill(100, 100, 128);
  text("Yu Ji-min\n Suwon, Corea del Sur", textoX + 24, height/2 - 10);
  
//INFOR EXTRA
  textSize(20);
  fill(200, 200, 200);
  text("Trainee en SM\n por 4-5 años", textoX + 22, height/2 + 50);
  text("Nacio el 11 de abril\n del 2000", textoX + 22, height/2 + 100);
  text("PRE-debut, proyectaba\n influencia mediática", textoX + 26, height/2 + 150);
    }

//3° PANTALLA

void pWinter () {
//ANIMACIÓN FADE IN EN MITAD IZQ
  tint(255, opacidad);
  image(winter, 0, 0, width * 0.56, height);
  noTint();

// PANEL OSCURO DERECHO
  fill(9, 9, 11, 240);
  rect(width * 0.56, 0, width * 0.44, height);

//LINEA VERTICAL DE SEPARACIÓN IMAGEN|TEXTO
  stroke(255, 100);
  strokeWeight(1);
  line(width * 0.56 + 2, 50, width * 0.56 + 2, height - 50);
  noStroke();

// NUMERO DE LA PÁGINA
  textSize(11);
  fill(50, 50, 70);
  text("02 / 05", width * 0.785, 28);

// ANIMACION DESLIZANTE DE TEXTO 
  fill(255);
  textSize(42);
  text("WINTER", textoX, height/8);

//LINEA BAJO EL NOMBRE
  stroke(255, 120);
  strokeWeight(1);
  line(textoX - 85, height/6, textoX + 85, height/6);
  noStroke();

//ROL
  textSize(24);
  fill(200, 200, 210);
  text("VISUAL\n Vocalista Principal\n Bailarina Principal", textoX + 23, height/3);

//DATOS REALES
  textSize(22);
  fill(100, 100, 128);
  text("Kim Min-jeong\n Busan, Corea del Sur", textoX + 25, height/2 - 10);
  
//INFOR EXTRA
  textSize(20);
  fill(200, 200, 200);
  text("Destaca su\n estabilidad vocal", textoX + 24, height/2 + 50);
  text("Nacio el 1 de enero\n del 2001", textoX + 24, height/2 + 100);
  text("Primera integrante\n revelada oficialmente\n para AESPA", textoX + 26, height/2 + 160);
    }

void pGiselle () {
// ANIMACIÓN FADE IN EN MITAD IZQ
  tint(255, opacidad);
  image(giselle, 0, 0, width * 0.56, height);
  noTint();

// PANEL OSCURO DERECHO
  fill(9, 9, 11, 240);
  rect(width * 0.56, 0, width * 0.44, height);

// LINEA VERTICAL DE SEPARACIÓN IMAGEN|TEXTO
  stroke(255, 100);
  strokeWeight(1);
  line(width * 0.56 + 2, 50, width * 0.56 + 2, height - 50);
  noStroke();

// NUMERO DE LA PÁGINA
  textSize(11);
  fill(50, 50, 70);
  text("03 / 05", width * 0.785, 28);

// ANIMACION DESLIZANTE DE TEXTO 
  fill(255);
  textSize(42);
  text("GISELLE", textoX, height/8);

//LINEA BAJO EL NOMBRE
  stroke(255, 120);
  strokeWeight(1);
  line(textoX - 85, height/6, textoX + 85, height/6);
  noStroke();

//ROL
  textSize(24);
  fill(200, 200, 210);
  text("VOCALISTA\n Rapera Principal", textoX + 23, height/3);

//DATOS REALES
  textSize(22);
  fill(100, 100, 128);
  text("Uchinaga Aeri\n Seúl, Corea del Sur", textoX + 25, height/2 - 10);
  
//INFO EXTRA
  textSize(20);
  fill(200, 200, 200);
  text("Trainee en SM\n por solo 1 año", textoX + 24, height/2 + 50);
  text("Nacio el 30 de octubre\n del 2000", textoX + 24, height/2 + 100);
  text("Representa la faceta\n más internacional y\n fluida del grupo.", textoX + 26, height/2 + 160);
}

void pNingning () {
//ANIMACIÓN FADE IN EN MITAD IZQ
  tint(255, opacidad);
  image(ningning, 0, 0, width * 0.56, height);
  noTint();
  
// PANEL OSCURO DERECHO
  fill(9, 9, 11, 240);
  rect(width * 0.56, 0, width * 0.44, height);

//LINEA VERTICAL DE SEPARACIÓN IMAGEN|TEXTO
  stroke(255, 100);
  strokeWeight(1);
  line(width * 0.56 + 2, 50, width * 0.56 + 2, height - 50);
  noStroke();

// NUMERO DE LA PÁGINA
  textSize(11);
  fill(50, 50, 70);
  text("04 / 05", width * 0.785, 28);

// ANIMACION DESLIZANTE DE TEXTO 
  fill(255);
  textSize(42);
  text("NINGNING", textoX + 20, height/8);

//LINEA BAJO EL NOMBRE
  stroke(255, 120);
  strokeWeight(1);
  line(textoX - 85, height/6, textoX + 85, height/6);
  noStroke();

//ROL
  textSize(24);
  fill(200, 200, 210);
  text("Vocalista Principal", textoX + 23, height/3);

//DATOS REALES
  textSize(22);
  fill(100, 100, 128);
  text("Níng Yìzhuo\n Harbin, China", textoX + 25, height/2 - 10);
  
//INFO EXTRA
  textSize(20);
  fill(200, 200, 200);
  text("La más joven del grupo", textoX + 24, height/2 + 50);
  text("Nacio el 23 de octubre\n del 2002", textoX + 24, height/2 + 100);
  text("Experiencia previa\n en televisión China", textoX + 26, height/2 + 160);
}

void concepto () {
    tint(255, opacidad);
  image(concepto, 0, 0, width, height);
  noTint();

  fill(0, 0, 0, 175);
  rect(0, 0, width, height);

  stroke(255, 55);
  strokeWeight(0.8);
  line(60, height/2 - 95, width - 60, height/2 - 95);
  noStroke();

  fill(255);
  textSize(46);
  text("CONCEPTO KWANGYA", textoX, height/2 - 60);

  textSize(20);
  fill(190, 230, 255);
  text("Dimension virtual sin reglas", textoX, height/2 + 5);

  textSize(20);
  fill(160, 160, 180);
  text("Cada miembro tiene un avatar - por la conexion: SYNK", textoX, height/2 + 38);

  textSize(20);
  fill(180, 80, 100);
  text("BLACK MAMBA - el virus que interrumpe todo", textoX, height/2 + 70);

  textSize(20);
  fill(80);
  text("Debut: Black Mamba  -  17 Nov 2020", textoX, height/2 + 100);
}

//7° PANTALLA
void Final () {
  tint(255, opacidad);
  image(grupo, 0, 0, width, height);
  noTint();

  fill(0, 0, 0, 180);
  rect(0, 0, width, height);

  pushMatrix();
    translate(width/2, 45);
    scale(escala);
    fill(255);
    textSize(100);
    text("AESPA", 0, 0);
  popMatrix();

  textSize(23);
  fill(160, 160, 200);
  text("60+ premios globales  -  Coachella  -  ONU 2022", width/2, 215);

  textSize(22);
  fill(100, 100, 130);
  text("1.6M copias en la 1ra semana (My World)", width/2, 242);

//BOTÓN PARA EMPEZAR
 push(); 
  noFill();
  stroke(255, 180);
  strokeWeight(1); 
  rectMode(CENTER); 
  rect(width/2, 319, 160, 50, 4);
  noStroke();
 pop(); 
 
  fill(255);
  textSize(20);
  text("REINICIAR", width/2, 319);
  }

void mousePressed() {
//PARTE DEL BOTON PARA EMPEZAR 
  if (pantalla == 1) {
    if (mouseX > 240 && mouseX < 400 && mouseY > 298 && mouseY < 346) {
      flash        = 200;
      pantalla     = 2;
      tiempoInicial = millis();
      textoX       = -width;
      destinoX     = width * 0.73;
      opacidad     = 0;
      escala       = 1.45;
      direccionEntrada = -1;
    }
  }

//PARTE DEL BOTON PARA REINICIAR
  if (pantalla == 7) {
    if (mouseX > 220 && mouseX < 420 && mouseY > 295 && mouseY < 343) {
      flash    = 200;
      pantalla = 1;
      textoX   = -width;
      destinoX = width / 2;
      opacidad = 0;
      escala   = 1.45;
      direccionEntrada = -1;
    }
  }
}
