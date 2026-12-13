import Estudio_v18.Precaucion
import Estudio_v43.NoCooperantes

/-!
# Estudio v0.52 · Separación entre responsabilidad civil y estatuto moral de una IA

Muestra por qué mezclar «quién responde de los daños causados por un sistema
autónomo» con «si el sistema es persona o sujeto moral» comete un error
categorial (Müller 2026, § 2.7; Birch 2024; `Estudio18.Precaucion` y
`Estudio43.NoCooperantes`):
1. **IA autónoma actual que imita habla humana (`Estudio18.Caso.programa`):**
   bajo la regla de precaución (`Estudio18.precaucion`), imitar lenguaje no
   otorga estatuto moral (`false`), pero operar sobre terceros sigue exigiendo
   un operador responsable (`true`).
2. **Sistema artificial futuro con indicios no imitados de sintiencia
   (`Estudio18.Caso.robot`):** activa la precaución (`true`), y bajo
   `Estudio43.proteccion_de_no_cooperantes` la protección frente al sufrimiento
   depende de la sintiencia (protección pasiva sin imponer deberes imposibles
   bajo `Estudio34.DeberImplicaPoder`), nunca de ser persona jurídica ni de
   quedar bajo tutela propietaria de un laboratorio.
3. **Independencia ortogonal de ambos ejes:** existen las cuatro combinaciones
   posibles de `(proteccionMoral, exigeOperadorCivil)`:
   - `(false, true)`: sistema autónomo actual (herramienta sin sintiencia, con
     operador responsable);
   - `(true, true)`: posible entidad futura bajo precaución desplegada por un
     operador;
   - `(true, false)`: ser sintiente vulnerable no desplegado como herramienta
     (bebé o animal silvestre);
   - `(false, false)`: objeto inerte pasivo.
-/

namespace Estudio52

/-- Perfil dual de una entidad respecto a dos cuestiones separadas: si activa
    precaución moral (`Estudio18.precaucion`) y si exige un operador humano o
    empresarial responsable por sus acciones autónomas sobre terceros. -/
structure EntidadEvaluada where
  indicios           : Estudio18.Indicios
  actuaSobreTerceros : Bool
  deriving DecidableEq

/-- Estatuto moral por precaución: sigue exactamente `Estudio18.precaucion`. -/
def proteccionMoralPrecaucion (e : EntidadEvaluada) : Bool :=
  Estudio18.precaucion e.indicios

/-- Exigencia civil de operador responsable: rige siempre que un sistema actúe
    de forma autónoma con efectos sobre terceros. -/
def exigeOperadorResponsable (e : EntidadEvaluada) : Bool :=
  e.actuaSobreTerceros

/-- Cuatro casos que separan por completo ambos ejes. -/
def iaAutonomaActual : EntidadEvaluada :=
  { indicios := Estudio18.indicios .programa, actuaSobreTerceros := true }

def iaFuturaBajoPrecaucion : EntidadEvaluada :=
  { indicios := Estudio18.indicios .robot, actuaSobreTerceros := true }

def sintienteNoHerramienta : EntidadEvaluada :=
  { indicios := Estudio18.indicios .bebe, actuaSobreTerceros := false }

def objetoInertePasivo : EntidadEvaluada :=
  { indicios := ⟨false, false, false, false, false, false⟩, actuaSobreTerceros := false }

/-- (1) IA autónoma actual: no activa protección moral por mera imitación
        (`false`), pero sí exige operador responsable (`true`).
    (2) Sistema futuro con indicios no imitados (`Caso.robot`): activa
        precaución moral (`true`) independientemente de la figura civil, y en
        `Estudio43` la protección por sintiencia cubre a todo ser sintiente
        (`proteccionPorSintiencia = true`) sin imponer deberes morales a quien
        no puede cumplir normas (`¬ debe s ()`).
    (3) Ortogonalidad completa: los cuatro casos realizan exactamente las cuatro
        combinaciones `(Bool × Bool)` de `(proteccionMoralPrecaucion, exigeOperadorResponsable)`. -/
theorem responsabilidad_civil_y_estatuto_moral :
    (proteccionMoralPrecaucion iaAutonomaActual = false ∧
      exigeOperadorResponsable iaAutonomaActual = true) ∧
    (proteccionMoralPrecaucion iaFuturaBajoPrecaucion = true ∧
      exigeOperadorResponsable iaFuturaBajoPrecaucion = true ∧
      Estudio43.proteccionPorSintiencia Estudio43.sintienteNoCooperante = true ∧
      (∀ debe : Estudio43.Ser → Unit → Prop,
        Estudio34.DeberImplicaPoder Estudio43.cumpleSegunCapacidad debe →
        ∀ s : Estudio43.Ser, s.puedeCumplirNormas = false → ¬ debe s ())) ∧
    ((proteccionMoralPrecaucion iaAutonomaActual, exigeOperadorResponsable iaAutonomaActual) = (false, true) ∧
      (proteccionMoralPrecaucion iaFuturaBajoPrecaucion, exigeOperadorResponsable iaFuturaBajoPrecaucion) = (true, true) ∧
      (proteccionMoralPrecaucion sintienteNoHerramienta, exigeOperadorResponsable sintienteNoHerramienta) = (true, false) ∧
      (proteccionMoralPrecaucion objetoInertePasivo, exigeOperadorResponsable objetoInertePasivo) = (false, false)) := by
  refine ⟨⟨by decide, rfl⟩, ⟨by decide, rfl, rfl, ?_⟩, ⟨by decide, by decide, by decide, by decide⟩⟩
  exact Estudio43.proteccion_de_no_cooperantes.2.2

end Estudio52
