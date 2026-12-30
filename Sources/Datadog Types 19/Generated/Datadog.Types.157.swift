public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerConfigurationRelationships: Hashable, Sendable, JSON.Coded {
        public var groups: Datadog.SensitiveDataScannerGroupList?

        public init(groups: Datadog.SensitiveDataScannerGroupList? = nil) {
            self.groups = groups
        }
    }
}
