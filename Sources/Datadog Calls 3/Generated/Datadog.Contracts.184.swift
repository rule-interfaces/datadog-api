public import Datadog_Calls_1

extension Datadog.Path.V2.OnCall {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OnCall {
    public var users: Datadog.Path.V2.OnCall.Users { .init(contract: contract) }
}
