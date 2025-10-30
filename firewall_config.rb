# Chef Recipe to Configure Firewall Rules
#
# This recipe sets up basic firewall rules using the iptables cookbook
# or custom resources for common firewall configurations.

# Example: Allow SSH access
# This rule allows incoming SSH connections on port 22
iptables_rule 'allow_ssh' do
  rule '-p tcp --dport 22 -j ACCEPT'
  action :create
end

# Example: Allow HTTP access
# This rule allows incoming HTTP connections on port 80
iptables_rule 'allow_http' do
  rule '-p tcp --dport 80 -j ACCEPT'
  action :create
end

# Example: Allow HTTPS access
# This rule allows incoming HTTPS connections on port 443
iptables_rule 'allow_https' do
  rule '-p tcp --dport 443 -j ACCEPT'
  action :create
end

# Example: Block all other incoming connections by default
# This rule should be placed at the end to ensure other rules take precedence
iptables_rule 'block_other_incoming' do
  rule '-j DROP'
  chain 'INPUT'
  table 'filter'
  action :create
end

# Alternative approach using a more specific firewall cookbook resource
# This example assumes you're using a firewall cookbook like 'firewall'
# 
# firewall 'default' do
#   action :enable
# end
# 
# firewall_rule 'ssh' do
#   port 22
#   protocol :tcp
#   direction :in
#   source '0.0.0.0/0'  # In production, limit this to specific IPs
#   action :allow
# end
# 
# firewall_rule 'http' do
#   port 80
#   protocol :tcp
#   direction :in
#   action :allow
# end
# 
# firewall_rule 'https' do
#   port 443
#   protocol :tcp
#   direction :in
#   action :allow
# end