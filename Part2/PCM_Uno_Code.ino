const uint8_t K = 15;   // change to 0, 8, 9, 15
void setup(){
  for(int p=6;p<=10;p++) pinMode(p, OUTPUT);
  digitalWrite(10, HIGH);                    // half-LSB
  for(int i=0;i<4;i++) digitalWrite(6+i, (K>>i)&1);
}
void loop(){}