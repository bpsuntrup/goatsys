class Goat < ApplicationRecord
  belongs_to :sire, class_name: "Goat", optional: true
  belongs_to :dam, class_name: "Goat", optional: true
  enum :sex, [ :male, :female ]
  has_rich_text :description

  def children
    Goat.where([ "sire_id = ? OR dam_id = ?", self.id, self.id ])
  end

  def self.bucks
    Goat.where([ "sex = ?", sexes[:male] ])
  end

  def self.does
    Goat.where([ "sex = ?", sexes[:female] ])
  end

  def self.cohort(cohort_name)
    Goat.where([ "cohort = ?", cohort_name ])
  end

  def self.cohorts
    Goat.distinct.pluck(:cohort).filter do |x| x end
  end

  def self.does_for_sale
    Goat.where([ "sex = ? AND for_sale = TRUE", sexes[:female] ])
  end

  def self.bucks_for_sale
    Goat.where([ "sex = ? AND for_sale = TRUE", sexes[:male] ])
  end

  def self.wethers_for_sale
    Goat.where([ "is_wether = TRUE AND for_sale = TRUE", sexes[:male] ])
  end
end
