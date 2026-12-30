public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseAttributes, id: String, type: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
