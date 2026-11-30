class PostCommentsController < ApplicationController
  def create
    post = Post.find(params[:post_id])
    comment = Current.user.post_comments.new(post_comment_params)
    comment.post_id = post.id
    if comment.save
      redirect_to post_path(post), notice: "コメントを投稿しました"
    else
      redirect_to post_path(post), alert: "コメントを入力してください"
    end
  end

  def destroy 
    PostComment.find(params[:id]).destroy
    redirect_to post_path(params[:post_id])
  end

  private

  def post_comment_params
    params.require(:post_comment).permit(:comment)
  end   
end
