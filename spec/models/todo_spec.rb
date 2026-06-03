require "rails_helper"

RSpec.describe Todo, type: :model do
  describe ".with_category" do
    it "returns only todos in the selected category" do
      work_todo  = Todo.create!(description: "Write report", category: "work")
      study_todo = Todo.create!(description: "Read textbook", category: "study")

      result = Todo.with_category("work")

      expect(result).to include(work_todo)
      expect(result).not_to include(study_todo)
    end

    it "returns all todos when category is blank" do
      work_todo  = Todo.create!(description: "Write report", category: "work")
      study_todo = Todo.create!(description: "Read textbook", category: "study")

      expect(Todo.with_category("")).to contain_exactly(work_todo, study_todo)
      expect(Todo.with_category(nil)).to contain_exactly(work_todo, study_todo)
    end
  end

  describe "category validation" do
    it "accepts a category from the allowed list" do
      todo = Todo.new(description: "Write report", category: "work")
      expect(todo).to be_valid
    end

    it "rejects a category outside the allowed list" do
      todo = Todo.new(description: "Write report", category: "invalid")
      expect(todo).not_to be_valid
    end
  end
end
