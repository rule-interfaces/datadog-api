public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpsertRowsRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.BatchUpsertRowsRequestData.TypeValue
        public var attributes: Datadog.BatchUpsertRowsRequestDataAttributes?

        public init(id: String, attributes: Datadog.BatchUpsertRowsRequestDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .row
        }

        private init(id: String, type: Datadog.BatchUpsertRowsRequestData.TypeValue, attributes: Datadog.BatchUpsertRowsRequestDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.BatchUpsertRowsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BatchUpsertRowsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case row
    }
}
