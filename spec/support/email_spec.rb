# frozen_string_literal: true

#
# email_spec.rb
# Copyright (C) 2023 tinix <tinix@archlinux>
#
# Distributed under terms of the MIT license.
#
require 'email_spec'

# email_spec adds its delivery helpers to EmailSpec::Helpers from an
# ActionMailer on_load hook. Load ActionMailer first so the helpers are
# complete before RSpec includes them (Ruby 2.7 does not propagate modules
# included later into an already-included module).
ActionMailer::Base

require 'email_spec/rspec'
