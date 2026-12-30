public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCloudAuthIntakeMappingAttributesResponse
        public var id: String
        public let type: Datadog.AWSCloudAuthIntakeMappingDataResponse.TypeValue

        public init(attributes: Datadog.AWSCloudAuthIntakeMappingAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .awsCloudAuthIntakeMapping
        }

        private init(attributes: Datadog.AWSCloudAuthIntakeMappingAttributesResponse, id: String, type: Datadog.AWSCloudAuthIntakeMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AWSCloudAuthIntakeMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCloudAuthIntakeMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCloudAuthIntakeMapping = "aws_cloud_auth_intake_mapping"
    }
}
