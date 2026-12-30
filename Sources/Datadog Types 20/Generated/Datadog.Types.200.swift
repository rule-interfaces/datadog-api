public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRowsQueryResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BatchRowsQueryResponseData.TypeValue
        public var id: String?
        public var relationships: Datadog.BatchRowsQueryResponseDataRelationships?

        public init(id: String? = nil, relationships: Datadog.BatchRowsQueryResponseDataRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .referenceTablesBatchRowsQuery
        }

        private init(type: Datadog.BatchRowsQueryResponseData.TypeValue, id: String?, relationships: Datadog.BatchRowsQueryResponseDataRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.BatchRowsQueryResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BatchRowsQueryResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTablesBatchRowsQuery = "reference-tables-batch-rows-query"
    }
}
