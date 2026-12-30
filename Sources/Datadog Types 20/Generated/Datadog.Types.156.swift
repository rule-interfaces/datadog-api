public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var attributes: Datadog.BudgetAttributes?
        public var id: String?

        public init(type: String, attributes: Datadog.BudgetAttributes? = nil, id: String? = nil) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}
