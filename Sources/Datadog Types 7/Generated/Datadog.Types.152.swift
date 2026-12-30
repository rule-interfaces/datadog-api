public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformExportAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var typeName: String
        public var output: String?

        public init(resourceId: String, typeName: String, output: String? = nil) {
            self.resourceId = resourceId
            self.typeName = typeName
            self.output = output
        }
    }
}
