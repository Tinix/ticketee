# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Projects', type: :request do
  it 'handles a missing project correctly' do
    get project_path('not-here')

    expect(response).to redirect_to(projects_path)
    expect(flash[:alert]).to eq 'The project you were looking for could not be found.'
  end
end
