class ArticlesController < ApplicationController
    # allow_unauthenticated_access only: [:index]
    def index
        @activeArticles = Article.active
        @archivedArticles = Article.archived
    end

    def show
        @article = Article.find(params[:id])
    end

    def new
        @title = "New"
        @article = Article.new
    end

    def create
        @article = Article.new(article_params)
        @article.user_id = Current.user.id
        if @article.save
            redirect_to root_path
        else
            render :new, status: :unprocessable_entity
        end
    end

    def destroy
        @article = Article.find(params[:id])
        if Current.user == @article.user
            @article.destroy
            redirect_to root_path
        else
            flash[:alert] = "You are not authorized to delete this article"
            redirect_to root_path
        end
    end

    def edit
        @title = "Edit"
        @article = Article.find(params[:id])
    end

    def report
        @article = Article.find(params[:id])
        @article.update(reports: @article.reports ? @article.reports + 1 : 1)
        redirect_to root_path
    end

    def update
        @article = Article.find(params[:id])
        if Current.user == @article.user
            if @article.update(article_params)
                redirect_to root_path
            else
                render :edit, status: :unprocessable_entity
            end
        else
            flash[:alert] = "You are not authorized to update this article"
            redirect_to root_path
        end
    end

    private
    def article_params
        params.require(:article).permit(:title, :content, :user_id, :image)
    end
end
