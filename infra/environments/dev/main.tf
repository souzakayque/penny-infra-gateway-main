locals {
  tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }

  name_prefix = "${var.project}-${var.environment}"
}

# As Lambdas vivem em repositórios/diretórios próprios (~/dev/lambda/<repo>),
# cada uma com seu próprio Terraform (function, IAM role, VPC). Este
# repositório não as provisiona: apenas referencia as funções já existentes
# por nome, e cuida do API Gateway (rotas, integrações, permissões, stage).

data "aws_lambda_function" "login" {
  function_name = var.login_lambda_function_name
}

data "aws_lambda_function" "register_card" {
  function_name = var.register_card_lambda_function_name
}

data "aws_lambda_function" "get_user_cards" {
  function_name = var.get_user_cards_lambda_function_name
}

data "aws_lambda_function" "update_card" {
  function_name = var.update_card_lambda_function_name
}

data "aws_lambda_function" "delete_card" {
  function_name = var.delete_card_lambda_function_name
}

data "aws_lambda_function" "get_user_invoices" {
  function_name = var.get_user_invoices_lambda_function_name
}

data "aws_lambda_function" "register_expense" {
  function_name = var.register_expense_lambda_function_name
}

data "aws_lambda_function" "register_expense_batch" {
  function_name = var.register_expense_batch_lambda_function_name
}

data "aws_lambda_function" "get_user_expense" {
  function_name = var.get_user_expense_lambda_function_name
}

data "aws_lambda_function" "update_expense" {
  function_name = var.update_expense_lambda_function_name
}

data "aws_lambda_function" "delete_expense" {
  function_name = var.delete_expense_lambda_function_name
}

data "aws_lambda_function" "register_invoice_payment" {
  function_name = var.register_invoice_payment_lambda_function_name
}

data "aws_lambda_function" "delete_invoice_payment" {
  function_name = var.delete_invoice_payment_lambda_function_name
}

data "aws_lambda_function" "register_income" {
  function_name = var.register_income_lambda_function_name
}

data "aws_lambda_function" "get_income" {
  function_name = var.get_income_lambda_function_name
}

data "aws_lambda_function" "update_income" {
  function_name = var.update_income_lambda_function_name
}

data "aws_lambda_function" "delete_income" {
  function_name = var.delete_income_lambda_function_name
}

data "aws_lambda_function" "register_budget" {
  function_name = var.register_budget_lambda_function_name
}

data "aws_lambda_function" "get_user_budgets" {
  function_name = var.get_user_budgets_lambda_function_name
}

data "aws_lambda_function" "get_budget" {
  function_name = var.get_budget_lambda_function_name
}

data "aws_lambda_function" "update_budget" {
  function_name = var.update_budget_lambda_function_name
}

data "aws_lambda_function" "delete_budget" {
  function_name = var.delete_budget_lambda_function_name
}

data "aws_lambda_function" "get_user_transactions" {
  function_name = var.get_user_transactions_lambda_function_name
}

data "aws_lambda_function" "get_user_balance" {
  function_name = var.get_user_balance_lambda_function_name
}

data "aws_lambda_function" "register_user" {
  function_name = var.register_user_lambda_function_name
}

data "aws_lambda_function" "get_user_dashboard" {
  function_name = var.get_user_dashboard_lambda_function_name
}

data "aws_lambda_function" "register_investment" {
  function_name = var.register_investment_lambda_function_name
}

data "aws_lambda_function" "get_user_investments" {
  function_name = var.get_user_investments_lambda_function_name
}

data "aws_lambda_function" "get_investment" {
  function_name = var.get_investment_lambda_function_name
}

data "aws_lambda_function" "update_investment" {
  function_name = var.update_investment_lambda_function_name
}

data "aws_lambda_function" "update_investment_allocation" {
  function_name = var.update_investment_allocation_lambda_function_name
}

data "aws_lambda_function" "delete_investment" {
  function_name = var.delete_investment_lambda_function_name
}

data "aws_lambda_function" "register_investment_deposit" {
  function_name = var.register_investment_deposit_lambda_function_name
}

data "aws_lambda_function" "register_investment_withdrawal" {
  function_name = var.register_investment_withdrawal_lambda_function_name
}

data "aws_lambda_function" "get_user" {
  function_name = var.get_user_lambda_function_name
}

data "aws_lambda_function" "update_user" {
  function_name = var.update_user_lambda_function_name
}

data "aws_lambda_function" "send_support_message" {
  function_name = var.send_support_message_lambda_function_name
}

data "aws_lambda_function" "accept_terms" {
  function_name = var.accept_terms_lambda_function_name
}

data "aws_lambda_function" "update_user_theme" {
  function_name = var.update_user_theme_lambda_function_name
}

data "aws_lambda_function" "update_user_photo" {
  function_name = var.update_user_photo_lambda_function_name
}

data "aws_lambda_function" "delete_user_photo" {
  function_name = var.delete_user_photo_lambda_function_name
}

data "aws_lambda_function" "delete_user" {
  function_name = var.delete_user_lambda_function_name
}

data "aws_lambda_function" "login_google" {
  function_name = var.login_google_lambda_function_name
}

data "aws_lambda_function" "request_password_reset" {
  function_name = var.request_password_reset_lambda_function_name
}

data "aws_lambda_function" "confirm_password_reset" {
  function_name = var.confirm_password_reset_lambda_function_name
}

data "aws_lambda_function" "create_subscription" {
  function_name = var.create_subscription_lambda_function_name
}

data "aws_lambda_function" "create_pix_payment" {
  function_name = var.create_pix_payment_lambda_function_name
}

data "aws_lambda_function" "get_pix_payment" {
  function_name = var.get_pix_payment_lambda_function_name
}

data "aws_lambda_function" "cancel_subscription" {
  function_name = var.cancel_subscription_lambda_function_name
}

data "aws_lambda_function" "sync_subscription" {
  function_name = var.sync_subscription_lambda_function_name
}

data "aws_lambda_function" "payment_webhook" {
  function_name = var.payment_webhook_lambda_function_name
}

module "http_api" {
  source     = "../../modules/http_api"
  api_name   = "${local.name_prefix}-api"
  stage_name = var.environment
  tags       = local.tags

  # authorizer_id fica nulo em todas as rotas: o tipo de authorizer (Lambda
  # authorizer simples vs JWT/Cognito) é pendência (seção 11/14 do plano).
  routes = {
    "POST /auth" = {
      lambda_invoke_arn    = data.aws_lambda_function.login.invoke_arn
      lambda_function_name = data.aws_lambda_function.login.function_name
    }
    "POST /cards" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_card.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_card.function_name
    }
    "GET /cards/{id_user}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_cards.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_cards.function_name
    }
    "PUT /cards/account/{id_user_bank_account}" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_card.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_card.function_name
    }
    "DELETE /cards/account/{id_user_bank_account}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_card.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_card.function_name
    }
    "GET /invoices" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_invoices.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_invoices.function_name
    }
    "POST /expenses" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_expense.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_expense.function_name
    }
    "POST /expenses/batch" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_expense_batch.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_expense_batch.function_name
    }
    "GET /expenses/{id_expense}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_expense.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_expense.function_name
    }
    "PUT /expenses/{id_expense}" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_expense.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_expense.function_name
    }
    "DELETE /expenses/{id_expense}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_expense.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_expense.function_name
    }
    "POST /invoices/payments" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_invoice_payment.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_invoice_payment.function_name
    }
    "DELETE /invoices/payments/{id_invoice_payment}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_invoice_payment.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_invoice_payment.function_name
    }
    "POST /incomes" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_income.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_income.function_name
    }
    "GET /incomes/{id_income}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_income.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_income.function_name
    }
    "PUT /incomes/{id_income}" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_income.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_income.function_name
    }
    "DELETE /incomes/{id_income}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_income.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_income.function_name
    }
    "POST /budgets" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_budget.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_budget.function_name
    }
    "GET /budgets" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_budgets.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_budgets.function_name
    }
    "GET /budgets/{id_budget}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_budget.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_budget.function_name
    }
    "PUT /budgets/{id_budget}" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_budget.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_budget.function_name
    }
    "DELETE /budgets/{id_budget}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_budget.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_budget.function_name
    }
    "GET /transactions" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_transactions.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_transactions.function_name
    }
    "GET /balance" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_balance.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_balance.function_name
    }
    "GET /dashboard" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_dashboard.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_dashboard.function_name
    }
    "POST /investments" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_investment.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_investment.function_name
    }
    "GET /investments" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user_investments.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user_investments.function_name
    }
    "GET /investments/{id_investment}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_investment.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_investment.function_name
    }
    "PUT /investments/{id_investment}" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_investment.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_investment.function_name
    }
    "PUT /investments/allocation" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_investment_allocation.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_investment_allocation.function_name
    }
    "DELETE /investments/{id_investment}" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_investment.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_investment.function_name
    }
    "POST /investments/{id_investment}/deposits" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_investment_deposit.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_investment_deposit.function_name
    }
    "POST /investments/{id_investment}/withdrawals" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_investment_withdrawal.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_investment_withdrawal.function_name
    }
    "POST /users" = {
      lambda_invoke_arn    = data.aws_lambda_function.register_user.invoke_arn
      lambda_function_name = data.aws_lambda_function.register_user.function_name
    }
    "GET /users/me" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_user.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_user.function_name
    }
    "PUT /users/me" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_user.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_user.function_name
    }
    "POST /support" = {
      lambda_invoke_arn    = data.aws_lambda_function.send_support_message.invoke_arn
      lambda_function_name = data.aws_lambda_function.send_support_message.function_name
    }
    "POST /users/me/terms" = {
      lambda_invoke_arn    = data.aws_lambda_function.accept_terms.invoke_arn
      lambda_function_name = data.aws_lambda_function.accept_terms.function_name
    }
    "PUT /users/me/theme" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_user_theme.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_user_theme.function_name
    }
    "PUT /users/me/photo" = {
      lambda_invoke_arn    = data.aws_lambda_function.update_user_photo.invoke_arn
      lambda_function_name = data.aws_lambda_function.update_user_photo.function_name
    }
    "DELETE /users/me/photo" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_user_photo.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_user_photo.function_name
    }
    "POST /auth/google" = {
      lambda_invoke_arn    = data.aws_lambda_function.login_google.invoke_arn
      lambda_function_name = data.aws_lambda_function.login_google.function_name
    }
    "POST /auth/password-reset" = {
      lambda_invoke_arn    = data.aws_lambda_function.request_password_reset.invoke_arn
      lambda_function_name = data.aws_lambda_function.request_password_reset.function_name
    }
    "POST /auth/password-reset/confirm" = {
      lambda_invoke_arn    = data.aws_lambda_function.confirm_password_reset.invoke_arn
      lambda_function_name = data.aws_lambda_function.confirm_password_reset.function_name
    }
    "POST /subscriptions" = {
      lambda_invoke_arn    = data.aws_lambda_function.create_subscription.invoke_arn
      lambda_function_name = data.aws_lambda_function.create_subscription.function_name
    }
    "POST /subscriptions/pix" = {
      lambda_invoke_arn    = data.aws_lambda_function.create_pix_payment.invoke_arn
      lambda_function_name = data.aws_lambda_function.create_pix_payment.function_name
    }
    "GET /subscriptions/pix/{id_pix_payment}" = {
      lambda_invoke_arn    = data.aws_lambda_function.get_pix_payment.invoke_arn
      lambda_function_name = data.aws_lambda_function.get_pix_payment.function_name
    }
    "DELETE /subscriptions/me" = {
      lambda_invoke_arn    = data.aws_lambda_function.cancel_subscription.invoke_arn
      lambda_function_name = data.aws_lambda_function.cancel_subscription.function_name
    }
    "POST /subscriptions/sync" = {
      lambda_invoke_arn    = data.aws_lambda_function.sync_subscription.invoke_arn
      lambda_function_name = data.aws_lambda_function.sync_subscription.function_name
    }
    "POST /webhooks/mercadopago" = {
      lambda_invoke_arn    = data.aws_lambda_function.payment_webhook.invoke_arn
      lambda_function_name = data.aws_lambda_function.payment_webhook.function_name
    }
    "DELETE /users/me" = {
      lambda_invoke_arn    = data.aws_lambda_function.delete_user.invoke_arn
      lambda_function_name = data.aws_lambda_function.delete_user.function_name
    }
  }
}
