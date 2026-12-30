public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppsDatastoreResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateAppsDatastoreResponseData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .datastores
        }

        private init(type: Datadog.CreateAppsDatastoreResponseData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CreateAppsDatastoreResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateAppsDatastoreResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datastores
    }
}
