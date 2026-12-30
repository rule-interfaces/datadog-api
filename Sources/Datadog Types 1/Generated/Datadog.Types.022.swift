public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var arn: String

        public init(arn: String) {
            self.arn = arn
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIImpactUserActivityAttributes: Hashable, Sendable, JSON.Coded {
        public var day: String
        public var isActive: Bool
        public var tools: [String]
        public var userEmail: String
        public var models: [String]?

        public init(day: String, isActive: Bool, tools: [String], userEmail: String, models: [String]? = nil) {
            self.day = day
            self.isActive = isActive
            self.tools = tools
            self.userEmail = userEmail
            self.models = models
        }
    }
}
