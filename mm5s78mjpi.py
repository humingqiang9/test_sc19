import subprocess
import os
import pwd
import grp
from typing import List, Dict, Optional


class Puppet:
    """
    Clase Puppet para gestionar usuarios del sistema.
    Permite crear, eliminar, modificar y listar usuarios del sistema.
    """
    
    def __init__(self):
        """Inicializa la clase Puppet."""
        pass
    
    def crear_usuario(self, nombre_usuario: str, contraseña: str = None, grupo: str = None) -> bool:
        """
        Crea un nuevo usuario en el sistema.
        
        Args:
            nombre_usuario: Nombre del nuevo usuario
            contraseña: Contraseña para el usuario (opcional)
            grupo: Grupo principal para el usuario (opcional)
        
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd = ["sudo", "useradd"]
            
            if grupo:
                cmd.extend(["-g", grupo])
            
            cmd.append(nombre_usuario)
            
            subprocess.run(cmd, check=True)
            
            if contraseña:
                # Cambiar la contraseña del usuario
                cmd_pass = f"echo '{nombre_usuario}:{contraseña}' | sudo chpasswd"
                subprocess.run(cmd_pass, shell=True, check=True)
            
            return True
        except subprocess.CalledProcessError:
            return False
    
    def eliminar_usuario(self, nombre_usuario: str, eliminar_home: bool = False) -> bool:
        """
        Elimina un usuario del sistema.
        
        Args:
            nombre_usuario: Nombre del usuario a eliminar
            eliminar_home: Si es True, también elimina el directorio home del usuario
        
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd = ["sudo", "userdel"]
            
            if eliminar_home:
                cmd.append("-r")
            
            cmd.append(nombre_usuario)
            
            subprocess.run(cmd, check=True)
            
            return True
        except subprocess.CalledProcessError:
            return False
    
    def listar_usuarios(self) -> List[str]:
        """
        Lista todos los usuarios del sistema.
        
        Returns:
            List[str]: Lista de nombres de usuarios
        """
        usuarios = []
        for usuario in pwd.getpwall():
            usuarios.append(usuario.pw_name)
        return usuarios
    
    def obtener_info_usuario(self, nombre_usuario: str) -> Optional[Dict]:
        """
        Obtiene información detallada de un usuario específico.
        
        Args:
            nombre_usuario: Nombre del usuario a consultar
        
        Returns:
            Dict: Información del usuario o None si no existe
        """
        try:
            info_usuario = pwd.getpwnam(nombre_usuario)
            return {
                'nombre': info_usuario.pw_name,
                'uid': info_usuario.pw_uid,
                'gid': info_usuario.pw_gid,
                'home': info_usuario.pw_dir,
                'shell': info_usuario.pw_shell,
                'nombre_completo': info_usuario.pw_gecos
            }
        except KeyError:
            return None
    
    def agregar_al_grupo(self, nombre_usuario: str, nombre_grupo: str) -> bool:
        """
        Agrega un usuario a un grupo específico.
        
        Args:
            nombre_usuario: Nombre del usuario
            nombre_grupo: Nombre del grupo
        
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd = ["sudo", "usermod", "-aG", nombre_grupo, nombre_usuario]
            subprocess.run(cmd, check=True)
            return True
        except subprocess.CalledProcessError:
            return False
    
    def cambiar_contrasena(self, nombre_usuario: str, nueva_contrasena: str) -> bool:
        """
        Cambia la contraseña de un usuario.
        
        Args:
            nombre_usuario: Nombre del usuario
            nueva_contrasena: Nueva contraseña
        
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd_pass = f"echo '{nombre_usuario}:{nueva_contrasena}' | sudo chpasswd"
            subprocess.run(cmd_pass, shell=True, check=True)
            return True
        except subprocess.CalledProcessError:
            return False
    
    def verificar_usuario_existe(self, nombre_usuario: str) -> bool:
        """
        Verifica si un usuario existe en el sistema.
        
        Args:
            nombre_usuario: Nombre del usuario a verificar
        
        Returns:
            bool: True si el usuario existe, False en caso contrario
        """
        try:
            pwd.getpwnam(nombre_usuario)
            return True
        except KeyError:
            return False