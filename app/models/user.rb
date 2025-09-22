class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable


  # callbacks are written here

  before_validation :validates_age , on: [:create,:update]

  # validations 
  VALID_EMAIL_REGEX = /\A[^@\s]+@([^@\s]+\.)+[^@\s]+\z/

  validates :email,
          presence: true,
          # length: { minimum: 9, maximum: 30 },
          format: { with: VALID_EMAIL_REGEX }

  validates :mobilenumber,  presence:true, length:{ minimum:10, maximum:10}
  validates :age , presence:true 


  # Associations 

    has_many :posts 


  # methods are written here 

    private
    
    def validates_age
      if self.age 0
          self.errors < "Invalid age , age can't be negative"
      end
    end




end
