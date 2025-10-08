#include <Arduino.h>
#include <HardwareSerial.h>

#define Interval 1000
#define Btn1 2
#define Btn2 3

int last;

void setup() {
  Serial.begin(9600);
  pinMode(Btn1, INPUT);
  pinMode(Btn2, INPUT);
}

void loop() {
  int test = 30 * (digitalRead(Btn1) - digitalRead(Btn2));
  if (test != last) {
    last = test;
    Serial.println(test);
  }
}
