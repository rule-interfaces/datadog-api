public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct ServiceAccount: Sendable {
        package let contract: DatadogContracts.API
        package let serviceAccountId: String
    }
}

extension Datadog.Path.V2 {
    public func serviceAccount(_ serviceAccountId: String) -> Datadog.Path.V2.ServiceAccount { .init(contract: contract, serviceAccountId: serviceAccountId) }
}
