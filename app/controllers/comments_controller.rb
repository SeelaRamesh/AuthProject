class CommentsController < ApplicationController

    before_action :set_post,only:[:create,:edit,:destroy]

    def index
       
        comments = Post.find(params[:post_id]).comments
        render json:{comments:comments}
    end


    def create
        comment = Comment.new(comment_params.merge(post_id:@post.id))
        if comment.save
            render json:@post
        else
            render json:{message:"Something glitch happened ..!"}
        end
    end


    def edit
        comment  = Comment.find(params[:id])
        render json:{comment:comment}
    end

    def update
        comment = Comment.find(params[:id])
        if comment.update(comment_params)
            render json:comment
        end
    end

    def destroy

    end


    private 

    def set_post
        @post = Post.find(params[:post_id])
        
    end

    def comment_params
        params.require(:comment).permit(:body)
    end


end
