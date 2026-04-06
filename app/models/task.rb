class Task < ApplicationRecord
  belongs_to :course
  has_many :task_tags, dependent: :destroy
  has_many :tags, through: :task_tags

  validates :title, presence: true
end