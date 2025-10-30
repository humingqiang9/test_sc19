import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Método para conectar al dispositivo
    func connect() async throws
    
    /// Método para desconectar del dispositivo
    func disconnect()
    
    /// Método para verificar si el dispositivo está disponible
    func isAvailable() async throws -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() async throws -> Bool {
        // Por defecto, se asume que un dispositivo conectado está disponible
        return isConnected
    }
}