public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorklflowGetInstanceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorklflowGetInstanceResponseData?
        @Rest
        public var additional: [String: JSON]

        public init(data: Datadog.WorklflowGetInstanceResponseData? = nil, additional: [String: JSON] = [:]) {
            self.data = data
            self.additional = additional
        }
    }
}
