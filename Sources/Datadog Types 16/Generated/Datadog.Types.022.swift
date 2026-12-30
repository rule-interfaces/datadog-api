public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPostData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AzureUCConfigPostData.TypeValue
        public var attributes: Datadog.AzureUCConfigPostRequestAttributes?

        public init(attributes: Datadog.AzureUCConfigPostRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .azureUcConfigPostRequest
        }

        private init(type: Datadog.AzureUCConfigPostData.TypeValue, attributes: Datadog.AzureUCConfigPostRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AzureUCConfigPostData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureUCConfigPostData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureUcConfigPostRequest = "azure_uc_config_post_request"
    }
}
