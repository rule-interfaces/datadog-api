public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricTagConfigurationUpdateData.TypeValue
        public var attributes: Datadog.MetricTagConfigurationUpdateAttributes?

        public init(id: String, attributes: Datadog.MetricTagConfigurationUpdateAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .manageTags
        }

        private init(id: String, type: Datadog.MetricTagConfigurationUpdateData.TypeValue, attributes: Datadog.MetricTagConfigurationUpdateAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MetricTagConfigurationUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagConfigurationUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manageTags = "manage_tags"
    }
}
