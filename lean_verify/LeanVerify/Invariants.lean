import LeanVerify.Transitions
namespace LeanVerify
def nicaragua_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nicaragua_sovereign_aiQuotaCap
end LeanVerify
