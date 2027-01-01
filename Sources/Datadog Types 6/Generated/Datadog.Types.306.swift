public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupOwnerList: Hashable, Sendable, JSON.Coded {
        public var items: [String]
        public var total: Int64

        public init(items: [String], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
