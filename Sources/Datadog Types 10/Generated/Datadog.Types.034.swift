public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryFetchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DdsqlTabularQueryFetchRequestAttributes
        public let type: Datadog.DdsqlTabularQueryFetchRequestData.TypeValue

        public init(attributes: Datadog.DdsqlTabularQueryFetchRequestAttributes) {
            self.attributes = attributes
            self.type = .ddsqlQueryFetchRequest
        }

        private init(attributes: Datadog.DdsqlTabularQueryFetchRequestAttributes, type: Datadog.DdsqlTabularQueryFetchRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DdsqlTabularQueryFetchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DdsqlTabularQueryFetchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ddsqlQueryFetchRequest = "ddsql_query_fetch_request"
    }
}
