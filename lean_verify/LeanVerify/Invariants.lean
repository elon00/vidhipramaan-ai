import LeanVerify.Transitions
namespace LeanVerify
def vidhipramaan_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vidhipramaan_aiQuotaCap
end LeanVerify
