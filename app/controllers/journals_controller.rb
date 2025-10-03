class JournalsController < ApplicationController
  def index
    @journals = Journal.all
  end

  def show
    @journal = Journal.find(params[:id])
  end

  def create
    @journal = Journal.new(journal_params)
    if @journal.save
      flash[:success] = "Journal entry created successfully."
      redirect_to journals_path
    else
      redirect_to journals_path
      flash[:error] = "Failed to create journal entry. Please check the form for errors."
    end
  end
  def edit
    @journal = Journal.find(params[:id])
  end

  def update
    @journal = Journal.find(params[:id])
    if @journal.update(update_params)
      flash[:success] = "Journal entry updated successfully."
      redirect_to journal_path(@journal)
    else
      flash[:error] = "Failed to update journal entry. Please check the form for errors."
      render :edit
    end
  end

  def destroy
    @journal = Journal.find(params[:id]) 
    if @journal.destroy
      flash[:success] = "Journal entry deleted successfully."
      redirect_to journals_path
    else
      flash[:error] = "Failed to delete journal entry."
      redirect_to journals_path 
    end
  end

  private
  def journal_params
    params.permit(:title, :content, :mood)
  end

  def update_params
    params.require(:journal).permit(:title, :content, :mood)
  end
end