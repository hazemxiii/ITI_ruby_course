class Article < ApplicationRecord
    has_one_attached :image
    belongs_to :user
    scope :archived, -> { where("reports >= 3")}
    scope :active, -> { where("reports < 3 OR reports IS NULL")}
end
