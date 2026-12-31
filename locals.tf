locals {
  common_branch_rules = {
    deletion         = true
    non_fast_forward = true
  }

  common_pull_request = {
    required_approving_review_count   = 0
    dismiss_stale_reviews_on_push     = false
    require_code_owner_review         = false
    require_last_push_approval        = false
    required_review_thread_resolution = true
    allowed_merge_methods             = ["squash"]
    # Live rulesets also set require_extra_approval_for_unattributed_changes = true.
    # The provider can't manage it yet (integrations/terraform-provider-github#3664).
  }
}
