-- Create a replication role for the standby server to connect with
CREATE ROLE replicator WITH REPLICATION
LOGIN
PASSWORD 'rppass';
