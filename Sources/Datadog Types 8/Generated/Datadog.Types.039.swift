public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMembersResponseLinks: Hashable, Sendable, JSON.Coded {
        public var first: String?
        public var last: String?
        public var next: String?
        public var prev: String?
        public var `self`: String?

        public init(first: String? = nil, last: String? = nil, next: String? = nil, prev: String? = nil, self _self: String? = nil) {
            self.first = first
            self.last = last
            self.next = next
            self.prev = prev
            self.`self` = _self
        }
    }
}
