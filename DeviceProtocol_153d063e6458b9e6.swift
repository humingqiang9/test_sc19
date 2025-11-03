import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Propiedad que indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Método para conectar al dispositivo
    func connect() throws
    
    /// Método para desconectar del dispositivo
    func disconnect()
    
    /// Método para verificar si el dispositivo está disponible
    func isAvailable() -> Bool
}

/// Posible implementación por defecto para algunos métodos
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return !isConnected
    }
}

/// Error que puede ocurrir durante la conexión
enum ConnectionError: Error {
    case deviceNotFound
    case connectionFailed
    case alreadyConnected
    case notConnected
}