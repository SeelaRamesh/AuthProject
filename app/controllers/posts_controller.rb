class PostsController < ApplicationController
    

    before_action :doorkeeper_authorize! , except:[:index]

    before_action :set_post , only:[:edit,:update,:show,:destroy]

    def index
        render json:Post.all
    end


    def create
        authorize @post
        @post = Post.new(set_post_params.merge(user_id: current_user))
        if @post.save
            render json:@post
        else
            render json:{message:"Something occured unexpectedly..!"}
        end
    end

    def show
        authorize @post 
        render json:@post 
    end


    def edit
        render json:post 
    end


    def update
        if @post.update(set_post_params)
            render json:{message:"Updation successfull"}
        else 
            render json:{message:"Updation failed due to following resongs:",errors:@post.errors.messages}
        end
    end

    def destroy
       
        if @post.destroy!
            render json:{message:"Post successfully deleted"}
        else
            render json:{
                message:"something happened..!"
            }
        end

    end

    private 

    def set_post_params
        params.require(:post).permit(:title,:description)
    end

    def set_post
        @post = Post.find(params[:id])
    end

end
