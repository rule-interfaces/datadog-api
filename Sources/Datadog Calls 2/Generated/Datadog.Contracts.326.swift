public import Datadog_Calls_1

extension Datadog.Path.V2.OnCall {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.OnCall {
    public func user(_ userId: String) -> Datadog.Path.V2.OnCall.User { .init(contract: contract, userId: userId) }
}
