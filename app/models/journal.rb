class Journal < ApplicationRecord
  validates :title, presence: true, uniqueness: true
  validates :content, :mood, presence: true
end
