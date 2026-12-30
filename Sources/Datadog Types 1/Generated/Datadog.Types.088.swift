public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandAttributes: Hashable, Sendable, JSON.Coded {
        public var arn: String?
        public var assignedAt: String?
        public var createdAt: String?
        public var status: String?

        public init(arn: String? = nil, assignedAt: String? = nil, createdAt: String? = nil, status: String? = nil) {
            self.arn = arn
            self.assignedAt = assignedAt
            self.createdAt = createdAt
            self.status = status
        }
    }
}
