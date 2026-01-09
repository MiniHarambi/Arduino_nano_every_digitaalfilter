# Arduino_nano_every_digitaalfilter

# FIR-filtri kasutusjuhend

## Eeldused
- Arduino Nano Every
- USB-kaabel
- Arduino IDE
- MATLAB
- FIR-projekti kaust (Arduino ja MATLABi failidega)

## Kasutusjuhend

### 1. Arduino ühendamine ja koodi avamine
Ühenda Arduino arvutiga USB-kaabli abil.  
Ava FIR-projekti kaustas olev alamkaust **FIR_filter**, kus asub samanimeline Arduino kood.

Kui oled varem sama Arduino Nano Every seadet selle arvutiga kasutanud, liigu otse sammu 3 juurde.

### 2. Arduino Nano Every esmakordne seadistamine
Kui kasutad Arduino Nano Every seadet esmakordselt:
- Ava Arduino IDE
- Vali **Tools → Board → Boards Manager**
- Otsi ja paigalda **Arduino megaAVR Boards**
- Vali **Tools → Board → Arduino Nano Every**
- Vali **Tools → Register Emulation** ning määra see vastavalt kasutatavale mikrokontrolleri protsessorile

### 3. Arduino koodi käivitamine ja andmete salvestamine
Lae Arduino kood seadmesse ja käivita see.  
Ava Serial Monitor ning kopeeri seal kuvatav tekst projekti kaustas olevasse faili **data.txt**.

### 4. MATLABi koodi käivitamine
Ava FIR-projekti kaustas olev MATLABi skript **FIR_filter.m** ja käivita programm.

Programmi tulemusena kuvatakse kolm joonist:
- Figure 1 – signaali amplituudi võrdlus puhta ADM-i, MATLABi filtri ja Arduino filtri vahel
- Figure 2 – MATLABi ja Arduino filtri väljundite erinevus
- Figure 3 – filtri sageduskarakteristik
