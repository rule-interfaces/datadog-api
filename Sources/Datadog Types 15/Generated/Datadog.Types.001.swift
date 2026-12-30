public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppsDatastoreRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpdateAppsDatastoreRequestData.TypeValue
        public var attributes: Datadog.UpdateAppsDatastoreRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.UpdateAppsDatastoreRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .datastores
        }

        private init(type: Datadog.UpdateAppsDatastoreRequestData.TypeValue, attributes: Datadog.UpdateAppsDatastoreRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UpdateAppsDatastoreRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppsDatastoreRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datastores
    }
}
