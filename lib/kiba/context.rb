module Kiba
  class Context
    def initialize(control)
      @control = control
    end

    def pre_process(&block)
      @control.pre_processes << {block: block}
    end

    def source(klass, *args, **kwargs)
      @control.sources << {klass: klass, args: args, kwargs: kwargs}
    end

    def transform(klass = nil, *args, **kwargs, &block)
      @control.transforms << {klass: klass, args: args, kwargs: kwargs, block: block}
    end

    def destination(klass, *args, **kwargs)
      @control.destinations << {klass: klass, args: args, kwargs: kwargs}
    end

    def post_process(&block)
      @control.post_processes << {block: block}
    end
  end
end
