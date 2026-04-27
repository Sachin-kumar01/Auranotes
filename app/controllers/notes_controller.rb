class NotesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_note, only: [:edit, :update, :destroy]

  def index
    if params[:search].present?
      @notes = current_user.notes.where("title ILIKE ? OR content ILIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    else
      @notes = current_user.notes
    end
  end

  def new
    @note = Note.new
  end

  def create
    @note = current_user.notes.build(note_params)
    if @note.save
      redirect_to notes_path
    else
      render :new
    end
  end

  # ✏️ EDIT
  def edit
  end

  # 🔄 UPDATE
  def update
    if @note.update(note_params)
      redirect_to notes_path, notice: "Note updated!"
    else
      render :edit
    end
  end

  # 🗑 DELETE
  def destroy
    @note.destroy
    redirect_to notes_path, notice: "Note deleted!"
  end

  private

  def set_note
    @note = current_user.notes.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:title, :content)
  end
end