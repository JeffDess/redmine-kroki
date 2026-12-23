# frozen_string_literal: true

require File.expand_path('../../../../test/test_helper', __dir__)

class DefaultSettingsTest < Redmine::HelperTest
  include ERB::Util

  MACRO = "{{kroki(graphviz)\ndigraph { a -> b }\n}}"

  setup do
    Setting.where(name: 'plugin_redmine_kroki').delete_all
    Setting.clear_cache
  end

  test 'macro renders when the settings were never saved' do
    html = textilizable(MACRO.dup)

    assert_includes html, '<svg'
    assert_includes html, 'class="kroki graphviz"'
  end

  test 'macro uses the default dark themes when the settings were never saved' do
    User.any_instance.stubs(:preference).returns(stub(theme: 'dark'))

    assert_includes textilizable(MACRO.dup), 'class="kroki dark graphviz"'
  end
end
