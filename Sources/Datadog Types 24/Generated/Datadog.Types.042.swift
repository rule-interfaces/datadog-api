public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FormData]

        public init(data: [Datadog.FormData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GovernanceControlData]

        public init(data: [Datadog.GovernanceControlData]) {
            self.data = data
        }
    }
}
