import Foundation

/// Protocolo que define los requisitos básicos para dispositivos conectables.
protocol ConnectableDevice: AnyObject {
    
    /// Identificador único del dispositivo.
    var deviceId: String { get }
    
    /// Nombre legible del dispositivo.
    var name: String { get set }
    
    /// Estado de conexión del dispositivo.
    var isConnected: Bool { get }
    
    /// Calidad de la señal (0.0 a 1.0).
    var signalStrength: Double { get }
    
    /// Intenta conectar el dispositivo.
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario.
    func connect() async throws -> Bool
    
    /// Desconecta el dispositivo.
    func disconnect()
    
    /// Envía datos al dispositivo.
    /// - Parameter data: Datos a enviar.
    /// - Throws: Error si el envío falla.
    func send(_ data: Data) async throws
    
    /// Recibe datos del dispositivo.
    /// - Returns: Datos recibidos.
    /// - Throws: Error si la recepción falla.
    func receive() async throws -> Data
    
    /// Obtiene información de diagnóstico del dispositivo.
    /// - Returns: Diccionario con información de estado.
    func getDiagnosticInfo() -> [String: Any]
}

/// Extensión con implementación por defecto para algunos métodos.
extension ConnectableDevice {
    
    /// Implementación por defecto para verificar si la señal es aceptable.
    var isSignalAcceptable: Bool {
        return signalStrength >= 0.3
    }
    
    /// Implementación por defecto para obtener diagnóstico básico.
    func getDiagnosticInfo() -> [String: Any] {
        return [
            "deviceId": deviceId,
            "name": name,
            "isConnected": isConnected,
            "signalStrength": signalStrength,
            "signalAcceptable": isSignalAcceptable
        ]
    }
}
