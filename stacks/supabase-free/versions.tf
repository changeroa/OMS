terraform {
  required_version = ">= 1.11.0, < 2.0.0"
  required_providers {
    supabase = {
      source  = "supabase/supabase"
      version = "= 1.12.1"
    }
  }
}
