public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateMetricV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateMetricV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsCreateMetricV2RequestDataAttributes) {
            self.attributes = attributes
            self.type = .metrics
        }

        private init(attributes: Datadog.ExperimentsCreateMetricV2RequestDataAttributes, type: Datadog.ExperimentsCreateMetricV2RequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsCreateMetricV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateMetricV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
