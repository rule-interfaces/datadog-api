public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.McpScanRequestDataAttributes
        public let type: Datadog.McpScanRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.McpScanRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .mcpscanrequest
        }

        private init(attributes: Datadog.McpScanRequestDataAttributes, type: Datadog.McpScanRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.McpScanRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.McpScanRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpscanrequest
    }
}
