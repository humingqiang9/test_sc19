# Chef Recipe - Random Package Installation
# Randomly generated recipe file
# Installs the 'git' package

package 'git' do
  action :install
  version '1:2.34.1-1ubuntu1.10'  # Example version, will install latest available if not specified
end

# Verify installation
execute 'verify-git-installation' do
  command 'git --version'
  action :run
end

# Log successful installation
log 'Git package has been successfully installed' do
  level :info
end