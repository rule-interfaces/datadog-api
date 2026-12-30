public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentAttributeChange: Hashable, Sendable, JSON.Coded {
        public var current: JSON?
        public var field: String?
        public var previous: JSON?

        public init(current: JSON? = nil, field: String? = nil, previous: JSON? = nil) {
            self.current = current
            self.field = field
            self.previous = previous
        }
    }
}
