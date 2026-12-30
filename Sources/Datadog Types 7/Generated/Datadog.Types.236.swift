import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRule: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerRule.TypeValue.sensitiveDataScannerRule)
        public let type: Datadog.SensitiveDataScannerRule.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .sensitiveDataScannerRule
        }

        private init(type: Datadog.SensitiveDataScannerRule.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerRule = "sensitive_data_scanner_rule"
    }
}
