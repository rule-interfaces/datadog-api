public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringCriticalAssetUpdateAttributes
        public let type: Datadog.SecurityMonitoringCriticalAssetUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringCriticalAssetUpdateAttributes) {
            self.attributes = attributes
            self.type = .criticalAssets
        }

        private init(attributes: Datadog.SecurityMonitoringCriticalAssetUpdateAttributes, type: Datadog.SecurityMonitoringCriticalAssetUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringCriticalAssetUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case criticalAssets = "critical_assets"
    }
}
