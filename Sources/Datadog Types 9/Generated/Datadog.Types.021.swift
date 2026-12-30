public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPatchData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AzureUCConfigPatchData.TypeValue
        public var attributes: Datadog.AzureUCConfigPatchRequestAttributes?

        public init(attributes: Datadog.AzureUCConfigPatchRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .azureUcConfigPatchRequest
        }

        private init(type: Datadog.AzureUCConfigPatchData.TypeValue, attributes: Datadog.AzureUCConfigPatchRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AzureUCConfigPatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureUCConfigPatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureUcConfigPatchRequest = "azure_uc_config_patch_request"
    }
}
