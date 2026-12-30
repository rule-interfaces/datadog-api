public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabricksZerobusDestinationAuth: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecretKey: String?

        public init(clientId: String, clientSecretKey: String? = nil) {
            self.clientId = clientId
            self.clientSecretKey = clientSecretKey
        }
    }
}
