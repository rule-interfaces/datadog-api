public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var first: String
        public var last: String
        public var `self`: String
        public var next: String?
        public var previous: String?

        public init(first: String, last: String, self _self: String, next: String? = nil, previous: String? = nil) {
            self.first = first
            self.last = last
            self.`self` = _self
            self.next = next
            self.previous = previous
        }
    }
}
