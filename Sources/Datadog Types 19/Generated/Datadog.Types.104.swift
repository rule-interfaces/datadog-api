public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariableValue: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.SyntheticsGlobalVariableOptions?
        public var secure: Bool?
        public var value: String?

        public init(options: Datadog.SyntheticsGlobalVariableOptions? = nil, secure: Bool? = nil, value: String? = nil) {
            self.options = options
            self.secure = secure
            self.value = value
        }
    }
}
