public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Datadog.AIGuardToolCallFunction
        public var id: String

        public init(function: Datadog.AIGuardToolCallFunction, id: String) {
            self.function = function
            self.id = id
        }
    }
}
