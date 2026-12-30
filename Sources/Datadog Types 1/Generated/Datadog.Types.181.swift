public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Argument: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}
