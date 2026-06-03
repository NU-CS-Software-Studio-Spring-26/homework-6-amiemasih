require "rails_helper"

RSpec.describe "Todos index filtering", type: :request do
  it "filters todos by category param" do
    Todo.create!(description: "Write report", category: "work")
    Todo.create!(description: "Read textbook", category: "study")

    get todos_path, params: { category: "work" }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Write report")
    expect(response.body).not_to include("Read textbook")
  end

  it "shows all todos when no category param is given" do
    Todo.create!(description: "Write report", category: "work")
    Todo.create!(description: "Read textbook", category: "study")

    get todos_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Write report")
    expect(response.body).to include("Read textbook")
  end
end
