public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariableOptions: Hashable, Sendable, JSON.Coded {
        public var totpParameters: Datadog.SyntheticsGlobalVariableTOTPParameters?

        public init(totpParameters: Datadog.SyntheticsGlobalVariableTOTPParameters? = nil) {
            self.totpParameters = totpParameters
        }
    }
}
