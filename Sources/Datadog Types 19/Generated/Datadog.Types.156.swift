import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardPatternsResponseItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerStandardPatternsResponseItem.TypeValue.sensitiveDataScannerStandardPattern)
        public let type: Datadog.SensitiveDataScannerStandardPatternsResponseItem.TypeValue
        public var attributes: Datadog.SensitiveDataScannerStandardPatternAttributes?
        public var id: String?

        public init(attributes: Datadog.SensitiveDataScannerStandardPatternAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .sensitiveDataScannerStandardPattern
        }

        private init(type: Datadog.SensitiveDataScannerStandardPatternsResponseItem.TypeValue, attributes: Datadog.SensitiveDataScannerStandardPatternAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerStandardPatternsResponseItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerStandardPatternsResponseItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerStandardPattern = "sensitive_data_scanner_standard_pattern"
    }
}
