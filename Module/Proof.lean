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

theorem redshift_equilibrium_mpc_budget
    (mass radius gap z cap gain epsilon disturbance allowance
      steps maxSteps budget : Nat)
    (nash : NashCertificate gain epsilon)
    (mpc : MpcCertificate disturbance allowance)
    (shell : ExteriorCertificate mass radius gap z cap)
    (hsteps : steps ≤ maxSteps)
    (hbudget : ((epsilon + allowance) * cap) * maxSteps ≤ budget) :
    radius ≤ z * (radius - 2 * mass) ∧
      ((gain + disturbance) * z) * steps ≤ budget := by
  have hr : radius = 2 * mass + gap := shell.radius_eq
  have hgap : radius - 2 * mass = gap := by
    omega
  have hgeometry : radius ≤ z * (radius - 2 * mass) := by
    rw [hgap]
    exact shell.redshift_bound
  have hsum : gain + disturbance ≤ epsilon + allowance :=
    Nat.add_le_add nash.gain_bound mpc.disturbance_bound
  have hweighted : (gain + disturbance) * z ≤
      (epsilon + allowance) * cap :=
    Nat.mul_le_mul hsum shell.cap_bound
  have hhorizon : ((gain + disturbance) * z) * steps ≤
      ((epsilon + allowance) * cap) * maxSteps :=
    Nat.mul_le_mul hweighted hsteps
  constructor
  · exact hgeometry
  · calc
      ((gain + disturbance) * z) * steps ≤
          ((epsilon + allowance) * cap) * maxSteps := hhorizon
      _ ≤ budget := hbudget
