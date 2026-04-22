# frozen_string_literal: true

class FilterController < ApplicationController
  def show
    @word      = Word.unseen.order(:id).first
    @remaining = Word.unseen.count
    @total     = Word.count
  end

  def known
    Word.find(params[:id]).review.mark_known!
    redirect_to filter_path
  end

  def learning
    Word.find(params[:id]).review.mark_learning!
    redirect_to filter_path
  end

  def skip
    Word.find(params[:id]).review.mark_skipped!
    redirect_to filter_path
  end
end
