public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryAccountRequestDataAttributesSort: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var order: String?

        public init(field: String? = nil, order: String? = nil) {
            self.field = field
            self.order = order
        }
    }
}
