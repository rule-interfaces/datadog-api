public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteAppsDatastoreItemsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var itemKeys: [String]?

        public init(itemKeys: [String]? = nil) {
            self.itemKeys = itemKeys
        }
    }
}
