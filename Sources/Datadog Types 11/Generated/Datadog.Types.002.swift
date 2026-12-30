public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpScanOptionsData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.GcpScanOptionsData.TypeValue
        public var attributes: Datadog.GcpScanOptionsDataAttributes?

        public init(id: String, attributes: Datadog.GcpScanOptionsDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .gcpScanOptions
        }

        private init(id: String, type: Datadog.GcpScanOptionsData.TypeValue, attributes: Datadog.GcpScanOptionsDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GcpScanOptionsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GcpScanOptionsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpScanOptions = "gcp_scan_options"
    }
}
