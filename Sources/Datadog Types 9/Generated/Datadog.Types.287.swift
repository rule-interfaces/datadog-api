import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionQuerySpecObject: Hashable, Sendable, JSON.Coded {
        public var fqn: String
        @Named("connectionGroup")
        public var connectionGroup: Datadog.ActionQuerySpecConnectionGroup?
        @Named("connectionId")
        public var connectionId: String?
        public var inputs: Datadog.ActionQuerySpecInputs?

        public init(fqn: String, connectionGroup: Datadog.ActionQuerySpecConnectionGroup? = nil, connectionId: String? = nil, inputs: Datadog.ActionQuerySpecInputs? = nil) {
            self.fqn = fqn
            self.connectionGroup = connectionGroup
            self.connectionId = connectionId
            self.inputs = inputs
        }
    }
}
