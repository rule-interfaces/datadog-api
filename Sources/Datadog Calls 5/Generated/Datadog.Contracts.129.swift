public import Datadog_Calls_1

extension Datadog.Path.V2.Test {
    public struct FlakyTestManagement: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Test {
    public var flakyTestManagement: Datadog.Path.V2.Test.FlakyTestManagement { .init(contract: contract) }
}
