public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppsDatastoreItemRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var itemChanges: Datadog.UpdateAppsDatastoreItemRequestDataAttributesItemChanges
        public var itemKey: String
        public var id: String?

        public init(itemChanges: Datadog.UpdateAppsDatastoreItemRequestDataAttributesItemChanges, itemKey: String, id: String? = nil) {
            self.itemChanges = itemChanges
            self.itemKey = itemKey
            self.id = id
        }
    }
}
