public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppsDatastoreItemRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DeleteAppsDatastoreItemRequestData.TypeValue
        public var attributes: Datadog.DeleteAppsDatastoreItemRequestDataAttributes?

        public init(attributes: Datadog.DeleteAppsDatastoreItemRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .items
        }

        private init(type: Datadog.DeleteAppsDatastoreItemRequestData.TypeValue, attributes: Datadog.DeleteAppsDatastoreItemRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.DeleteAppsDatastoreItemRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeleteAppsDatastoreItemRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
