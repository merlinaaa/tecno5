
PImage fondo;

// ====================================
// VARIABLES GENERALES
// ====================================

String modo = "AUTO";
boolean bombaEncendida = false;

// Estado inicial de los depósitos
float alturaCisterna = -20;
float alturaTanque = -10;

// Velocidades de movimiento
float velocidadLlenado = 0.35;
float velocidadCisterna = 0.006;

// Animación de la bomba
float anguloBomba = 0;

// Coordenadas de la cruz giratoria
// AJUSTAR según la posición del círculo en tu imagen
int bombaX = 307;
int bombaY = 415;

// Estado de conexión (simulado por ahora)
boolean conexionActiva = true;


// ====================================
// BOTONES
// ====================================

int botonActivo = 2; // AUTO seleccionado al iniciar

int[] botonX = {123, 215, 360};
int botonY = 500;
int botonAncho = 80;
int botonAlto = 45;

color[] coloresHover = {
  color(110, 179, 96),  // ON
  color(179, 96, 96),   // OFF
  color(96, 164, 179)  // AUTO
};

color colorSeleccionado = color(83, 194, 60);

String[] nombresBotones = {"ON", "OFF", "AUTO"};


// ====================================
// SETUP
// ====================================

void setup() {
  size(600, 600);

  fondo = loadImage("imagenfondo.png");
}


// ====================================
// DRAW PRINCIPAL
// ====================================

void draw() {

  background(255);

  // 1. Luces detrás de la imagen
  dibujarLuces();
  // 2. Dibujar niveles de agua
  dibujarAgua();
  // 3. Imagen de fondo
  image(fondo, -1, -1, 601, 601);

  // 4. Actualizar lógica de funcionamiento
  actualizarSistema();



  // 5. Dibujar bomba
  dibujarBomba();

  // 6. Dibujar botones
  dibujarBotones();

  // 7. Aviso de desconexión
  dibujarConexion();
}


// ====================================
// LÓGICA DEL SISTEMA
// ====================================

void actualizarSistema() {

  // Lectura de sensores simulados
  boolean NBC = alturaCisterna <= -17;
  boolean NBT = alturaTanque <= -17;
  boolean NAT = alturaTanque <= -136;


  // -------------------------------
  // MODOS DE FUNCIONAMIENTO
  // -------------------------------

  if (modo.equals("ON")) {

    bombaEncendida = true;

  }

  else if (modo.equals("OFF")) {

    bombaEncendida = false;

  }

  else if (modo.equals("AUTO")) {

    // Si la cisterna no tiene agua
    if (!NBC) {
      bombaEncendida = false;
    }

    // Si el tanque llegó al nivel superior
    else if (NAT) {
      bombaEncendida = false;
    }

    // Si el tanque está por debajo de NBT
    else if (!NBT) {
      bombaEncendida = true;
    }

    // Entre NBT y NAT conserva su estado anterior
  }


  // -------------------------------
  // MOVIMIENTO DEL AGUA
  // -------------------------------

  if (bombaEncendida) {

    // El tanque se llena
    alturaTanque -= velocidadLlenado;

    // La cisterna pierde agua
    alturaCisterna += velocidadCisterna;

  }


  // Límites de los depósitos
  alturaTanque = constrain(alturaTanque, -136, 0);
  alturaCisterna = constrain(alturaCisterna, -20, 0);

}


// ====================================
// LUCES DE LOS SENSORES
// ====================================

void dibujarLuces() {

  // NBC - Nivel bajo de cisterna
  if (alturaCisterna <= -17) {
    fill(0, 255, 0);  // Verde: detecta agua
  } else {
    fill(255, 0, 0);  // Rojo: no detecta agua
  }

  noStroke();
  circle(40, 425, 40);


  // NAT - Nivel alto del tanque
  if (alturaTanque <= -136) {
    fill(0, 255, 0);
  } else {
    fill(255, 0, 0);
  }

  circle(560, 140, 40);


  // NBT - Nivel bajo del tanque
  if (alturaTanque <= -17) {
    fill(0, 255, 0);
  } else {
    fill(255, 0, 0);
  }

  circle(560, 257, 40);

}


// ====================================
// DIBUJAR AGUA
// ====================================

void dibujarAgua() {

  noStroke();
  fill(50, 50, 255);

  // Agua de la cisterna
  rect(67, 444, 160, alturaCisterna);

  // Agua del tanque
  rect(375, 279, 160, alturaTanque);

}


// ====================================
// ANIMACIÓN DE LA BOMBA
// ====================================

void dibujarBomba() {

  if (bombaEncendida) {

    // Aumentar el ángulo de rotación
    anguloBomba += 0.08;

    pushMatrix();

    translate(bombaX, bombaY);
    rotate(anguloBomba);

    stroke(0);
    strokeWeight(4);
    strokeCap(ROUND);

    // Cruz giratoria
    line(-13, 0, 13, 0);
    line(0, -13, 0, 13);

    popMatrix();

  }

}


// ====================================
// BOTONES
// ====================================

void dibujarBotones() {

  noStroke();
  textAlign(CENTER, CENTER);
  textSize(18);

  for (int i = 0; i < 3; i++) {

    boolean mouseEncima =
      mouseX >= botonX[i] &&
      mouseX <= botonX[i] + botonAncho &&
      mouseY >= botonY &&
      mouseY <= botonY + botonAlto;


    // Color de los botones
    if (botonActivo == i) {

      fill(colorSeleccionado);

    }

    else if (mouseEncima) {

      fill(coloresHover[i]);

    }

    else {

      fill(125);

    }


    rect(botonX[i], botonY, botonAncho, botonAlto);

    fill(0);

    text(nombresBotones[i],
      botonX[i] + botonAncho / 2,
      botonY + botonAlto / 2);

  }

}


// ====================================
// DETECTAR CLICS
// ====================================

void mousePressed() {

  for (int i = 0; i < 3; i++) {

    if (mouseX >= botonX[i] &&
        mouseX <= botonX[i] + botonAncho &&
        mouseY >= botonY &&
        mouseY <= botonY + botonAlto) {

      botonActivo = i;

      if (i == 0) {
        modo = "ON";
      }

      else if (i == 1) {
        modo = "OFF";
      }

      else if (i == 2) {
        modo = "AUTO";
      }

    }

  }

}


// ====================================
// AVISO DE CONEXIÓN
// ====================================

void dibujarConexion() {

  if (!conexionActiva) {

    fill(0, 0, 0, 190);
    noStroke();
    rect(60, 230, 480, 100);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(19);

    text("Se perdió la conexión con el controlador",
      300, 280);

  }

}


// ====================================
// PRUEBA VISUAL DE CONEXIÓN
// ====================================

// D = simular desconexión
// C = simular reconexión

void keyPressed() {

  if (key == 'd' || key == 'D') {
    conexionActiva = false;
  }

  if (key == 'c' || key == 'C') {
    conexionActiva = true;
  }

}
