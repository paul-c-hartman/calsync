# typed: true

module ApplicationHelper
  def flash_class(type)
    {
      notice: "bg-green-500",
      alert: "bg-red-500"
    }[type.to_sym] || ""
  end
end
