class Book < ApplicationRecord
    validates :title, presence: true
    validates :isbn, presence: true,uniqueness: true,length: {is:13, message: "ISBN must be 13 digits"}
end
