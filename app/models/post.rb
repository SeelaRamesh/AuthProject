class Post < ApplicationRecord

    # validations should be written here 

    validates :title , length:{minimum:5,maximum:30},presence:true
    validates :description , length:{minimum:10,maximum:100},presence:true

    # associations should be written here.

    has_many :comments
    belongs_to :user

end
