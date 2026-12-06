import LeanVerify.Transitions
namespace LeanVerify
def urjagas_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= urjagas_aiQuotaCap
end LeanVerify
