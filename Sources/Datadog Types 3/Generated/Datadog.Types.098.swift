public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPoliciesV2Page: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2TargetPackage: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: String

        public init(name: String, version: String) {
            self.name = name
            self.version = version
        }
    }
}
