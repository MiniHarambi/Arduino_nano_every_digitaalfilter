const int analogPin = A0;
const int numSamples = 500;
const int coefCount = 20;

int adcValues[numSamples];
unsigned long sampleTimes[numSamples];
int history[coefCount];
int filtered[numSamples];

int coef[coefCount] = {
    -15,
   -29,
    -8,
    30,
    36,
   -28,
   -83,
   -13,
   199,
   393,
   393,
   199,
   -13,
   -83,
   -28,
    36,
    30,
    -8,
   -29,
   -15
};

void setup() {
  Serial.begin(115200);

  for (int i = 0; i < coefCount; i++) {
      history[i] = 0;
  }
}

void loop() {

  unsigned long startMicros;

  for (int i = 0; i < numSamples; i++) {

    startMicros = micros();

    int sample = analogRead(analogPin);
    
    adcValues[i] = sample;    // Raw sample
    filtered[i] = firFilter(sample);
    sampleTimes[i] = micros();                 // Timestamp

    // Wait fixed sampling period (~256 us)
    while (micros() - startMicros < 256) { }
  }

  // Väljastame kõik proovid
  for (int i = 0; i < numSamples; i++) {
    Serial.print(i);
    Serial.print("\t");
    Serial.print(adcValues[i]);
    Serial.print("\t");
    Serial.print(filtered[i]);
    Serial.print("\t");
    Serial.println(sampleTimes[i]);
  }
  
  while (1); // Stop
}


int firFilter(int newSample) {
    // Shift history buffer
    for (int i = coefCount - 1; i > 0; i--) {
        history[i] = history[i - 1];
    }

    history[0] = newSample;

    long acc = 0;

    for (int k = 0; k < coefCount; k++) {
        acc += (long)coef[k] * history[k];
    }

    // Q10 skaleerimine
    acc >>= 10;

    return (int)acc;
}
