locals {
  email_identities = {
    methodconf = "methodconf.com"
    sgf_dev    = "sgf.dev"
  }

  application_ses_senders = {
    methodconf = {
      domain      = local.email_identities.methodconf
      path        = "methodconf"
      policy_name = "MethodConfSESSender"
    }
    sgf_dev = {
      domain      = local.email_identities.sgf_dev
      path        = "sgf-dev"
      policy_name = "SgfDevSESSender"
    }
  }
}

inputs = {
  ses = {
    email_identities        = local.email_identities
    application_ses_senders = local.application_ses_senders
  }
}
