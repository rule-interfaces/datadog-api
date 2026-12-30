public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String
        public var accountTags: [String]?
        public var authConfig: Datadog.AWSAuthConfig?
        public var awsPartition: Datadog.AWSAccountResponseAttributes.AwsPartition?
        public var awsRegions: Datadog.AWSRegions?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logsConfig: Datadog.AWSLogsConfig?
        public var metricsConfig: Datadog.AWSMetricsConfig?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resourcesConfig: Datadog.AWSResourcesConfig?
        public var tracesConfig: Datadog.AWSTracesConfig?

        public init(
            awsAccountId: String,
            accountTags: [String]? = nil,
            authConfig: Datadog.AWSAuthConfig? = nil,
            awsPartition: Datadog.AWSAccountResponseAttributes.AwsPartition? = nil,
            awsRegions: Datadog.AWSRegions? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logsConfig: Datadog.AWSLogsConfig? = nil,
            metricsConfig: Datadog.AWSMetricsConfig? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resourcesConfig: Datadog.AWSResourcesConfig? = nil,
            tracesConfig: Datadog.AWSTracesConfig? = nil
        ) {
            self.awsAccountId = awsAccountId
            self.accountTags = accountTags
            self.authConfig = authConfig
            self.awsPartition = awsPartition
            self.awsRegions = awsRegions
            self.createdAt = createdAt
            self.logsConfig = logsConfig
            self.metricsConfig = metricsConfig
            self.modifiedAt = modifiedAt
            self.resourcesConfig = resourcesConfig
            self.tracesConfig = tracesConfig
        }
    }
}

extension Datadog.AWSAccountResponseAttributes.AwsPartition {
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

extension Datadog.AWSAccountResponseAttributes {
    public enum AwsPartition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case awsCn
        case awsUsGov
        case other(String)
    }
}
