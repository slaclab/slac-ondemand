# Mounted at /etc/ood/config/apps/dashboard/initializers/session_store.rb.
#
# Keep dashboard sessions in the (encrypted) cookie instead of OOD's default FileStore under
# /var/tmp/<user>, which is local to each pod. Behind the Gateway, requests round-robin across
# replicas (no sticky sessions), so a FileStore session created on one replica is unknown on
# the next and every form POST fails its CSRF check (422).
Rails.application.config.session_store(:cookie_store, key: '_dashboard_session', secure: Rails.env.production?, same_site: :strict)
