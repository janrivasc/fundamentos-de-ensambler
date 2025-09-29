# fundamentos-de-ensambler
Fundamentos de ensambler

## Programa: mayor_tres.asm

Este programa en ensamblador x86_64 para Linux (NASM) determina cuál es el mayor de tres números dados. Los números están definidos como constantes en la sección `.data`.

### Descripción
- Compara tres números (`num1`, `num2`, `num3`) y muestra por pantalla cuál es el mayor.
- El resultado se imprime como carácter ASCII en la consola.

### Compilación y ejecución

1. Compilar el programa con NASM y enlazar con ld:
   ```bash
   nasm -f elf64 mayor_tres.asm -o mayor_tres.o
   ld mayor_tres.o -o mayor_tres
   ```
2. Ejecutar:
   ```bash
   ./mayor_tres
   ```

### Salida esperada
```
El mayor es: 25
```
