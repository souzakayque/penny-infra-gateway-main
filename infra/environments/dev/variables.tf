variable "aws_region" {
  type    = string
  default = "us-east-2" # evidenciado pela base URL atual do frontend (penny)
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project" {
  type    = string
  default = "gtw"
}

# Nomes das Lambdas já provisionadas em repositórios separados
# (~/dev/lambda/<repo>/infra). Este repositório só provisiona o API Gateway
# e referencia essas funções por nome via data source — não é dono do
# código nem do ciclo de vida delas.
variable "login_lambda_function_name" {
  type    = string
  default = "penny-python-login-lambda"
}

variable "register_card_lambda_function_name" {
  type    = string
  default = "penny-python-register-user-bank-card-function"
}

variable "get_user_cards_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-bank-cards-function"
}

variable "register_expense_lambda_function_name" {
  type    = string
  default = "penny-python-register-expense-function"
}

variable "register_expense_batch_lambda_function_name" {
  type    = string
  default = "penny-python-register-expense-batch-function"
}

variable "update_card_lambda_function_name" {
  type    = string
  default = "penny-python-update-user-bank-card-function"
}

variable "delete_card_lambda_function_name" {
  type    = string
  default = "penny-python-delete-user-bank-card-function"
}

variable "get_user_invoices_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-invoices-function"
}

variable "get_user_expense_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-expense-function"
}

variable "update_expense_lambda_function_name" {
  type    = string
  default = "penny-python-update-expense-function"
}

variable "delete_expense_lambda_function_name" {
  type    = string
  default = "penny-python-delete-expense-function"
}

variable "register_invoice_payment_lambda_function_name" {
  type    = string
  default = "penny-python-register-invoice-payment-function"
}

variable "delete_invoice_payment_lambda_function_name" {
  type    = string
  default = "penny-python-delete-invoice-payment-function"
}

variable "register_income_lambda_function_name" {
  type    = string
  default = "penny-python-register-income-function"
}

variable "get_income_lambda_function_name" {
  type    = string
  default = "penny-python-get-income-function"
}

variable "update_income_lambda_function_name" {
  type    = string
  default = "penny-python-update-income-function"
}

variable "delete_income_lambda_function_name" {
  type    = string
  default = "penny-python-delete-income-function"
}

variable "register_budget_lambda_function_name" {
  type    = string
  default = "penny-python-register-budget-function"
}

variable "get_user_budgets_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-budgets-function"
}

variable "get_budget_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-budget-function"
}

variable "update_budget_lambda_function_name" {
  type    = string
  default = "penny-python-update-budget-function"
}

variable "delete_budget_lambda_function_name" {
  type    = string
  default = "penny-python-delete-budget-function"
}

variable "get_user_transactions_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-transactions-function"
}

variable "get_user_balance_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-balance-function"
}

variable "get_user_dashboard_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-dashboard-function"
}

variable "register_user_lambda_function_name" {
  type    = string
  default = "penny-python-sign-up-function"
}

variable "register_investment_lambda_function_name" {
  type    = string
  default = "penny-python-register-investment-function"
}

variable "get_user_investments_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-investments-function"
}

variable "get_investment_lambda_function_name" {
  type    = string
  default = "penny-python-get-investment-function"
}

variable "update_investment_lambda_function_name" {
  type    = string
  default = "penny-python-update-investment-function"
}

variable "update_investment_allocation_lambda_function_name" {
  type    = string
  default = "penny-python-update-investment-allocation-function"
}

variable "delete_investment_lambda_function_name" {
  type    = string
  default = "penny-python-delete-investment-function"
}

variable "register_investment_deposit_lambda_function_name" {
  type    = string
  default = "penny-python-register-investment-deposit-function"
}

variable "register_investment_withdrawal_lambda_function_name" {
  type    = string
  default = "penny-python-register-investment-withdrawal-function"
}

variable "get_user_lambda_function_name" {
  type    = string
  default = "penny-python-get-user-function"
}

variable "update_user_lambda_function_name" {
  type    = string
  default = "penny-python-update-user-function"
}

variable "send_support_message_lambda_function_name" {
  type    = string
  default = "penny-python-send-support-message-function"
}

variable "accept_terms_lambda_function_name" {
  type    = string
  default = "penny-python-accept-terms-function"
}

variable "update_user_theme_lambda_function_name" {
  type    = string
  default = "penny-python-update-user-theme-function"
}

variable "update_user_photo_lambda_function_name" {
  type    = string
  default = "penny-python-update-user-photo-function"
}

variable "delete_user_photo_lambda_function_name" {
  type    = string
  default = "penny-python-delete-user-photo-function"
}

variable "delete_user_lambda_function_name" {
  type    = string
  default = "penny-python-delete-user-function"
}

variable "login_google_lambda_function_name" {
  type    = string
  default = "penny-python-login-google-function"
}

variable "request_password_reset_lambda_function_name" {
  type    = string
  default = "penny-python-request-password-reset-function"
}

variable "confirm_password_reset_lambda_function_name" {
  type    = string
  default = "penny-python-confirm-password-reset-function"
}

variable "create_subscription_lambda_function_name" {
  type    = string
  default = "penny-python-create-subscription-function"
}

variable "create_pix_payment_lambda_function_name" {
  type    = string
  default = "penny-python-create-pix-payment-function"
}

variable "get_pix_payment_lambda_function_name" {
  type    = string
  default = "penny-python-get-pix-payment-function"
}

variable "cancel_subscription_lambda_function_name" {
  type    = string
  default = "penny-python-cancel-subscription-function"
}

variable "sync_subscription_lambda_function_name" {
  type    = string
  default = "penny-python-sync-subscription-function"
}

variable "payment_webhook_lambda_function_name" {
  type    = string
  default = "penny-python-payment-webhook-function"
}
