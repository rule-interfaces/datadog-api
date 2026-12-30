public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonOpenSearchDestinationAuth: Hashable, Sendable, JSON.Coded {
        public var strategy: Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth.Strategy
        public var assumeRole: String?
        public var awsRegion: String?
        public var externalId: String?
        public var passwordKey: String?
        public var sessionName: String?
        public var usernameKey: String?

        public init(
            strategy: Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth.Strategy,
            assumeRole: String? = nil,
            awsRegion: String? = nil,
            externalId: String? = nil,
            passwordKey: String? = nil,
            sessionName: String? = nil,
            usernameKey: String? = nil
        ) {
            self.strategy = strategy
            self.assumeRole = assumeRole
            self.awsRegion = awsRegion
            self.externalId = externalId
            self.passwordKey = passwordKey
            self.sessionName = sessionName
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "aws": .aws
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .aws: "aws"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case aws
        case other(String)
    }
}
