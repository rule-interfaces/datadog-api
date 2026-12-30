public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentCustomAttributeUpdate: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var current: JSON?
        public var isMulti: Bool?
        public var previous: JSON?
        public var type: String?

        public init(displayName: String, current: JSON? = nil, isMulti: Bool? = nil, previous: JSON? = nil, type: String? = nil) {
            self.displayName = displayName
            self.current = current
            self.isMulti = isMulti
            self.previous = previous
            self.type = type
        }
    }
}
