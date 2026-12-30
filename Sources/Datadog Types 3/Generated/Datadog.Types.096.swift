public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeFeatures: Hashable, Sendable, JSON.Coded {
        public var configure: Bool?
        public var upgrade: Bool?

        public init(configure: Bool? = nil, upgrade: Bool? = nil) {
            self.configure = configure
            self.upgrade = upgrade
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentVersionV2Attributes: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}
