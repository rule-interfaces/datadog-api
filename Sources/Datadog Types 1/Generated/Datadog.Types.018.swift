public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var complianceHost: Bool
        public var lambda: Bool
        public var sensitiveData: Bool
        public var vulnContainersOs: Bool
        public var vulnHostOs: Bool

        public init(complianceHost: Bool, lambda: Bool, sensitiveData: Bool, vulnContainersOs: Bool, vulnHostOs: Bool) {
            self.complianceHost = complianceHost
            self.lambda = lambda
            self.sensitiveData = sensitiveData
            self.vulnContainersOs = vulnContainersOs
            self.vulnHostOs = vulnHostOs
        }
    }
}
