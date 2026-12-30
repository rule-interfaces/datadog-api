public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UCConfigPairData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UCConfigPairData.TypeValue
        public var attributes: Datadog.UCConfigPairDataAttributes?
        public var id: String?

        public init(attributes: Datadog.UCConfigPairDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .azureUcConfigs
        }

        private init(type: Datadog.UCConfigPairData.TypeValue, attributes: Datadog.UCConfigPairDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UCConfigPairData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UCConfigPairData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureUcConfigs = "azure_uc_configs"
    }
}
