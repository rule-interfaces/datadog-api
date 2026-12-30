import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardPattern: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerStandardPattern.TypeValue.sensitiveDataScannerStandardPattern)
        public let type: Datadog.SensitiveDataScannerStandardPattern.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .sensitiveDataScannerStandardPattern
        }

        private init(type: Datadog.SensitiveDataScannerStandardPattern.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerStandardPattern.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerStandardPattern {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerStandardPattern = "sensitive_data_scanner_standard_pattern"
    }
}
