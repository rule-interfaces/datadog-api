public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TerraformCloudAuthPersonaMappingCreateAttributes
        public let type: Datadog.TerraformCloudAuthPersonaMappingCreateData.TypeValue

        public init(attributes: Datadog.TerraformCloudAuthPersonaMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .terraformCloudAuthConfig
        }

        private init(attributes: Datadog.TerraformCloudAuthPersonaMappingCreateAttributes, type: Datadog.TerraformCloudAuthPersonaMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TerraformCloudAuthPersonaMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TerraformCloudAuthPersonaMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terraformCloudAuthConfig = "terraform_cloud_auth_config"
    }
}
