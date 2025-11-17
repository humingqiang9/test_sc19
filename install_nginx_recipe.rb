# Chef Recipe for Installing Nginx
#
# This recipe installs the nginx web server package
# Cookbook:: web_server
# Recipe:: nginx_install

# Install nginx package
package 'nginx' do
  action :install
  notifies :start, 'service[nginx]', :immediately
end

# Enable and start nginx service
service 'nginx' do
  action [:enable, :start]
  supports :status => true, :restart => true, :reload => true
end

# Notify completion
log 'Nginx installation and service startup completed' do
  level :info
end