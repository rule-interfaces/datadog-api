public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGcpAuth: Hashable, Sendable, JSON.Coded {
        public var credentialsFile: String

        public init(credentialsFile: String) {
            self.credentialsFile = credentialsFile
        }
    }
}
