public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthPersonaMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCloudAuthPersonaMappingCreateAttributes
        public let type: Datadog.AWSCloudAuthPersonaMappingCreateData.TypeValue

        public init(attributes: Datadog.AWSCloudAuthPersonaMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .awsCloudAuthConfig
        }

        private init(attributes: Datadog.AWSCloudAuthPersonaMappingCreateAttributes, type: Datadog.AWSCloudAuthPersonaMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSCloudAuthPersonaMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCloudAuthPersonaMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCloudAuthConfig = "aws_cloud_auth_config"
    }
}
