import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroup: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerGroup.TypeValue.sensitiveDataScannerGroup)
        public let type: Datadog.SensitiveDataScannerGroup.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .sensitiveDataScannerGroup
        }

        private init(type: Datadog.SensitiveDataScannerGroup.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerGroup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
