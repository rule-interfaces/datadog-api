public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPair: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AzureUCConfigPairAttributes
        public let type: Datadog.AzureUCConfigPair.TypeValue
        public var id: String?

        public init(attributes: Datadog.AzureUCConfigPairAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .azureUcConfigs
        }

        private init(attributes: Datadog.AzureUCConfigPairAttributes, type: Datadog.AzureUCConfigPair.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AzureUCConfigPair.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureUCConfigPair {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureUcConfigs = "azure_uc_configs"
    }
}
