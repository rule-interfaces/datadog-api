public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAppsDatastoreItemResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PutAppsDatastoreItemResponseData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .items
        }

        private init(type: Datadog.PutAppsDatastoreItemResponseData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.PutAppsDatastoreItemResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PutAppsDatastoreItemResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
