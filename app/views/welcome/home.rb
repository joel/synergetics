# frozen_string_literal: true

module Views
  module Welcome
    class Home < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            div class: "flex flex-col gap-6 md:flex-row md:items-center md:justify-between" do
              div do
                p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                  text "Synergetics Hub"
                end
                h1 class: "mt-2 text-4xl font-semibold tracking-tight sm:text-5xl" do
                  text "Welcome home"
                end
                p class: "mt-3 text-sm text-[var(--ha-muted)]" do
                  text "Keep posts and people aligned with a clean, focused workspace."
                end
              end
              div class: "flex flex-wrap gap-2" do
                link_to "View posts", posts_path, class: "ha-button ha-button-primary"
                link_to "View users", users_path, class: "ha-button ha-button-secondary" if allowed_to?(:index?, ::User)
              end
            end
          end

          div class: "grid gap-4 md:grid-cols-2" do
            div class: "ha-card p-6 ha-rise", style: "animation-delay: 80ms;" do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Posts"
              end
              h2 class: "mt-2 text-2xl font-semibold" do
                text "Share updates"
              end
              p class: "mt-3 text-sm text-[var(--ha-muted)]" do
                text "Create and manage posts that keep your team in the loop."
              end
              div class: "mt-5 flex flex-wrap gap-2" do
                link_to "New post", new_post_path, class: "ha-button ha-button-primary" if allowed_to?(:new?, ::Post)
                link_to "Browse", posts_path, class: "ha-button ha-button-secondary"
              end
            end

            if allowed_to?(:index?, ::User)
              div class: "ha-card p-6 ha-rise", style: "animation-delay: 160ms;" do
                p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                  text "Users"
                end
                h2 class: "mt-2 text-2xl font-semibold" do
                  text "Stay connected"
                end
                p class: "mt-3 text-sm text-[var(--ha-muted)]" do
                  text "Manage who owns and contributes to the latest updates."
                end
                div class: "mt-5 flex flex-wrap gap-2" do
                  link_to "New user", new_user_path, class: "ha-button ha-button-primary"
                  link_to "Browse", users_path, class: "ha-button ha-button-secondary"
                end
              end
            end

            if rodauth.logged_in?
              div class: "ha-card p-6 ha-rise", style: "animation-delay: 240ms;" do
                p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                  text "Security"
                end
                h2 class: "mt-2 text-2xl font-semibold" do
                  text "Add a passkey"
                end
                p class: "mt-3 text-sm text-[var(--ha-muted)]" do
                  text "Register a passkey per device for faster, safer sign-ins."
                end
                div class: "mt-5 flex flex-wrap gap-2" do
                  link_to "Add passkey", rodauth.webauthn_setup_path, class: "ha-button ha-button-primary"
                  link_to "Manage passkeys", rodauth.webauthn_remove_path, class: "ha-button ha-button-secondary" if rodauth.webauthn_setup?
                end
              end
            else
              div class: "ha-card p-6 ha-rise", style: "animation-delay: 240ms;" do
                p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                  text "Access"
                end
                h2 class: "mt-2 text-2xl font-semibold" do
                  text "Sign in faster"
                end
                p class: "mt-3 text-sm text-[var(--ha-muted)]" do
                  text "Use a one-time email link or a passkey to access your workspace."
                end
                div class: "mt-5 flex flex-wrap gap-2" do
                  link_to "Sign in", rodauth.login_path, class: "ha-button ha-button-primary"
                  link_to "Create account", rodauth.create_account_path, class: "ha-button ha-button-secondary"
                end
              end
            end
          end
        end
      end
    end
  end
end
