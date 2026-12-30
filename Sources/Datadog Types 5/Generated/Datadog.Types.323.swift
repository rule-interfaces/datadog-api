public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineWebsocketSourceTlsWithClientCert: Hashable, Sendable, JSON.Coded {
        public var crtFile: String
        public let mode: Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert.Mode
        public var caFile: String?
        public var keyFile: String?
        public var keyPassKey: String?

        public init(crtFile: String, caFile: String? = nil, keyFile: String? = nil, keyPassKey: String? = nil) {
            self.crtFile = crtFile
            self.caFile = caFile
            self.keyFile = keyFile
            self.keyPassKey = keyPassKey
            self.mode = .withClientCert
        }

        private init(crtFile: String, mode: Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert.Mode, caFile: String?, keyFile: String?, keyPassKey: String?) {
            self.crtFile = crtFile
            self.mode = mode
            self.caFile = caFile
            self.keyFile = keyFile
            self.keyPassKey = keyPassKey
        }
    }
}

extension Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert.Mode {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case withClientCert = "with_client_cert"
    }
}
