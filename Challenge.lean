import Lean

structure NashCertificate (gain epsilon : Nat) : Prop where
  gain_bound : gain ≤ epsilon

structure MpcCertificate (disturbance allowance : Nat) : Prop where
  disturbance_bound : disturbance ≤ allowance

structure ExteriorCertificate
    (mass radius gap z cap : Nat) : Prop where
  radius_eq : radius = 2 * mass + gap
  outside : 0 < gap
  redshift_bound : radius ≤ z * gap
  cap_bound : z ≤ cap

-- Prove this proposition using only the permitted core tactics.
def Challenge : Prop :=
  ∀ (mass radius gap z cap gain epsilon disturbance allowance
      steps maxSteps budget : Nat),
    NashCertificate gain epsilon →
    MpcCertificate disturbance allowance →
    ExteriorCertificate mass radius gap z cap →
    steps ≤ maxSteps →
    ((epsilon + allowance) * cap) * maxSteps ≤ budget →
    radius ≤ z * (radius - 2 * mass) ∧
      ((gain + disturbance) * z) * steps ≤ budget
