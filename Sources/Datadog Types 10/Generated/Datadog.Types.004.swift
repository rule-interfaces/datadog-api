public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppsDatastoreRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateAppsDatastoreRequestData.TypeValue
        public var attributes: Datadog.CreateAppsDatastoreRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.CreateAppsDatastoreRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .datastores
        }

        private init(type: Datadog.CreateAppsDatastoreRequestData.TypeValue, attributes: Datadog.CreateAppsDatastoreRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CreateAppsDatastoreRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateAppsDatastoreRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datastores
    }
}
