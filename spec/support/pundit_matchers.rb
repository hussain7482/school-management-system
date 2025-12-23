# Helper module for testing Pundit policies
module PunditMatchers
  def permissions(*actions, &block)
    actions.each do |action|
      describe "##{action}" do
        let(:action_name) { action }
        instance_eval(&block)
      end
    end
  end
end

RSpec.configure do |config|
  config.extend PunditMatchers, type: :policy
end
