public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipUntaggedFindingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipUntaggedFindingsData

        public init(data: Datadog.OwnershipUntaggedFindingsData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipSettingsData

        public init(data: Datadog.OwnershipSettingsData) {
            self.data = data
        }
    }
}
