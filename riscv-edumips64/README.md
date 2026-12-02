# EduMIPS64 con RISC-V (RV64IM)

Estensione di [EduMIPS64](https://github.com/EduMIPS64/edumips64) v1.4.0 che aggiunge l'architettura RISC-V a 64 bit
con l'estensione M (65 istruzioni, 7 pseudo-istruzioni e `halt`), eseguita sulla stessa pipeline a cinque stadi.
Sviluppata per una tesi triennale in Ingegneria Elettronica (Università di Catania) sul confronto tra MIPS64 e RISC-V.

EduMIPS64 è distribuito con licenza GNU GPL v2; le modifiche qui contenute seguono la stessa licenza.

## Contenuto

| Cartella | Cosa contiene |
|---|---|
| `patches/riscv_cumulativa.patch` | Core, parser, shell a riga di comando e test (si applica a EduMIPS64 v1.4.0) |
| `patches/riscv_web.patch` | Interfaccia web: selettore dell'ISA, esempio RISC-V (si applica dopo il primo) |
| `scripts/verifica_locale.sh` | Test Java e prova da shell su MIPS64 e RISC-V |
| `scripts/verifica_web_riscv.sh` | Build web e test Playwright del selettore |
| `programmi/` | Programmi di prova (`p7_*.s` confronto MIPS/RISC-V, `web_riscv.s` esempio web, `hello.s` esempio di `ecall` 5) |
| `verifica/` | Confronto delle codifiche con l'assemblatore LLVM 18 (`llvm-mc`): 68 righe, tutte coincidenti |

## Requisiti

Git, JDK 17, Node.js 20 o più recente con npm, connessione a Internet (Gradle e npm scaricano le dipendenze).
Python 3.12 serve solo per la documentazione, che qui non si costruisce.

## Come ricostruire e provare

```
git clone https://github.com/EduMIPS64/edumips64.git
cd edumips64
git checkout v1.4.0
git apply /percorso/patches/riscv_cumulativa.patch
git apply /percorso/patches/riscv_web.patch

./gradlew test                      # test originali e nuovi
./gradlew war assembleWebApp        # parte Java/GWT dell'interfaccia web
npm ci
npm run build                       # parte React
cd out/web
python3 -m http.server 8080         # poi apri http://localhost:8080
```

Non aprire `index.html` con doppio clic: il browser blocca i worker dei file locali, serve il piccolo server.
Su Windows usa `gradlew.bat` al posto di `./gradlew`. In alternativa `scripts/verifica_web_riscv.sh <patch1> <patch2>` esegue i passaggi in automatico.

## Uso

**Interfaccia web.** In *General Settings* scegli *Instruction set* → *RISC-V*. L'editor passa a un esempio RISC-V
(ciclo da 1000 iterazioni che stampa `somma: 2000`); poi *Load* e *Run All*.

**Shell** (jar costruito con `./gradlew noHelpJar`):

```
java -jar out/edumips64-*-nohelp.jar --headless --isa riscv64
load programmi/p7_riscv.s
run
show registers
```

Nella shell il comando `isa` mostra l'ISA attiva e `isa riscv64` / `isa mips64` la cambia.

**Interfaccia grafica (Swing).** Non ha un selettore: legge la chiave `isa` dalle preferenze di Java
(nodo `edumips64.config`, valori `mips64` o `riscv64`) all'avvio.

## Limiti noti

- Un'etichetta non è ammessa come immediato di `addi` o `li`: gli indirizzi si scrivono come numeri.
- Non realizzati: registri di controllo (CSR), `fence.i`, estensioni A, F, D, C, V.
- `fence` non ha effetto (un solo processore).
- Per `li` l'espansione può differire da LLVM (`addiw` per le costanti da 0x7FFFF800 a 0x7FFFFFFF): i valori sono corretti.
- La documentazione HTML integrata (pulsante Help) non è inclusa nella build web descritta qui.
