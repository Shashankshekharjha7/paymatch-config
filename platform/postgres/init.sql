-- Gives each service its own database and its own user.
-- Postgres runs this file once, when its data folder is empty.

-- Read the passwords from the container's environment, so none are written here.
\getenv billing_password BILLING_DB_PASSWORD
\getenv connector_password CONNECTOR_DB_PASSWORD
\getenv recon_password RECON_DB_PASSWORD

CREATE USER billing_user PASSWORD :'billing_password';
CREATE USER connector_user PASSWORD :'connector_password';
CREATE USER recon_user PASSWORD :'recon_password';

CREATE DATABASE billing_db OWNER billing_user;
CREATE DATABASE connector_db OWNER connector_user;
CREATE DATABASE recon_db OWNER recon_user;

-- Postgres lets every user connect to every database by default.
-- Remove that, so only the owner (and the admin) can get in.
REVOKE CONNECT ON DATABASE billing_db FROM PUBLIC;
REVOKE CONNECT ON DATABASE connector_db FROM PUBLIC;
REVOKE CONNECT ON DATABASE recon_db FROM PUBLIC;
