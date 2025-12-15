class Goat < ApplicationRecord
  belongs_to :sire, class_name: "Goat", optional: true
  belongs_to :dam, class_name: "Goat", optional: true
end
