public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPHeaderUpdate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var deleted: Bool?
        public var value: String?

        public init(name: String, deleted: Bool? = nil, value: String? = nil) {
            self.name = name
            self.deleted = deleted
            self.value = value
        }
    }
}
