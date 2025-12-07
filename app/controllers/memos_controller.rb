class MemosController < ApplicationController
  before_action :set_memo, only: %i[show edit update destroy]

  def index
    @memos = current_user.memos.order(created_at: :desc)
  end

  def show
  end

  def new
    @memo = current_user.memos.new
  end

  def edit
  end

  def create
    @memo = current_user.memos.new(memo_params)

    if @memo.save
      redirect_to @memo, notice: "メモを作成しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @memo.update(memo_params)
      redirect_to @memo, notice: "メモを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @memo.destroy
    redirect_to memos_url, notice: "メモを削除しました。"
  end

  private

  def set_memo
    @memo = current_user.memos.find(params[:id])
  end

  def memo_params
    params.require(:memo).permit(:title, :body)
  end
end
