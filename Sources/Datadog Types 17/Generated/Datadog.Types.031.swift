public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceConfigData

        public init(data: Datadog.GovernanceConfigData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GovernanceControlDetectionData]

        public init(data: [Datadog.GovernanceControlDetectionData]) {
            self.data = data
        }
    }
}
