import Estudio_v34.Poder

-- Estudio v0.38 · Daño material, daño moral, precio de mercado y muerte irreparable.
-- Pone a prueba la propuesta de medir todo daño por su coste de reparación a precio de mercado,
-- añadiendo el coste de reparación del daño moral y un coste tendiente a infinito para la muerte.
-- Muestra qué objetividad aporta, por qué omitir el daño moral o exigir sólo dinero falla, dónde
-- el precio de mercado choca con N2, y cómo se concilia la muerte irreparable con «deber implica
-- poder» (v0.34).

namespace Estudio38

/-- Daño descompuesto en tres dimensiones: coste material de reposición en mercado, daño moral
(sufrimiento, humillación, pérdida de confianza) e irreparabilidad (como la muerte). -/
structure Dano where
  material : Nat
  moral : Nat
  irreparable : Bool

/-- Medida puramente material (precio de mercado de bienes sustituibles). -/
def soloMaterial (d : Dano) : Nat := d.material

/-- Medida ampliada que suma daño material y daño moral en bienes reparables. -/
def materialYMoral (d : Dano) : Nat := d.material + d.moral

/-- Intento de reparación de un daño moral: pago económico `pago` y reconocimiento sincero de la
falta `reconoce`. -/
structure IntentoReparacion where
  pago : Nat
  reconoce : Bool

/-- Reparar un daño moral exige tanto compensación suficiente `minimo` como reconocimiento. -/
def reparadoMoral (minimo : Nat) (r : IntentoReparacion) : Prop :=
  minimo ≤ r.pago ∧ r.reconoce = true

/-- Coste de un mismo daño corporal medido por ingresos de mercado de la víctima. -/
def costePorIngreso (ingreso danoCorporal : Nat) : Nat := ingreso * danoCorporal

/-- Dos actos posibles ante una muerte (daño irreparable): devolver la vida (`devolverVida`, que
ningún mundo posible cumple) o mitigar/reconocer el daño ante los sobrevivientes (`mitigar`, que
sí puede cumplirse). -/
inductive ActoAnteMuerte
  | devolverVida | mitigar

def cumpleAnteMuerte : Bool → Unit → ActoAnteMuerte → Prop
  | _,     _, .devolverVida => False
  | true,  _, .mitigar      => True
  | false, _, .mitigar      => False

/-- (1) Ceguera al daño moral: dos daños con igual coste material (`10`) pero distinto daño moral
(`0` frente a `5`) empatan en `soloMaterial`, mientras que `materialYMoral` los separa. (2) El
dinero solo no repara el daño moral: si reparar el daño moral exige reconocimiento, ningún pago
económico `m` sin reconocimiento completa la reparación. (3) Límite del precio de mercado frente a
N2: medir el mismo daño corporal (`2`) según ingresos de mercado (`10` frente a `1`) lo valora diez
veces más en quien más gana. (4) Muerte «tendiente a infinito» (v0.15): para cualquier precio
finito `M` asignado a una muerte y cualquier daño leve positivo `d > 0`, bastantes daños leves
(`M + 1`) superan a `M`. (5) Muerte irreparable y «deber implica poder» (v0.34): nadie puede tener
el deber literal de devolver la vida, pero sí existe una moral composible que obliga a mitigar y
reconocer el daño. -/
theorem alcance_de_la_reparacion :
    (let sinMoral : Dano := ⟨10, 0, false⟩;
      let conMoral : Dano := ⟨10, 5, false⟩;
      soloMaterial sinMoral = soloMaterial conMoral ∧
      materialYMoral sinMoral < materialYMoral conMoral) ∧
    (∀ (minimo pago : Nat), ¬ reparadoMoral minimo ⟨pago, false⟩) ∧
    (costePorIngreso 1 2 < costePorIngreso 10 2) ∧
    (∀ (M d : Nat), 0 < d → M < (M + 1) * d) ∧
    ((∀ debe, Estudio34.DeberImplicaPoder cumpleAnteMuerte debe → ¬ debe () .devolverVida) ∧
      ∃ debe, Estudio34.Composible cumpleAnteMuerte debe ∧ debe () .mitigar) := by
  refine ⟨⟨rfl, by decide⟩,
    fun _ _ ⟨_, h⟩ => (nomatch h),
    by decide,
    fun M d hd => ?_,
    ⟨fun debe dip => Estudio34.jerarquia_del_poder.2.2.1 cumpleAnteMuerte debe () .devolverVida dip
        (fun ⟨m, h⟩ => by cases m <;> exact h),
      ⟨fun _ a => a = .mitigar, ⟨⟨true, fun _ a ha => by subst ha; trivial⟩, rfl⟩⟩⟩⟩
  have h1 : M + 1 ≤ (M + 1) * d := Nat.le_mul_of_pos_right (M + 1) hd
  exact Nat.lt_of_lt_of_le (Nat.lt_succ_self M) h1

end Estudio38
