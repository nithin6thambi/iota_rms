module ApplicationHelper
    def active_class(path)
        current_page?(path) ? "active" : ""
    end

    def active_parent_controller(*controllers)
        controllers.map(&:to_s).include?(controller_name) ? "active open" : ""
    end

    def active_controller?(name)
        controller_name == name ? "active" : ""
    end
end
