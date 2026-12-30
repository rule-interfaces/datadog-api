public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpScanOptionsInputUpdateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var cloudFunction: Bool?
        public var complianceHost: Bool?
        public var vulnContainersOs: Bool?
        public var vulnHostOs: Bool?

        public init(cloudFunction: Bool? = nil, complianceHost: Bool? = nil, vulnContainersOs: Bool? = nil, vulnHostOs: Bool? = nil) {
            self.cloudFunction = cloudFunction
            self.complianceHost = complianceHost
            self.vulnContainersOs = vulnContainersOs
            self.vulnHostOs = vulnHostOs
        }
    }
}
