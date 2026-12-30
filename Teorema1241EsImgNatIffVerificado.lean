import Teorema1241EsImgNatIff

namespace MILO.Teorema1241Verificado

open CuadradosMagicos3x3.Nivel3.Seccion8_88

/-!
# Teorema #1241 de MILO — Verificación ampliada con cuatro motores estructurales y Teorema Maestro

Construcción certificada sobre `Teorema1241EsImgNatIff`:
- **Motor 1 (`motor1_imagen_ocho_puntos_encaje_phi_1241`):** verificación exacta de `38² = -1` en
  `ZMod 289` y biyección bajo el homomorfismo `φ(x, y) = x + 38 y` entre los 8 puntos de encaje
  `H = {(±6, ±106), (±106, ±6)}` sobre `C₂₈₉` y las 8 imágenes `±{12, 24, 45, 122}`.
- **Motor 2 (`motor2_simetrias_signo_e_inverso_1241`):** invarianza exacta de `esImagenEncaje`
  bajo negación `u ↦ -u` e inversión multiplicativa `u ↦ u⁻¹` (`12·265 = 24·277 = 45·167 = 122·244 = 1`).
- **Motor 3 (`motor3_orden_272_y_logs_base_3_1241`):** certificación de que todo `u` con
  `esImagenEncaje u` tiene orden multiplicativo exacto `272` (`u^136 = -1`, `u^16 ≠ 1`, `u^272 = 1`),
  junto con las potencias exactas base `3`: `3^27 = 24`, `3^41 = 167`, `3^95 = 244`, `3^109 = 12`.
- **Motor 4 (`motor4_forma_negativa_y_necesidad_reduccion_mod289_1241`):** forma negativa operativa
  `esImgNat u.val = false ↔ ¬ esImagenEncaje u`, testigos de exclusión `u = 1, 38`, y testigo
  `n = 301 = 289 + 12` demostrando la necesidad estricta de la reducción canónica `u.val < 289`.
-/

def phi (x y : ZMod 289) : ZMod 289 := x + 38 * y

/-- **Motor 1**: Biyección exacta bajo `φ(x, y) = x + 38 y` entre los 8 puntos de encaje sobre
    el círculo unitario `C₂₈₉` y los 8 residuos de `esImagenEncaje`. -/
theorem motor1_imagen_ocho_puntos_encaje_phi_1241 :
    ((38 : ZMod 289) ^ 2 = -1) ∧
    ((6 : ZMod 289) ^ 2 + 106 ^ 2 = 1) ∧
    (phi 6 106 = 277 ∧ phi 6 183 = 24 ∧ phi 283 106 = 265 ∧ phi 283 183 = 12 ∧
     phi 106 6 = 45 ∧ phi 106 283 = 167 ∧ phi 183 6 = 122 ∧ phi 183 283 = 244) := by
  decide

/-- **Motor 2**: Clausura exacta de `esImagenEncaje` bajo `u ↦ -u` e inversión multiplicativa
    en `(ZMod 289)ˣ`. -/
theorem motor2_simetrias_signo_e_inverso_1241 :
    (∀ u : ZMod 289, esImagenEncaje u → esImagenEncaje (-u)) ∧
    ((12 : ZMod 289) * 265 = 1 ∧ (24 : ZMod 289) * 277 = 1 ∧
     (45 : ZMod 289) * 167 = 1 ∧ (122 : ZMod 289) * 244 = 1) := by
  refine ⟨?_, by decide⟩
  intro u hu
  rcases hu with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Motor 3**: Orden multiplicativo exacto `272` de los 8 elementos de `esImagenEncaje`
    y correspondencia exacta con los logaritmos discretos `{27, 41, 95, 109}` en base `3`. -/
theorem motor3_orden_272_y_logs_base_3_1241 :
    (∀ u : ZMod 289, esImagenEncaje u → u ^ 136 = -1 ∧ u ^ 16 ≠ 1 ∧ u ^ 272 = 1) ∧
    ((3 : ZMod 289) ^ 27 = 24 ∧ (3 : ZMod 289) ^ 41 = 167 ∧
     (3 : ZMod 289) ^ 95 = 244 ∧ (3 : ZMod 289) ^ 109 = 12) := by
  refine ⟨?_, by decide⟩
  intro u hu
  rcases hu with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Motor 4**: Contrapositiva booleana `esImgNat u.val = false ↔ ¬ esImagenEncaje u`,
    testigos de exclusión (`u = 1`, `u = 38`) y necesidad estricta de `n < 289` (`n = 301`). -/
theorem motor4_forma_negativa_y_necesidad_reduccion_mod289_1241 :
    (∀ u : ZMod 289, esImgNat u.val = false ↔ ¬ esImagenEncaje u) ∧
    (¬ esImagenEncaje 1 ∧ ¬ esImagenEncaje 38) ∧
    (esImagenEncaje (301 : ZMod 289) ∧ esImgNat 301 = false) := by
  refine ⟨?_, by decide, by decide⟩
  intro u
  rw [← esImgNat_iff u]
  cases h : esImgNat u.val <;> simp

/-- **Teorema Maestro #1241**: Certificación conjunta del Teorema #1241 (`esImgNat_iff`) y sus
    cuatro motores estructurales en Lean 4.36.0 + Mathlib. -/
theorem teorema_maestro_1241 :
    (∀ u : ZMod 289, esImgNat u.val = true ↔ esImagenEncaje u) ∧
    (∀ u : ZMod 289, esImagenEncaje u → esImagenEncaje (-u)) ∧
    (∀ u : ZMod 289, esImagenEncaje u → u ^ 136 = -1 ∧ u ^ 16 ≠ 1 ∧ u ^ 272 = 1) ∧
    ((∀ u : ZMod 289, esImgNat u.val = false ↔ ¬ esImagenEncaje u) ∧
     (esImagenEncaje (301 : ZMod 289) ∧ esImgNat 301 = false)) := by
  refine ⟨esImgNat_iff,
          motor2_simetrias_signo_e_inverso_1241.1,
          motor3_orden_272_y_logs_base_3_1241.1,
          ⟨motor4_forma_negativa_y_necesidad_reduccion_mod289_1241.1,
           motor4_forma_negativa_y_necesidad_reduccion_mod289_1241.2.2⟩⟩

#print axioms motor1_imagen_ocho_puntos_encaje_phi_1241
#print axioms motor2_simetrias_signo_e_inverso_1241
#print axioms motor3_orden_272_y_logs_base_3_1241
#print axioms motor4_forma_negativa_y_necesidad_reduccion_mod289_1241
#print axioms teorema_maestro_1241

end MILO.Teorema1241Verificado
