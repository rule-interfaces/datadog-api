public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMonitorAsset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricMonitorAsset.TypeValue
        public var attributes: Datadog.MetricAssetAttributes?

        public init(id: String, attributes: Datadog.MetricAssetAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .monitors
        }

        private init(id: String, type: Datadog.MetricMonitorAsset.TypeValue, attributes: Datadog.MetricAssetAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MetricMonitorAsset.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricMonitorAsset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitors
    }
}
