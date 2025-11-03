# Template Chef para gerar arquivo de configuração
#
# Este template pode ser usado para gerar arquivos de configuração
# dinamicamente em um cookbook Chef

template '/etc/myapp/config.conf' do
  source 'config.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    database_host: node['myapp']['database_host'],
    database_port: node['myapp']['database_port'],
    app_name: node['myapp']['app_name'],
    log_level: node['myapp']['log_level']
  )
  action :create
end