public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var complianceHost: Bool?
        public var lambda: Bool?
        public var sensitiveData: Bool?
        public var vulnContainersOs: Bool?
        public var vulnHostOs: Bool?

        public init(complianceHost: Bool? = nil, lambda: Bool? = nil, sensitiveData: Bool? = nil, vulnContainersOs: Bool? = nil, vulnHostOs: Bool? = nil) {
            self.complianceHost = complianceHost
            self.lambda = lambda
            self.sensitiveData = sensitiveData
            self.vulnContainersOs = vulnContainersOs
            self.vulnHostOs = vulnHostOs
        }
    }
}
