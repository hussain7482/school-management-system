class School < ApplicationRecord
    has_many :users   # school_admins (later)
  
    validates :name, presence: true
  end
  