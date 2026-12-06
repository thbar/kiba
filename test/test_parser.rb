require_relative "helper"

require_relative "support/test_rename_field_transform"

class DummyClass
end

class TestParser < Kiba::Test
  def test_source_definition
    control = Kiba.parse do
      source DummyClass, "has", "args"
    end

    assert_equal DummyClass, control.sources[0][:klass]
    assert_equal %w[has args], control.sources[0][:args]
  end

  def test_block_parsing_with_reference_to_outside_variable
    some_variable = Object.new

    control = Kiba.parse do
      source DummyClass, some_variable
    end

    assert_equal [some_variable], control.sources[0][:args]
  end

  def test_keyword_arguments_definition
    control = Kiba.parse do
      source DummyClass, "has", "args", some: "kwargs"
    end

    assert_equal %w[has args], control.sources[0][:args]
    assert_equal({some: "kwargs"}, control.sources[0][:kwargs])
  end

  def test_explicit_hash_stays_positional
    control = Kiba.parse do
      source DummyClass, {some: "hash"}
    end

    assert_equal [{some: "hash"}], control.sources[0][:args]
    assert_equal({}, control.sources[0][:kwargs])
  end

  def test_block_transform_definition
    control = Kiba.parse do
      transform { |row| row }
    end

    assert_instance_of Proc, control.transforms[0][:block]
  end

  def test_class_transform_definition
    control = Kiba.parse do
      transform TestRenameFieldTransform, :last_name, :name
    end

    assert_equal TestRenameFieldTransform, control.transforms[0][:klass]
    assert_equal [:last_name, :name], control.transforms[0][:args]
  end

  def test_destination_definition
    control = Kiba.parse do
      destination DummyClass, "has", "args"
    end

    assert_equal DummyClass, control.destinations[0][:klass]
    assert_equal %w[has args], control.destinations[0][:args]
  end

  def test_block_post_process_definition
    control = Kiba.parse do
      post_process {}
    end

    assert_instance_of Proc, control.post_processes[0][:block]
  end

  def test_block_pre_process_definition
    control = Kiba.parse do
      pre_process {}
    end

    assert_instance_of Proc, control.pre_processes[0][:block]
  end

  def test_config
    control = Kiba.parse do
      extend Kiba::DSLExtensions::Config

      config :context, key: "value", other_key: "other_value"
    end

    assert_equal({context: {
      key: "value",
      other_key: "other_value"
    }}, control.config)
  end

  def test_config_override
    control = Kiba.parse do
      extend Kiba::DSLExtensions::Config

      config :context, key: "value", other_key: "other_value"
      config :context, key: "new_value"
    end

    assert_equal({context: {
      key: "new_value",
      other_key: "other_value"
    }}, control.config)
  end
end
