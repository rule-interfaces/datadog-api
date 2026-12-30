public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachModeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentOutreachModeResponseData

        public init(data: Datadog.SecurityAgentOutreachModeResponseData) {
            self.data = data
        }
    }
}
