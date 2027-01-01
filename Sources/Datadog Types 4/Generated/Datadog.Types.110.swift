import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KindAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?

        public init(description: String? = nil, displayName: String? = nil, name: String? = nil) {
            self.description = description
            self.displayName = displayName
            self.name = name
        }
    }
}
