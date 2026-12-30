public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateAttributes, id: String, type: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
