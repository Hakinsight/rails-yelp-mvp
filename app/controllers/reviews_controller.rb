class ReviewsController < ApplicationController
  # On trouve le restaurant AVANT de faire quoi que ce soit
  before_action :set_restaurant, only: [ :new, :create ]

  # GET /restaurants/:restaurant_id/reviews/new
  def new
    @review = Review.new
  end

  # POST /restaurants/:restaurant_id/reviews
  def create
    @review = Review.new(review_params)
    # C'est ici qu'on fait le lien entre la review et le resto !
    @review.restaurant = @restaurant

    if @review.save
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_restaurant
    # Attention : ici c'est :restaurant_id (car on est dans les routes imbriquées)
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
