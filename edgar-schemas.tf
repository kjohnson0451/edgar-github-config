resource "github_repository" "edgar_schemas" {
  name = "edgar-schemas"

  allow_squash_merge          = true
  allow_merge_commit          = false
  allow_rebase_merge          = false
  squash_merge_commit_title   = "PR_TITLE"
  squash_merge_commit_message = "BLANK"
  delete_branch_on_merge      = true
  has_issues                  = true

  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_ruleset" "edgar_schemas_main" {
  name        = "Protect main"
  repository  = "edgar-schemas"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/heads/main"]
      exclude = []
    }
  }

  rules {
    deletion         = local.common_branch_rules.deletion
    non_fast_forward = local.common_branch_rules.non_fast_forward

    pull_request {
      required_approving_review_count   = local.common_pull_request.required_approving_review_count
      dismiss_stale_reviews_on_push     = local.common_pull_request.dismiss_stale_reviews_on_push
      require_code_owner_review         = local.common_pull_request.require_code_owner_review
      require_last_push_approval        = local.common_pull_request.require_last_push_approval
      required_review_thread_resolution = local.common_pull_request.required_review_thread_resolution
      allowed_merge_methods             = local.common_pull_request.allowed_merge_methods
    }

    required_status_checks {
      strict_required_status_checks_policy = true
      do_not_enforce_on_create             = false

      required_check {
        context        = "validate-schema"
        integration_id = 15368
      }
      required_check {
        context        = "Validate PR title"
        integration_id = 15368
      }
    }
  }
}

resource "github_repository_ruleset" "edgar_schemas_tags" {
  name        = "Protect version tags"
  repository  = "edgar-schemas"
  target      = "tag"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/tags/v*"]
      exclude = []
    }
  }

  rules {
    deletion = true
    update   = true
  }
}
