public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppsDatastoreItemRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var itemKey: String
        public var id: String?

        public init(itemKey: String, id: String? = nil) {
            self.itemKey = itemKey
            self.id = id
        }
    }
}
