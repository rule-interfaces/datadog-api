public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateAttributes
        public let type: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateAttributes, type: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
