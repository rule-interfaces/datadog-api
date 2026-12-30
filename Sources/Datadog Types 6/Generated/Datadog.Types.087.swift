public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOBulkDeleteResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: [String]?
        public var updated: [String]?

        public init(deleted: [String]? = nil, updated: [String]? = nil) {
            self.deleted = deleted
            self.updated = updated
        }
    }
}
