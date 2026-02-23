# ALU32SOLO — Examen Parcial (Grupo de 2)

Implementación jerárquica de una ALU de 32 bits en estilo Nand2Tetris, con entradas `X`, `Y`, `Z` y funciones especiales requeridas para equipo de 2 personas:

- `X + Y + Z`
- `Z - X + Y`

## 1) Arquitectura (jerárquica, no monolítica)

La solución se construye por capas:

1. **Compuertas/arimética base (1 bit)**
	- `HalfAdder.hdl`
	- `FullAdder.hdl`

2. **Bloques intermedios (16 bits y 32 bits)**
	- `Add16Cin.hdl` (suma 16 bits con carry in/out)
	- `Add32Cin.hdl` (encadena dos `Add16Cin`)
	- `Add32.hdl`
	- `Sub32.hdl` (resta por complemento a 2)
	- `And32.hdl`, `Or32.hdl`, `Xor32.hdl`, `Not32.hdl`, `Mux32.hdl`

3. **Top level de ALU**
	- `ALU32.hdl`
	- Ejecuta operaciones en paralelo y selecciona por red de multiplexores.
	- Calcula flags `zr` (resultado cero) y `ng` (bit de signo).

## 2) Interfaz del chip principal

```hdl
CHIP ALU32 {
	IN X[32], Y[32], Z[32], op[4];
	OUT out[32], zr, ng;
}
```

> Nota: en esta versión se usan `op[2..0]`; `op[3]` queda reservado.

## 3) Tabla de control (Unidad de Control)

| op[2..0] | Operación | Expresión |
|---|---|---|
| `000` | AND | `X AND Y` |
| `001` | OR | `X OR Y` |
| `010` | XOR | `X XOR Y` |
| `011` | SUMA | `X + Y` |
| `100` | RESTA | `X - Y` |
| `101` | ESPECIAL 1 | `X + Y + Z` |
| `110` | ESPECIAL 2 | `Z - X + Y` |
| `111` | AUXILIAR | `Y - X` |

Flags:

- `zr = 1` si `out == 0`
- `ng = out[31]` (MSB en complemento a 2)

## 4) Archivos de prueba

- `ALU32.tst`
- `ALU32.cmp`

En el Hardware Simulator:

1. Cargar `ALU32_G2.tst`
2. Ejecutar `Run`
3. Verificar que compare contra `ALU32_G2.cmp` sin errores

## 5) Recomendación para video (máx. 8 min)

Guion sugerido:

1. **Arquitectura** (diagrama por etapas: preprocesamiento, procesamiento, muxing, flags)
2. **Tabla de control** (explicar cada `op`)
3. **Demostración** de `ALU32_G2.tst` pasando
4. **Funciones especiales** (`X+Y+Z` y `Z-X+Y`) con un ejemplo numérico

## 6) Lista de entregables

- HDL completos: todos los `.hdl` de este repositorio
- Video de sustentación (YouTube oculto o Drive)
- Diagrama de arquitectura: `ALU32_G2_Arquitectura.drawio` (corresponde a ALU32)