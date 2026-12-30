public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipHistoryAttributes: Hashable, Sendable, JSON.Coded {
        public var items: [Datadog.OwnershipHistoryItem]
        public var pagination: Datadog.OwnershipHistoryPagination

        public init(items: [Datadog.OwnershipHistoryItem], pagination: Datadog.OwnershipHistoryPagination) {
            self.items = items
            self.pagination = pagination
        }
    }
}
