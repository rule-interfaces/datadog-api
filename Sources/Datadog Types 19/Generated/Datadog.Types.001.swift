public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppsDatastoreItemRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpdateAppsDatastoreItemRequestData.TypeValue
        public var attributes: Datadog.UpdateAppsDatastoreItemRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.UpdateAppsDatastoreItemRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .items
        }

        private init(type: Datadog.UpdateAppsDatastoreItemRequestData.TypeValue, attributes: Datadog.UpdateAppsDatastoreItemRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UpdateAppsDatastoreItemRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppsDatastoreItemRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
