# Teorema #1241 de MILO — Reflexión booleano-proposicional sobre las ocho imágenes de encaje en Z/289Z

**Autor / Author:** Guillermo Antonio Rojas Avilés (MILO, Honda, Tolima, Colombia — https://cuadradosmagicos3x3.com/)  
**Identificador formal / Formal identifier:** `CuadradosMagicos3x3.Nivel3.Seccion8_88.esImgNat_iff`  
**Fuente en MILO / MILO source:** `FORMAL_N3/DicotomiaUniversalMod289_8_88.lean` (Sección 8.88, L167–L183)  
**Verificación formal / Formal verification:** Lean 4.36.0 + Mathlib (`0 sorry`, `0 sorryAx`, sin `native_decide`, únicamente axiomas estándar) + Python/SymPy exacto.

---

## Resumen en Español

En el problema del cuadrado mágico $3\times 3$ de nueve cuadrados perfectos estrictamente positivos ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, distintos y primitivos, con las ocho sumas mágicas iguales), los niveles $N_1$ ($\omega(E) = 1$) y $N_2$ ($\omega(E) = 2$) están cerrados en MILO. En el nivel $N_3$ ($\omega(E) = 3$, sector $c = 2$, Sección 8.88), el Teorema de Dicotomía Universal módulo $289$ proyecta los ocho puntos de encaje $H = \{(\pm 6, \pm 106), (\pm 106, \pm 6)\}$ del círculo gaussiano unitario $C_{289}$ mediante $\Phi(x, y) = x + 38 y$ ($38^2 \equiv -1 \pmod{289}$) sobre el conjunto $\Phi(H) = \pm\{12, 24, 45, 122\} \pmod{289}$.

### Enunciado del Teorema #1241

Para todo $u \in \mathrm{ZMod}\,289$:
$$\mathrm{esImgNat}(u.\mathrm{val}) = \mathrm{true} \;\Longleftrightarrow\; \mathrm{esImagenEncaje}(u),$$
enlazando de forma exacta el predicado booleano computable en $\mathbb{N}$ con la pertenencia proposicional a $\{12, 277, 24, 265, 45, 244, 122, 167\}$ en $\mathrm{ZMod}\,289$.

### Cuatro motores estructurales certificados

1. **Motor 1 (`motor1_imagen_ocho_puntos_encaje_phi_1241`):** certifica $38^2 = -1$, $6^2 + 106^2 = 1$ en $\mathrm{ZMod}\,289$ y la biyección exacta de $\Phi$ entre $H$ y $\Phi(H)$ (`[propext, Quot.sound]`).
2. **Motor 2 (`motor2_simetrias_signo_e_inverso_1241`):** demuestra la invarianza de `esImagenEncaje` bajo $u \mapsto -u$ y los cuatro pares de inversos multiplicativos exactos $12 \cdot 265 = 24 \cdot 277 = 45 \cdot 167 = 122 \cdot 244 = 1 \pmod{289}$.
3. **Motor 3 (`motor3_orden_272_y_logs_base_3_1241`):** certifica que los ocho elementos de $\Phi(H)$ tienen orden multiplicativo exacto $272$ ($u^{136} = -1$, $u^{16} \neq 1$, $u^{272} = 1$) y que $3^{27} = 24$, $3^{41} = 167$, $3^{95} = 244$, $3^{109} = 12 \pmod{289}$.
4. **Motor 4 (`motor4_forma_negativa_y_necesidad_reduccion_mod289_1241`):** prueba la contrapositiva $\mathrm{esImgNat}(u.\mathrm{val}) = \mathrm{false} \iff \neg\,\mathrm{esImagenEncaje}(u)$, los testigos de exclusión $u = 1, 38$ y el contraejemplo $n = 301 = 289 + 12$ probando la necesidad estricta de la reducción canónica $u.\mathrm{val} < 289$.

### Delimitación honesta del alcance

El Teorema #1241 y sus motores certifican la reflexión booleano-proposicional, la biyección de $\Phi$ sobre $H$ y el orden exacto $272$ en $(\mathbb{Z}/289\mathbb{Z})^\times$, piezas estructurales del cierre universal de la Sección 8.88. No cierran por sí solos las $4/136$ clases supervivientes de primos de escape genéricos, ni el cierre global de $N_3$, ni el problema general $9/9$ con $\omega(E) \ge 4$.

---

## English Summary

In the strictly positive $3\times 3$ magic square of squares problem ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, nine distinct primitive squares with all eight magic sums equal), levels $N_1$ ($\omega(E) = 1$) and $N_2$ ($\omega(E) = 2$) are closed in MILO. At level $N_3$ ($\omega(E) = 3$, sector $c = 2$, Section 8.88), **Theorem #1241** (`esImgNat_iff`) proves the exact Boolean-to-propositional reflection $\mathrm{esImgNat}(u.\mathrm{val}) = \mathrm{true} \iff \mathrm{esImagenEncaje}(u)$ for all $u \in \mathrm{ZMod}\,289$, bridging fast natural-number evaluation with membership in the 8 matching-point images $\Phi(H) = \pm\{12, 24, 45, 122\} \pmod{289}$ under $\Phi(x, y) = x + 38 y$.

The verified package includes four formally certified engines in Lean 4.36.0 + Mathlib: the bijection $\Phi : H \to \Phi(H)$; exact closure under negation and multiplicative inversion; exact multiplicative order $272$ with base-$3$ discrete logarithms $\{27, 41, 95, 109\}$; and the negative reflection together with the integer witness $n = 301 = 289 + 12$ showing the strict necessity of canonical reduction $u.\mathrm{val} < 289$.

---

## Contenido del paquete (12 archivos canónicos)

| Archivo | Descripción |
|---|---|
| `Articulo_Cientifico_Teorema_1241.pdf` / `.tex` | Artículo científico autocontenido (A4, márgenes 2.5 cm, `ALL_OK=True`). |
| `Demostracion_Completa_Teorema_1241.pdf` / `.tex` | Demostración completa paso a paso (A4, márgenes 2.5 cm, `ALL_OK=True`). |
| `Teorema1241EsImgNatIff.lean` | Extracto puro del Teorema #1241 (`0 sorry`, axiomas estándar). |
| `Teorema1241EsImgNatIffVerificado.lean` | Módulo Lake con los 4 motores estructurales y Teorema Maestro. |
| `VERIFICACION_FINAL_LEAN.txt` | Resumen de certificación formal Lean 4 + Python/SymPy + MiKTeX. |
| `verificacion_lean_registro.txt` | Registro íntegro de compilación serial en Lean 4.36.0. |
| `lakefile.lean`, `lake-manifest.json`, `lean-toolchain` | Configuración reproducible de Lake para Lean 4.36.0 + Mathlib. |
| `README.md` | Documentación científica bilingüe (Español / English). |
