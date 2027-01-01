import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerGroupItem.TypeValue.sensitiveDataScannerGroup)
        public let type: Datadog.SensitiveDataScannerGroupItem.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .sensitiveDataScannerGroup
        }

        private init(type: Datadog.SensitiveDataScannerGroupItem.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SensitiveDataScannerGroupItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGroupItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
