public import Datadog_Types

extension Datadog {
    public struct Path: Sendable {
        package let contract: DatadogContracts.API

        public init(_ api: DatadogContracts.API) { contract = api }
    }
}

extension Datadog.Path {
    public struct Unstable: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path {
    public var unstable: Datadog.Path.Unstable { .init(contract: contract) }
}

extension Datadog.Path.Unstable {
    public struct Fleet: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable {
    public var fleet: Datadog.Path.Unstable.Fleet { .init(contract: contract) }
}
