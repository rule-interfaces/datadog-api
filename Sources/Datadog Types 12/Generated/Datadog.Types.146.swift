public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.McpScanRequestResponseDataAttributes
        public var id: String
        public let type: Datadog.McpScanRequestResponseData.TypeValue

        public init(attributes: Datadog.McpScanRequestResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .mcpscanrequestresponse
        }

        private init(attributes: Datadog.McpScanRequestResponseDataAttributes, id: String, type: Datadog.McpScanRequestResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.McpScanRequestResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.McpScanRequestResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpscanrequestresponse
    }
}
