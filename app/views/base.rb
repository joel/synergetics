# frozen_string_literal: true

module Views
  class Base < Phlex::HTML
    extend Phlex::Rails::HelperMacros

    include Phlex::Rails::Helpers::ButtonTo
    include Phlex::Rails::Helpers::ContentFor
    include Phlex::Rails::Helpers::CSRFMetaTags
    include Phlex::Rails::Helpers::CSPMetaTag
    include Phlex::Rails::Helpers::CurrentPage
    include Phlex::Rails::Helpers::DOMID
    include Phlex::Rails::Helpers::FormWith
    include Phlex::Rails::Helpers::JavaScriptImportmapTags
    include Phlex::Rails::Helpers::JavaScriptIncludeTag
    include Phlex::Rails::Helpers::LinkTo
    include Phlex::Rails::Helpers::Pluralize
    include Phlex::Rails::Helpers::Routes
    include Phlex::Rails::Helpers::StyleSheetLinkTag

    register_value_helper :action_name
    register_value_helper :allowed_to?
    register_value_helper :controller_name
    register_value_helper :current_user
    register_value_helper :flash
    register_value_helper :notice
    register_value_helper :params
    register_value_helper :rodauth

    def text(content)
      plain(content)
    end

    def raw_html(content)
      raw safe(content.to_s)
    end

    %i[path circle rect].each do |element|
      define_method(element) do |**attributes, &block|
        svg_element(element, **attributes, &block)
      end
    end

    private

    def svg_element(name, **attributes, &)
      state = @_state
      return unless state&.should_render?

      buffer = state.buffer
      tag = name.to_s.tr("_", "-")

      if attributes.any?
        rendered_attributes = (Phlex::ATTRIBUTE_CACHE[attributes] ||= Phlex::SGML::Attributes.generate_attributes(attributes))

        if block_given?
          buffer << "<#{tag}" << rendered_attributes << ">"
          __yield_content__(&)
          buffer << "</#{tag}>"
        else
          buffer << "<#{tag}" << rendered_attributes << "></#{tag}>"
        end
      elsif block_given?
        buffer << "<#{tag}>"
        __yield_content__(&)
        buffer << "</#{tag}>"
      else
        buffer << "<#{tag}></#{tag}>"
      end

      nil
    end
  end
end
