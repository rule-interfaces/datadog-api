public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsNetworkTestResponseData?

        public init(data: Datadog.SyntheticsNetworkTestResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalVariableResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GlobalVariableData?

        public init(data: Datadog.GlobalVariableData? = nil) {
            self.data = data
        }
    }
}
