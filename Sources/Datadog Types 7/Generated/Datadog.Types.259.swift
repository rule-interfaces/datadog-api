import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StateVariableProperties: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: JSON?

        public init(defaultValue: JSON? = nil) {
            self.defaultValue = defaultValue
        }
    }
}
