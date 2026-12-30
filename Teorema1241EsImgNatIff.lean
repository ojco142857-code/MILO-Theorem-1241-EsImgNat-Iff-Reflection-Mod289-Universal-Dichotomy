import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum

namespace CuadradosMagicos3x3.Nivel3.Seccion8_88

/-!
# Teorema #1241 de MILO (`esImgNat_iff`)

Extracto autocontenido de `FORMAL_N3/DicotomiaUniversalMod289_8_88.lean`
(Sección 8.88, líneas 167–183).

Puente exacto de reflexión booleano-proposicional entre el predicado computable `esImgNat u.val`
y la caracterización algebraica `esImagenEncaje u` sobre `ZMod 289` para los 8 residuos imagen
`±{12, 24, 45, 122} (mod 289)` de los puntos de encaje sobre el círculo gaussiano unitario `C₂₈₉`.
-/

abbrev esImagenEncaje (u : ZMod 289) : Prop :=
  u = 12 ∨ u = 277 ∨ u = 24 ∨ u = 265 ∨ u = 45 ∨ u = 244 ∨ u = 122 ∨ u = 167

def esImgNat (x : ℕ) : Bool :=
  x == 12 || x == 277 || x == 24 || x == 265 || x == 45 || x == 244 || x == 122 || x == 167

theorem esImgNat_iff (u : ZMod 289) : esImgNat u.val = true ↔ esImagenEncaje u := by
  have hcast : ∀ n : ℕ, n < 289 → (u.val = n ↔ u = (n : ZMod 289)) := by
    intro n hn
    constructor
    · intro h; rw [← ZMod.natCast_zmod_val u, h]
    · intro h; rw [h, ZMod.val_natCast, Nat.mod_eq_of_lt hn]
  simp only [esImgNat, esImagenEncaje, Bool.or_eq_true, beq_iff_eq]
  rw [hcast 12 (by norm_num), hcast 277 (by norm_num), hcast 24 (by norm_num),
      hcast 265 (by norm_num), hcast 45 (by norm_num), hcast 244 (by norm_num),
      hcast 122 (by norm_num), hcast 167 (by norm_num)]
  simp only [Nat.cast_ofNat, or_assoc]

#print axioms esImgNat_iff

end CuadradosMagicos3x3.Nivel3.Seccion8_88
