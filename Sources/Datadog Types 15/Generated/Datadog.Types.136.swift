public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TerraformCloudAuthPersonaMappingAttributesResponse
        public var id: String
        public let type: Datadog.TerraformCloudAuthPersonaMappingDataResponse.TypeValue

        public init(attributes: Datadog.TerraformCloudAuthPersonaMappingAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .terraformCloudAuthConfig
        }

        private init(attributes: Datadog.TerraformCloudAuthPersonaMappingAttributesResponse, id: String, type: Datadog.TerraformCloudAuthPersonaMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TerraformCloudAuthPersonaMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TerraformCloudAuthPersonaMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terraformCloudAuthConfig = "terraform_cloud_auth_config"
    }
}
