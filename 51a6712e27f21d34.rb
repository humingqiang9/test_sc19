# Recurso Chef para gestionar archivos
#
# Este recurso permite crear, actualizar o eliminar archivos en el sistema

file '/tmp/example.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de recurso file para eliminar un archivo
file '/tmp/unwanted_file.txt' do
  action :delete
end

# Ejemplo de recurso file para crear directorios
directory '/tmp/chef_managed_dir' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Ejemplo de recurso file con condiciones
file '/tmp/conditional_file.txt' do
  content 'Este archivo se crea condicionalmente'
  only_if { ::File.exist?('/tmp/condition_met') }
  action :create
end