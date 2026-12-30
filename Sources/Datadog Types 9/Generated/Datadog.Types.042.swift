public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCloudAuthIntakeMappingCreateAttributes
        public let type: Datadog.AWSCloudAuthIntakeMappingCreateData.TypeValue

        public init(attributes: Datadog.AWSCloudAuthIntakeMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .awsCloudAuthIntakeMapping
        }

        private init(attributes: Datadog.AWSCloudAuthIntakeMappingCreateAttributes, type: Datadog.AWSCloudAuthIntakeMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSCloudAuthIntakeMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCloudAuthIntakeMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCloudAuthIntakeMapping = "aws_cloud_auth_intake_mapping"
    }
}
