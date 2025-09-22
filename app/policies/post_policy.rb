class PostPolicy < ApplicationPolicy

    def create?
        user.present?
    end

    def update?
    end


    def show?
        record.user == user
    end


    def destroy?
        record.user ==user 
    end


    def permitted_attributes
        if user
            [:title,:description,:user_id]
        end
    end



    class Scope < Scope
        def resolve
           scope.all
        end
    end

end
