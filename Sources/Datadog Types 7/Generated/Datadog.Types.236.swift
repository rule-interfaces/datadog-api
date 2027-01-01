import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerConfiguration: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerConfiguration.TypeValue.sensitiveDataScannerConfiguration)
        public let type: Datadog.SensitiveDataScannerConfiguration.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .sensitiveDataScannerConfiguration
        }

        private init(type: Datadog.SensitiveDataScannerConfiguration.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerConfiguration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerConfiguration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerConfiguration = "sensitive_data_scanner_configuration"
    }
}
