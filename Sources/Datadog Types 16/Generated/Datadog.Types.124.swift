public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DdsqlTabularQueryResponseAttributes
        public var id: String
        public let type: Datadog.DdsqlTabularQueryResponseData.TypeValue

        public init(attributes: Datadog.DdsqlTabularQueryResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ddsqlQueryResponse
        }

        private init(attributes: Datadog.DdsqlTabularQueryResponseAttributes, id: String, type: Datadog.DdsqlTabularQueryResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DdsqlTabularQueryResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DdsqlTabularQueryResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ddsqlQueryResponse = "ddsql_query_response"
    }
}
