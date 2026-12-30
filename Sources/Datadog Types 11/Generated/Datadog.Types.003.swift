public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpScanOptionsInputUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.GcpScanOptionsInputUpdateData.TypeValue
        public var attributes: Datadog.GcpScanOptionsInputUpdateDataAttributes?

        public init(id: String, attributes: Datadog.GcpScanOptionsInputUpdateDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .gcpScanOptions
        }

        private init(id: String, type: Datadog.GcpScanOptionsInputUpdateData.TypeValue, attributes: Datadog.GcpScanOptionsInputUpdateDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GcpScanOptionsInputUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GcpScanOptionsInputUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpScanOptions = "gcp_scan_options"
    }
}
