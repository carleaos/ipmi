// CARLOS RODRIGUEZ
PImage ref;
void setup (){
  size (800, 400);
  ref = loadImage("referencia.jpeg");
  ref.resize(400, 400);  
  smooth();
   
}  
  void mousePressed(){
    println(mouseX + " - " + mouseY);
  }

void draw (){
  background (83, 140, 162);
  image(ref, 0, 0);
  textSize (30);
  text(mouseX + " - " + mouseY, mouseX, mouseY); 
  
  //FONDO
  noFill();
  stroke(167, 235, 174);
  strokeWeight(6);
  bezier(400, 0, 750, 250, 450, 100, 760, 399);
  
  stroke(220, 188, 77);
  bezier(400, 10, 750, 270, 400, 120, 750, 399);
 
 // 1° HUMANO
  fill(36, 85, 143);
  stroke(36, 85, 143);
  strokeWeight(1.5);
  rect(420, 10, 50, 90); //SOMBRERO BASE
  
  fill(99, 188, 217);
  stroke(99, 188, 217);
  ellipse(455, 23, 20, 20); // CIRCULO EXTERNO -SOMBRA-
  
  fill(221, 220, 214);
  stroke(221, 220, 214);
  ellipse(455, 23, 10, 10); //CIRCULO INTERNO -LUNA-
  
  fill(122, 162, 189);
  stroke(122, 162, 189);
  rect(405, 35, 80, 10); //PRIMER SALIENTE
  
  fill(240, 191, 76);
  stroke(240, 191, 76);
  ellipse(445, 57, 10, 10); //SOL
  
  fill(210, 187, 91);
  stroke(210, 187, 91);
  triangle(440, 52, 445, 45, 450, 52);//PRIMER RAYO
  triangle(452, 52, 460, 55, 452, 62);//SEGUNDO RAYO
  triangle(438, 52, 430, 60, 438, 62);//TERCER RAYO
  triangle(440, 64, 445, 72, 450, 64);//CUARTO RAYO 
  
  fill(122, 162, 189);
  stroke(122, 162, 189);
  rect(405, 70, 80, 10); //SEGUNDO SALIENTE
  rect(405, 90, 80, 10); //TERCER SALIENTE
  
  fill(88, 109, 106);
  stroke(26, 26, 26);
  quad(418, 205, 420, 150, 470, 170, 468, 200);//CUELLO DE CAMISA INTERIOR
  
  fill(234, 230, 219);
  stroke(26, 26, 26);
  rect(423, 142, 30, 60, 12, 8, 0, 0); //CUELLO
  rect(422, 98, 45, 45, 12, 12, 24, 8); //CABEZA
  
  fill(234, 230, 219);
  stroke(176, 175, 169);
  ellipse(450, 112, 12, 12); //OJO
  triangle(465, 104, 480, 125, 465, 130);//NARIZ
  
  fill(230, 207, 127);
  stroke(189, 144, 101);
  ellipse(432, 128, 16, 16); //CACHETE
  
  fill(124, 157, 135);
  stroke(26, 26, 26);
  quad(418, 205, 420, 150, 460, 180, 458, 200);//CUELLO DE CAMISA EXTERIOR
  rect(416, 202, 52, 100, 12, 12, 24, 8);//CAMISA
  
  fill(61, 71, 69);
  stroke(26, 26, 26);
  strokeWeight(1); 
  quad(416, 220, 426, 210, 450, 235, 450, 251);//BRAZO
  rect(450, 235, 50, 15);//ANTEBRAZO
  
  fill(122, 60, 52);
  stroke(128, 86, 79);
  strokeWeight(2);
  rect(443, 302, 20, 98);//SEGUNDA PIERNA
  rect(416, 302, 25, 98);//PRIMERA PIERNA
  
  //SOL
 pushMatrix();
  translate(25,10); 
  fill(233, 186, 116);
  stroke(233, 186, 116);
  ellipse(550, 135, 70, 70); //SOL
  
  fill(225, 202, 100);
  stroke(225, 202, 100);
  strokeWeight(1.5);
  triangle(525, 96, 550, 35, 575, 96);//PRIMER RAYO
  triangle(580, 100, 628, 110, 600, 155);//SEGUNDO RAYO
  triangle(520, 100, 478, 106, 501, 155);//TERCER RAYO 
  triangle(510, 158, 510, 230, 548, 178);//CUARTO RAYO
  triangle(555, 178, 605, 230, 595, 158);//QUINTO RAYO 
 popMatrix();
  
   // 2° HUMANO
   
   //DECORACIÓN
   
   fill(201, 96, 120);
   stroke(183, 64, 91);
   ellipse(758, 72, 10, 10); //PRIMERA BOLA
   ellipse(708, 50, 10, 10); //SEGUNDA BOLA
   
   fill(200, 192, 135);
   stroke(89, 140, 109);
   triangle(740, 10, 755, 60, 760, 5);//PRIMER SOMBRERO
   triangle(665, 110, 700, 60, 680, 110);//SEGUNDO SOMBRERO 
    
  pushMatrix();
   translate(10,2);
   fill(80, 85, 78);
   stroke(26, 26, 26);
   beginShape();
   vertex(715, 160); //1
   vertex(675, 170); //2
   vertex(685, 175); //3
   vertex(685, 185); //4
   vertex(693, 195); //5  CUELLO DE CAMISA
   vertex(715, 225); //6
   vertex(733, 195); //7
   vertex(740, 185); //8
   vertex(740, 175); //9 
   vertex(750, 170); //10
   endShape();
  popMatrix();
  
  fill(209, 182, 112);
  stroke(26, 26, 26); 
  triangle(655, 315 , 724, 209, 790, 315);//VESTIDO
  
  fill(234, 230, 219);
   stroke(26, 26, 26);
   rect(715, 135, 20, 80, 28); //CUELLO
   ellipse(725, 120, 40, 70); //CABEZA
   
   //PELO LADO DERECHO
   
   noFill();
   stroke(155, 185, 139);
   strokeWeight(2);
   bezier(717, 85, 687, 130, 727, 135, 702, 150);
   bezier(716, 85, 686, 130, 726, 135, 701, 150);
   bezier(715, 85, 685, 130, 725, 135, 700, 150);
   bezier(714, 85, 684, 130, 724, 135, 699, 150);
   bezier(713, 85, 683, 130, 723, 135, 698, 150);
   bezier(712, 85, 682, 130, 722, 135, 697, 150);
   bezier(711, 85, 681, 130, 721, 135, 696, 150);
   bezier(710, 85, 680, 130, 720, 135, 695, 150);
   bezier(709, 85, 679, 130, 719, 135, 694, 150);
   bezier(708, 85, 678, 130, 718, 135, 693, 150);
   bezier(707, 85, 677, 130, 717, 135, 692, 150);
   bezier(706, 85, 676, 130, 716, 135, 691, 150);
   bezier(705, 85, 675, 130, 715, 135, 690, 150);
   
   //PELO LADO IZQUIERDO
   noFill(); 
   strokeWeight(2);
   bezier(730, 85, 755, 130, 731, 135, 765, 150);
   bezier(731, 85, 756, 130, 732, 135, 766, 150);
   bezier(732, 85, 757, 130, 733, 135, 767, 150);
   bezier(733, 85, 758, 130, 734, 135, 768, 150);
   bezier(734, 85, 759, 130, 735, 135, 769, 150);
   bezier(735, 85, 760, 130, 736, 135, 770, 150);
   bezier(736, 85, 751, 130, 737, 135, 771, 150);
   bezier(737, 85, 752, 130, 738, 135, 772, 150);
   bezier(738, 85, 753, 130, 739, 135, 773, 150);
   bezier(739, 85, 754, 130, 740, 135, 774, 150);
   bezier(740, 85, 755, 130, 741, 135, 775, 150);
   
   //FLEQUILLO
   bezier(717, 85, 706, 90, 712, 95, 727, 105);
   bezier(718, 85, 707, 90, 713, 95, 728, 105);
   bezier(719, 85, 709, 90, 714, 95, 729, 105);
   bezier(720, 85, 710, 90, 715, 95, 730, 105);
   
   bezier(726, 85, 726, 85, 729, 90, 725, 100);
   bezier(727, 85, 727, 85, 730, 90, 726, 100);
   bezier(728, 85, 728, 85, 731, 90, 727, 100);
   bezier(730, 85, 730, 85, 732, 90, 728, 100);
   
   fill(26, 26, 26);
   stroke(26, 26, 26);
   strokeWeight(1.5);
   rect(708, 108, 15, 3); //PRIMERA CEJA
   rect(728, 108, 15, 3); //SEGUNDA CEJA
   
   fill(234, 230, 219);
   rect(723, 115, 4, 18); //NARIZ
   
   ellipse(715, 120, 12, 12); //PRIMER CONTORNO DE OJO
   ellipse(735, 120, 12, 12); //SEGUNDO CONTORNO DE OJO
   
   fill(69, 103, 82);
   ellipse(715, 120, 6, 6); //PRIMER IRIS
   ellipse(735, 120, 6, 6); //SEGUNDO IRIS
   
   fill(129, 94, 90);
   stroke(26, 26, 26);
   ellipse(716, 136, 10, 10); //PRIMERA MEJILLA
   ellipse(734, 136, 10, 10); //SEGUNDA MEJILLA
   
   fill(105, 62, 61);
   ellipse(725, 148, 12, 6);//BOCA
   
   fill(209, 182, 112);
   stroke(26, 26, 26); 
   quad(703, 200, 718, 220, 638, 245, 636, 235);//BRAZO IZQUIERDO
   quad(745, 197, 775, 255, 755, 255, 733, 217);//BRAZO DERECHO
   quad(775, 255, 715, 300, 705, 290, 755, 255);//ANTEBRAZO DERECHO
   
   fill(234, 230, 219);
   quad(715, 300, 716, 305, 705, 305, 705, 290);//MANO DERECHA
   
   fill(223, 219, 206);
   stroke(26, 26, 26); 
   quad(700, 314, 680, 400, 668, 400, 680, 314); //PIERNA IZQUIERDA
   quad(755, 314, 765, 340, 745, 340, 735, 314); //PIERNA DERECHA
   quad(765, 340, 740, 400, 725, 400, 745, 340); //PANTORRILLA DERECHA
   
 
   //DETALLES DE LA 1° MEDIA 
   fill(135, 88, 80);
   rect(680, 320, 16, 6);
   rect(678, 335, 16, 6);
   rect(675, 350, 16, 6);
   rect(672, 370, 14, 6);
   
   //DETALLES DE LA 2° MEDIA
   rect(739, 318, 16, 6);
   rect(744, 330, 17, 6);
   rect(740, 350, 18, 6);
   rect(735, 370, 17, 6);
   
  text(mouseX + " - " + mouseY, mouseX, mouseY); 
}
