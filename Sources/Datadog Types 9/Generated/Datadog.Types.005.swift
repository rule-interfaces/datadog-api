public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureScanOptionsData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AzureScanOptionsData.TypeValue
        public var attributes: Datadog.AzureScanOptionsDataAttributes?

        public init(id: String, attributes: Datadog.AzureScanOptionsDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .azureScanOptions
        }

        private init(id: String, type: Datadog.AzureScanOptionsData.TypeValue, attributes: Datadog.AzureScanOptionsDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AzureScanOptionsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureScanOptionsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureScanOptions = "azure_scan_options"
    }
}
