public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.Aws {
    public struct Logs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var logs: Datadog.Path.V2.Integration.Aws.Logs { .init(contract: contract) }
}
