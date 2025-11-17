# Recipe to install curl package
#
# Cookbook Name:: my_cookbook
# Recipe:: default

# Install curl package
package 'curl' do
  action :install
end

# Log completion
log 'Curl installation completed' do
  level :info
end