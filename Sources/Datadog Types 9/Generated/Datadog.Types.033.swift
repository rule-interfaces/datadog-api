public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRowsQueryRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BatchRowsQueryRequestData.TypeValue
        public var attributes: Datadog.BatchRowsQueryRequestDataAttributes?

        public init(attributes: Datadog.BatchRowsQueryRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .referenceTablesBatchRowsQuery
        }

        private init(type: Datadog.BatchRowsQueryRequestData.TypeValue, attributes: Datadog.BatchRowsQueryRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.BatchRowsQueryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BatchRowsQueryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTablesBatchRowsQuery = "reference-tables-batch-rows-query"
    }
}
