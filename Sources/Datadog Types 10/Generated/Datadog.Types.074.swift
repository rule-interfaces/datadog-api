public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatastoreData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DatastoreData.TypeValue
        public var attributes: Datadog.DatastoreDataAttributes?
        public var id: String?

        public init(attributes: Datadog.DatastoreDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .datastores
        }

        private init(type: Datadog.DatastoreData.TypeValue, attributes: Datadog.DatastoreDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DatastoreData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatastoreData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datastores
    }
}
