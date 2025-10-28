# Chef recipe for installing a package
#
# This recipe installs a package using the package resource

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[git vim nano].each do |pkg|
  package pkg do
    action :install
  end
end

# Recipe can also handle conditional installation
package 'htop' do
  action :install
  not_if { node['platform'] == 'windows' } # Don't install on Windows
end