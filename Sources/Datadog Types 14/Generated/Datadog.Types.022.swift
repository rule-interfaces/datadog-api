public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringCriticalAssetCreateAttributes
        public let type: Datadog.SecurityMonitoringCriticalAssetCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringCriticalAssetCreateAttributes) {
            self.attributes = attributes
            self.type = .criticalAssets
        }

        private init(attributes: Datadog.SecurityMonitoringCriticalAssetCreateAttributes, type: Datadog.SecurityMonitoringCriticalAssetCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringCriticalAssetCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case criticalAssets = "critical_assets"
    }
}
