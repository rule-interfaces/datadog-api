public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCloudAuthIntakeMappingUpdateAttributes
        public let type: Datadog.AWSCloudAuthIntakeMappingUpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AWSCloudAuthIntakeMappingUpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .awsCloudAuthIntakeMapping
        }

        private init(attributes: Datadog.AWSCloudAuthIntakeMappingUpdateAttributes, type: Datadog.AWSCloudAuthIntakeMappingUpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AWSCloudAuthIntakeMappingUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCloudAuthIntakeMappingUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCloudAuthIntakeMapping = "aws_cloud_auth_intake_mapping"
    }
}
