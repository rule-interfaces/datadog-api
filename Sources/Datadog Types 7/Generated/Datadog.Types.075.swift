public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformBulkExportAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceIds: [String]

        public init(resourceIds: [String]) {
            self.resourceIds = resourceIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformConvertAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceJson: JSON

        public init(resourceJson: JSON) {
            self.resourceJson = resourceJson
        }
    }
}
