# Chef recipe to install a package
# This is a basic example that installs the 'curl' package

package 'curl' do
  action :install
end

# You can customize this recipe to install any package you need
# For example, you could install multiple packages like this:
#
# %w[git vim curl wget].each do |pkg|
#   package pkg do
#     action :install
#   end
# end