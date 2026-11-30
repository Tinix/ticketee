# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::Projects', type: :request do
  let(:project) { FactoryBot.create(:project) }

  context 'as a regular user' do
    before { login_as(FactoryBot.create(:user)) }

    it 'cannot create projects' do
      expect do
        post admin_projects_path, params: { project: { name: 'Sneaky' } }
      end.not_to change(Project, :count)
      expect(response).to redirect_to(root_path)
    end

    it 'cannot delete projects' do
      project
      expect { delete admin_project_path(project) }.not_to change(Project, :count)
    end
  end

  context 'as an admin' do
    before { login_as(FactoryBot.create(:user, :admin)) }

    it 'deletes a project together with its tickets and comments' do
      ticket = FactoryBot.create(:ticket, project: project)
      FactoryBot.create(:comment, ticket: ticket, author: ticket.author)

      delete admin_project_path(project)

      expect(response).to redirect_to(projects_path)
      expect(Project.count).to eq 0
      expect(Ticket.count).to eq 0
      expect(Comment.count).to eq 0
    end
  end
end
