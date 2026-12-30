public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactEndpoint: Hashable, Sendable, JSON.Coded {
        public var errorCounts: Datadog.IssueImpactErrorCounts
        public var resourceName: String
        public var service: String
        public var significant: Bool

        public init(errorCounts: Datadog.IssueImpactErrorCounts, resourceName: String, service: String, significant: Bool) {
            self.errorCounts = errorCounts
            self.resourceName = resourceName
            self.service = service
            self.significant = significant
        }
    }
}
