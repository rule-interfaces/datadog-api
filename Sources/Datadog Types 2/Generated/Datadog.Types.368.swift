import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionGroup: Hashable, Sendable, JSON.Coded {
        @Named("connectionGroupId")
        public var connectionGroupId: String
        public var label: String
        public var tags: [String]

        public init(connectionGroupId: String, label: String, tags: [String]) {
            self.connectionGroupId = connectionGroupId
            self.label = label
            self.tags = tags
        }
    }
}
