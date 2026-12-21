class SearchesController < ApplicationController
  def search
    @range = params[:range] #search target
    @word = params[:word] #search keyword
    @search = params[:search] #seacrh query

    if @range == "User"
      @users = User.looks(@search, @word) #if the search target is a user
    elsif @range == "Tag"
      @posts = Post.search_by_tag(@search, @word) #if the search target is a tag
    else
      @posts = Post.looks(@search, @word) #if the search target is a post
    end
  end
end