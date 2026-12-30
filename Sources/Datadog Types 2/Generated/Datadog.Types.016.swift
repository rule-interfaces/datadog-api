public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppsDatastoreItemResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DeleteAppsDatastoreItemResponseData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .items
        }

        private init(type: Datadog.DeleteAppsDatastoreItemResponseData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DeleteAppsDatastoreItemResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeleteAppsDatastoreItemResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
