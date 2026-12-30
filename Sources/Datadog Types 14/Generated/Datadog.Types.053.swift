public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformConvertData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringTerraformConvertAttributes
        public var id: String
        public var type: String

        public init(attributes: Datadog.SecurityMonitoringTerraformConvertAttributes, id: String, type: String) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
