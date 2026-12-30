public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var items: Datadog.FolderItemsRequest?

        public init(items: Datadog.FolderItemsRequest? = nil) {
            self.items = items
        }
    }
}
