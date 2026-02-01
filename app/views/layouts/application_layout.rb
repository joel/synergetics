# frozen_string_literal: true

module Views
  module Layouts
    class ApplicationLayout < Views::Base
      include Phlex::Rails::Layout

      def view_template(&)
        doctype
        html do
          head do
            title { text(content_for(:title) || "Synergetics") }
            meta name: "viewport", content: "width=device-width,initial-scale=1"
            meta name: "apple-mobile-web-app-capable", content: "yes"
            meta name: "application-name", content: "Synergetics"
            meta name: "mobile-web-app-capable", content: "yes"
            csrf_meta_tags
            csp_meta_tag
            yield :head

            # Enable PWA manifest for installable apps (make sure to enable in config/routes.rb too!)
            # tag.link rel: "manifest", href: pwa_manifest_path(format: :json)

            link rel: "icon", href: "/icon.png", type: "image/png"
            link rel: "icon", href: "/icon.svg", type: "image/svg+xml"
            link rel: "apple-touch-icon", href: "/icon.png"

            # Includes all stylesheet files in app/assets/stylesheets
            stylesheet_link_tag :app, "data-turbo-track": "reload"
            javascript_importmap_tags
          end

          body class: "min-h-screen bg-[var(--ha-bg)] text-[var(--ha-text)] antialiased", data: { controller: "theme" } do
            render_flash_toasts

            div class: "flex min-h-screen" do
              render_sidebar
              main class: "relative flex-1 overflow-hidden" do
                div class: "pointer-events-none absolute inset-0" do
                  div class: "absolute -right-32 -top-32 h-80 w-80 rounded-full bg-[var(--ha-accent)] opacity-20 blur-3xl"
                  div class: "absolute -bottom-20 left-12 h-72 w-72 rounded-full bg-[var(--ha-accent-2)] opacity-10 blur-3xl"
                end

                div class: "relative px-6 py-8 sm:px-10" do
                  div(class: "mx-auto max-w-5xl ha-fade-in", &)
                end
              end
            end
          end
        end
      end

      private

      def render_flash_toasts
        return unless flash.any?

        div class: "pointer-events-none fixed right-6 top-6 z-50 flex w-full max-w-sm flex-col gap-3" do
          flash.each do |type, message|
            if type.to_s == "notice"
              div data: { controller: "toast", toast_timeout_value: "4000" },
                  class: "pointer-events-auto flex items-start gap-3 rounded-2xl border border-emerald-300/30 bg-[linear-gradient(140deg,rgba(16,185,129,0.12),rgba(15,23,42,0.92))] p-4 text-emerald-100 shadow-[0_18px_45px_-30px_rgba(16,185,129,0.6)] transition-all duration-300 ease-out" do
                div class: "flex h-9 w-9 items-center justify-center rounded-xl bg-emerald-400/20 text-emerald-200" do
                  svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                    icon.path d: "M6 10.5l2.3 2.3L14.5 6.5", stroke: "currentColor", stroke_width: "1.7", stroke_linecap: "round",
                              stroke_linejoin: "round"
                  end
                end
                div class: "min-w-0 flex-1" do
                  p class: "text-sm font-semibold" do
                    text "All set"
                  end
                  p class: "mt-1 text-sm text-emerald-100/80" do
                    text message
                  end
                end
                button type: "button",
                       data: { action: "toast#dismiss" },
                       class: "flex h-7 w-7 items-center justify-center rounded-full text-emerald-100/80 transition hover:bg-emerald-200/10 hover:text-emerald-100",
                       aria_label: "Dismiss notification" do
                  svg class: "h-3.5 w-3.5", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                    icon.path d: "M6 6l8 8M14 6l-8 8", stroke: "currentColor", stroke_width: "1.6", stroke_linecap: "round"
                  end
                end
              end
            else
              div data: { controller: "toast", toast_timeout_value: "4500" },
                  class: "pointer-events-auto flex items-start gap-3 rounded-2xl border border-rose-300/30 bg-[linear-gradient(140deg,rgba(244,63,94,0.12),rgba(15,23,42,0.92))] p-4 text-rose-100 shadow-[0_18px_45px_-30px_rgba(244,63,94,0.6)] transition-all duration-300 ease-out" do
                div class: "flex h-9 w-9 items-center justify-center rounded-xl bg-rose-400/20 text-rose-200" do
                  svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                    icon.path d: "M10 6v5M10 14.2v.2", stroke: "currentColor", stroke_width: "1.7", stroke_linecap: "round"
                    icon.circle cx: "10", cy: "10", r: "6.8", stroke: "currentColor", stroke_width: "1.5"
                  end
                end
                div class: "min-w-0 flex-1" do
                  p class: "text-sm font-semibold" do
                    text "Action needed"
                  end
                  p class: "mt-1 text-sm text-rose-100/80" do
                    text message
                  end
                end
                button type: "button",
                       data: { action: "toast#dismiss" },
                       class: "flex h-7 w-7 items-center justify-center rounded-full text-rose-100/80 transition hover:bg-rose-200/10 hover:text-rose-100",
                       aria_label: "Dismiss notification" do
                  svg class: "h-3.5 w-3.5", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                    icon.path d: "M6 6l8 8M14 6l-8 8", stroke: "currentColor", stroke_width: "1.6", stroke_linecap: "round"
                  end
                end
              end
            end
          end
        end
      end

      def render_sidebar
        nav_base = "ha-nav-item flex items-center gap-3 rounded-2xl px-3 py-2.5 text-sm font-medium text-[var(--ha-panel-muted)] transition hover:bg-white/10 hover:text-[var(--ha-panel-text)]"
        nav_active = "bg-white/15 text-[var(--ha-panel-text)] shadow-[inset_0_0_0_1px_rgba(255,255,255,0.08)]"
        home_active = current_page?(root_path)
        posts_active = controller_name == "posts"
        users_active = controller_name == "users"

        details class: "ha-nav flex h-screen flex-shrink-0 flex-col overflow-hidden bg-[linear-gradient(180deg,var(--ha-panel),var(--ha-panel-strong))] text-[var(--ha-panel-text)] shadow-[18px_0_45px_-30px_rgba(15,23,42,0.7)]",
                open: true do
          summary class: "flex cursor-pointer items-center justify-between gap-3 px-4 pb-3 pt-4", aria_label: "Toggle menu" do
            div class: "ha-nav-brand flex items-center gap-3" do
              div class: "flex h-10 w-10 items-center justify-center rounded-2xl bg-white/10 text-lg font-semibold text-white" do
                text "S"
              end
              span class: "ha-nav-label text-base font-semibold tracking-tight text-[var(--ha-panel-text)]" do
                text "Synergetics"
              end
            end
            span class: "ha-nav-toggle flex h-9 w-9 items-center justify-center rounded-xl bg-white/10 text-white/70" do
              svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                icon.path d: "M12 5l-5 5 5 5", stroke: "currentColor", stroke_width: "1.7", stroke_linecap: "round", stroke_linejoin: "round"
              end
            end
          end

          div class: "ha-nav-body flex h-full flex-1 flex-col" do
            div class: "px-3" do
              div class: "ha-nav-label mb-3 px-2 text-[0.65rem] font-semibold uppercase tracking-[0.2em] text-[var(--ha-panel-muted)]" do
                text "Main"
              end
              nav class: "space-y-1" do
                link_to root_path,
                        class: "#{nav_base} ha-rise #{nav_active if home_active}",
                        style: "animation-delay: 40ms;",
                        aria: { current: (home_active ? "page" : nil) } do
                  span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                    svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                      icon.path d: "M3 9.5L10 4l7 5.5V16a1 1 0 0 1-1 1h-4v-5H8v5H4a1 1 0 0 1-1-1V9.5z", stroke: "currentColor", stroke_width: "1.5",
                                stroke_linejoin: "round"
                    end
                  end
                  span class: "ha-nav-label" do
                    text "Overview"
                  end
                end

                link_to posts_path,
                        class: "#{nav_base} ha-rise #{nav_active if posts_active}",
                        style: "animation-delay: 80ms;",
                        aria: { current: (posts_active ? "page" : nil) } do
                  span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                    svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                      icon.path d: "M6 4h8M6 8h8M6 12h5", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                      icon.rect x: "3", y: "3", width: "14", height: "14", rx: "3", stroke: "currentColor", stroke_width: "1.5"
                    end
                  end
                  span class: "ha-nav-label" do
                    text "Posts"
                  end
                end

                if allowed_to?(:index?, ::User)
                  link_to users_path,
                          class: "#{nav_base} ha-rise #{nav_active if users_active}",
                          style: "animation-delay: 120ms;",
                          aria: { current: (users_active ? "page" : nil) } do
                    span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                      svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                        icon.path d: "M6.5 14.5c.9-1.3 2.2-2 3.5-2s2.6.7 3.5 2", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                        icon.circle cx: "10", cy: "7", r: "3", stroke: "currentColor", stroke_width: "1.5"
                        icon.rect x: "3", y: "3", width: "14", height: "14", rx: "3", stroke: "currentColor", stroke_width: "1.5"
                      end
                    end
                    span class: "ha-nav-label" do
                      text "Users"
                    end
                  end
                end
              end
            end

            div class: "mt-auto px-3 pb-4 pt-6" do
              div class: "border-t border-white/10 pt-4" do
                div class: "ha-nav-label mb-3 px-2 text-[0.65rem] font-semibold uppercase tracking-[0.2em] text-[var(--ha-panel-muted)]" do
                  text "Quick Actions"
                end
                div class: "space-y-1" do
                  if allowed_to?(:new?, ::Post)
                    link_to new_post_path,
                            class: "#{nav_base} ha-rise",
                            style: "animation-delay: 160ms;" do
                      span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                        svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                          icon.path d: "M10 4v12M4 10h12", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                        end
                      end
                      span class: "ha-nav-label" do
                        text "New post"
                      end
                    end
                  end

                  if allowed_to?(:new?, ::User)
                    link_to new_user_path,
                            class: "#{nav_base} ha-rise",
                            style: "animation-delay: 200ms;" do
                      span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                        svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                          icon.path d: "M10 5.5v9M5.5 10h9", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                        end
                      end
                      span class: "ha-nav-label" do
                        text "New user"
                      end
                    end
                  end

                  button type: "button",
                         class: "ha-nav-item ha-rise flex w-full items-center gap-3 rounded-2xl px-3 py-2.5 text-sm font-medium text-[var(--ha-panel-muted)] transition hover:bg-white/10 hover:text-[var(--ha-panel-text)]",
                         style: "animation-delay: 240ms;",
                         data: { action: "theme#toggle" },
                         aria_label: "Toggle dark mode" do
                    span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                      svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true", data: { theme_target: "iconLight" } do |icon|
                        icon.path d: "M10 4V2M10 18v-2M4.7 4.7l1.4 1.4M13.9 13.9l1.4 1.4M2 10h2M16 10h2M4.7 15.3l1.4-1.4M13.9 6.1l1.4-1.4",
                                  stroke: "currentColor", stroke_width: "1.4", stroke_linecap: "round"
                        icon.circle cx: "10", cy: "10", r: "3.2", stroke: "currentColor", stroke_width: "1.4"
                      end
                      svg class: "h-4 w-4 hidden", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true", data: { theme_target: "iconDark" } do |icon|
                        icon.path d: "M14.8 12.8A6.2 6.2 0 0 1 7.2 5.2a6.8 6.8 0 1 0 7.6 7.6z",
                                  stroke: "currentColor", stroke_width: "1.4", stroke_linejoin: "round"
                      end
                    end
                    span class: "ha-nav-label", data: { theme_target: "label" } do
                      text "Dark mode"
                    end
                  end

                  div class: "mt-4 border-t border-white/10 pt-4" do
                    div class: "ha-nav-label mb-3 px-2 text-[0.65rem] font-semibold uppercase tracking-[0.2em] text-[var(--ha-panel-muted)]" do
                      text "Account"
                    end
                    div class: "space-y-1" do
                      if rodauth.logged_in?
                        link_to account_path,
                                class: "#{nav_base} ha-rise",
                                style: "animation-delay: 260ms;" do
                          span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                            svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                              icon.circle cx: "10", cy: "7", r: "3", stroke: "currentColor", stroke_width: "1.5"
                              icon.path d: "M4.5 16.5c1-2.5 3.2-4 5.5-4s4.5 1.5 5.5 4",
                                        stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                            end
                          end
                          span class: "ha-nav-label" do
                            text "My account"
                          end
                        end

                        link_to rodauth.webauthn_setup_path,
                                class: "#{nav_base} ha-rise",
                                style: "animation-delay: 300ms;" do
                          span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                            svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                              icon.path d: "M5 9.5c0-2.5 2-4.5 5-4.5s5 2 5 4.5-2 4.5-5 4.5S5 12 5 9.5z",
                                        stroke: "currentColor", stroke_width: "1.5"
                              icon.path d: "M10 7v5M7.5 9.5h5", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                            end
                          end
                          span class: "ha-nav-label" do
                            text "Add passkey"
                          end
                        end

                        if rodauth.webauthn_setup?
                          link_to rodauth.webauthn_remove_path,
                                  class: "#{nav_base} ha-rise",
                                  style: "animation-delay: 340ms;" do
                            span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                              svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                                icon.path d: "M6 10h8", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                                icon.rect x: "3", y: "3", width: "14", height: "14", rx: "3", stroke: "currentColor", stroke_width: "1.5"
                              end
                            end
                            span class: "ha-nav-label" do
                              text "Manage passkeys"
                            end
                          end
                        end

                        button_to rodauth.logout_path,
                                  method: :post,
                                  form: { class: "w-full" },
                                  class: "#{nav_base} ha-rise w-full text-left",
                                  style: "animation-delay: 380ms;" do
                          span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                            svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                              icon.path d: "M7 5h6a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2H7",
                                        stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                              icon.path d: "M8 10h8M12.5 6.5 16 10l-3.5 3.5",
                                        stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round", stroke_linejoin: "round"
                            end
                          end
                          span class: "ha-nav-label" do
                            text "Sign out"
                          end
                        end
                      else
                        link_to rodauth.login_path,
                                class: "#{nav_base} ha-rise",
                                style: "animation-delay: 300ms;" do
                          span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                            svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                              icon.path d: "M7 5h6a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2H7",
                                        stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                              icon.path d: "M12.5 10H4M7.5 6.5 4 10l3.5 3.5",
                                        stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round", stroke_linejoin: "round"
                            end
                          end
                          span class: "ha-nav-label" do
                            text "Sign in"
                          end
                        end

                        link_to rodauth.create_account_path,
                                class: "#{nav_base} ha-rise",
                                style: "animation-delay: 340ms;" do
                          span class: "flex h-8 w-8 items-center justify-center rounded-xl bg-white/10" do
                            svg class: "h-4 w-4", viewBox: "0 0 20 20", fill: "none", aria_hidden: "true" do |icon|
                              icon.path d: "M10 5v10M5 10h10", stroke: "currentColor", stroke_width: "1.5", stroke_linecap: "round"
                              icon.rect x: "3", y: "3", width: "14", height: "14", rx: "3", stroke: "currentColor", stroke_width: "1.5"
                            end
                          end
                          span class: "ha-nav-label" do
                            text "Create account"
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
