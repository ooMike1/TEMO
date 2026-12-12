import Estudio_v06.Justicia

namespace Estudio06.AutoridadMoral

-- Indicios acreditados en un ámbito y ante un oyente concretos. Su evaluación
-- puede ser falible. El acierto del consejo actual no forma parte del perfil.
structure Trayectoria where
  cumpleAunConCoste : Prop
  aplicaIgualCriterio : Prop
  escuchaYRectifica : Prop

abbrev IntegridadAcreditada (t : Trayectoria) :=
  t.cumpleAunConCoste ∧ t.aplicaIgualCriterio ∧ t.escuchaYRectifica

-- Hipótesis normativa. Atender incluye examinar el ejemplo y las razones.
-- El predicado sigue siendo independiente de aceptar la conclusión o acatarla.
abbrev PrincipioDeAutoridad {J : Type} (t : Trayectoria) (pertinente atender : J → Prop) :=
  ∀ j, IntegridadAcreditada t → pertinente j → atender j

theorem atender_sin_potestad {J : Type} {t : Trayectoria} {pertinente atender : J → Prop}
    {j : J} (principio : PrincipioDeAutoridad t pertinente atender)
    (integridad : IntegridadAcreditada t) (ambito : pertinente j)
    {titulo sancion : Prop} (limite : Estudio06.SancionConTitulo titulo sancion)
    (sinTitulo : ¬ titulo) : atender j ∧ ¬ sancion :=
  ⟨principio j integridad ambito, fun hs => sinTitulo (limite hs)⟩

-- En una tabla de casos equiprobables, a y b son aciertos y errores si la
-- fuente se pronuncia; c y d, si calla (corrección del mismo juicio hipotético).
-- Con denominadores positivos, el producto cruzado compara las proporciones.
theorem criterio_de_credito (a b c d : Nat) :
    (a + c) * (a + b) < a * (a + b + c + d) ↔ b * c < a * d := by
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm c a, Nat.mul_comm c b]
  omega

-- Casos equiprobables. El auxilio pudo estar cubierto antes de que el testigo
-- pasara de largo. «fuenteInformada» indica que quien juzga conoce ese hecho
-- o su ausencia. En los cuatro casos suponemos la misma trayectoria acreditada.
structure CasoAviso where
  auxilioCubierto : Bool
  fuenteInformada : Bool
  deriving DecidableEq

def casos : List CasoAviso :=
  [⟨false, false⟩, ⟨false, true⟩, ⟨true, false⟩, ⟨true, true⟩]

-- Hipótesis del ejemplo: si el auxilio estaba cubierto, no quedaba otro deber.
def reprocheCorrecto (c : CasoAviso) := !c.auxilioCubierto
def formulaReproche (c : CasoAviso) := !(c.auxilioCubierto && c.fuenteInformada)

-- Par (favorables, posibles). La fracción sólo se interpreta para listas no vacías.
def balance (posibles : List CasoAviso) :=
  ((posibles.filter reprocheCorrecto).length, posibles.length)

theorem credito_revisable :
    balance casos = (2, 4) ∧ balance (casos.filter formulaReproche) = (2, 3) ∧
    balance ((casos.filter formulaReproche).filter CasoAviso.auxilioCubierto) = (0, 1) ∧
    formulaReproche ⟨true, false⟩ = true ∧ reprocheCorrecto ⟨true, false⟩ = false := by
  decide

-- Si la misma fuente carece siempre del dato decisivo y reprocha en todos los
-- mundos, su pronunciamiento no permite discriminar entre ellos.
theorem integridad_sin_ventaja_informativa :
    let sinDato := casos.filter (fun c => !c.fuenteInformada)
    ∃ t : Trayectoria, IntegridadAcreditada t ∧
      PrincipioDeAutoridad t (fun _ : CasoAviso => True) (fun _ => True) ∧
      balance sinDato = (1, 2) ∧ balance (sinDato.filter formulaReproche) = (1, 2) :=
  ⟨⟨True, True, True⟩, ⟨trivial, trivial, trivial⟩, fun _ _ _ => trivial, by decide, by decide⟩

end Estudio06.AutoridadMoral
