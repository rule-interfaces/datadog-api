public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMtlsServerTls: Hashable, Sendable, JSON.Coded {
        public var crtFile: String
        public var caFile: String?
        public var keyFile: String?
        public var keyPassKey: String?
        public var verifyCertificate: Bool?

        public init(crtFile: String, caFile: String? = nil, keyFile: String? = nil, keyPassKey: String? = nil, verifyCertificate: Bool? = nil) {
            self.crtFile = crtFile
            self.caFile = caFile
            self.keyFile = keyFile
            self.keyPassKey = keyPassKey
            self.verifyCertificate = verifyCertificate
        }
    }
}
