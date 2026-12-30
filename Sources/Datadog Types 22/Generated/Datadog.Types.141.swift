public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var authConfig: Datadog.AWSAuthConfig
        public var awsAccountId: String
        public var awsPartition: Datadog.AWSAccountCreateRequestAttributes.AwsPartition
        public var accountTags: [String]?
        public var awsRegions: Datadog.AWSRegions?
        public var logsConfig: Datadog.AWSLogsConfig?
        public var metricsConfig: Datadog.AWSMetricsConfig?
        public var resourcesConfig: Datadog.AWSResourcesConfig?
        public var tracesConfig: Datadog.AWSTracesConfig?

        public init(
            authConfig: Datadog.AWSAuthConfig,
            awsAccountId: String,
            awsPartition: Datadog.AWSAccountCreateRequestAttributes.AwsPartition,
            accountTags: [String]? = nil,
            awsRegions: Datadog.AWSRegions? = nil,
            logsConfig: Datadog.AWSLogsConfig? = nil,
            metricsConfig: Datadog.AWSMetricsConfig? = nil,
            resourcesConfig: Datadog.AWSResourcesConfig? = nil,
            tracesConfig: Datadog.AWSTracesConfig? = nil
        ) {
            self.authConfig = authConfig
            self.awsAccountId = awsAccountId
            self.awsPartition = awsPartition
            self.accountTags = accountTags
            self.awsRegions = awsRegions
            self.logsConfig = logsConfig
            self.metricsConfig = metricsConfig
            self.resourcesConfig = resourcesConfig
            self.tracesConfig = tracesConfig
        }
    }
}

extension Datadog.AWSAccountCreateRequestAttributes.AwsPartition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "aws-cn": .awsCn
            case "aws-us-gov": .awsUsGov
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .awsCn: "aws-cn"
        case .awsUsGov: "aws-us-gov"
        case .other(let value): value
        }
    }
}

extension Datadog.AWSAccountCreateRequestAttributes {
    public enum AwsPartition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case awsCn
        case awsUsGov
        case other(String)
    }
}
