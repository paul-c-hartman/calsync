# typed: false

class User < ApplicationRecord
  has_many :user_accounts, dependent: :destroy
  has_many :calendars, through: :user_accounts
  has_many :flows
  has_many :flow_filters, through: :flows
  has_many :flow_transforms, through: :flows

  validates_presence_of :display_name

  def can_access?(resource)
    return true if admin?

    case resource
    when User
      id == resource.id
    when UserAccount
      user_accounts.exists?(id: resource.id)
    when Calendar
      calendars.exists?(id: resource.id)
    when Flow
      flows.exists?(id: resource.id)
    when FlowFilter
      flow_filters.exists?(id: resource.id)
    when FlowTransform
      flow_transforms.exists?(id: resource.id)
    else
      false
    end
  end

  def emails
    user_accounts.map(&:email)
  end

  def email
    user_accounts.first&.email
  end

  def providers
    user_accounts.map(&:provider)
  end

  def provider
    user_accounts.first&.provider
  end

  def provider?(provider_name)
    providers.include?(provider_name)
  end
end
