public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchError: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var title: String
        public var detail: String?

        public init(status: String, title: String, detail: String? = nil) {
            self.status = status
            self.title = title
            self.detail = detail
        }
    }
}
