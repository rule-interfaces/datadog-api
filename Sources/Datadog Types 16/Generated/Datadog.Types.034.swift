public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DdsqlTabularQueryRequestAttributes
        public let type: Datadog.DdsqlTabularQueryRequestData.TypeValue

        public init(attributes: Datadog.DdsqlTabularQueryRequestAttributes) {
            self.attributes = attributes
            self.type = .ddsqlQueryRequest
        }

        private init(attributes: Datadog.DdsqlTabularQueryRequestAttributes, type: Datadog.DdsqlTabularQueryRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DdsqlTabularQueryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DdsqlTabularQueryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ddsqlQueryRequest = "ddsql_query_request"
    }
}
