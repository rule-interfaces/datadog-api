public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureScanOptionsInputUpdateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var complianceHost: Bool?
        public var function: Bool?
        public var vulnContainersOs: Bool?
        public var vulnHostOs: Bool?

        public init(complianceHost: Bool? = nil, function: Bool? = nil, vulnContainersOs: Bool? = nil, vulnHostOs: Bool? = nil) {
            self.complianceHost = complianceHost
            self.function = function
            self.vulnContainersOs = vulnContainersOs
            self.vulnHostOs = vulnHostOs
        }
    }
}
