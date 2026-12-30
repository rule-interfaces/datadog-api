public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationCreateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricTagConfigurationCreateData.TypeValue
        public var attributes: Datadog.MetricTagConfigurationCreateAttributes?

        public init(id: String, attributes: Datadog.MetricTagConfigurationCreateAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .manageTags
        }

        private init(id: String, type: Datadog.MetricTagConfigurationCreateData.TypeValue, attributes: Datadog.MetricTagConfigurationCreateAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MetricTagConfigurationCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagConfigurationCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manageTags = "manage_tags"
    }
}
