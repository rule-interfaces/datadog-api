import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        @Named("connectionId")
        public var connectionId: String
        public var label: String

        public init(connectionId: String, label: String) {
            self.connectionId = connectionId
            self.label = label
        }
    }
}
