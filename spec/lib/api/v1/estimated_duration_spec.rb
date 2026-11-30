# frozen_string_literal: true

#
# Copyright (C) 2026 - present Instructure, Inc.
#
# This file is part of Canvas.
#
# Canvas is free software: you can redistribute it and/or modify it under
# the terms of the GNU Affero General Public License as published by the Free
# Software Foundation, version 3 of the License.
#
# Canvas is distributed in the hope that it will be useful, but WITHOUT ANY
# WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
# A PARTICULAR PURPOSE. See the GNU Affero General Public License for more
# details.
#
# You should have received a copy of the GNU Affero General Public License along
# with this program. If not, see <http://www.gnu.org/licenses/>.

describe Api::V1::EstimatedDuration do
  include Api::V1::EstimatedDuration

  it "serializes fractional seconds from a persisted estimate" do
    assignment = assignment_model
    estimate = EstimatedDuration.create!(assignment:, minutes: "3.14159265")

    json = JSON.parse(estimated_duration_json(estimate.reload, nil, nil).to_json)
    expect(json["duration"]).to eq 188.495559
    expect(json["id"]).to eq estimate.id
  end
end
