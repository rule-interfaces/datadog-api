public import Byte
public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_3
public import JSON

extension Datadog.Path.V2 {
    public struct Logs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var logs: Datadog.Path.V2.Logs { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs {
    public func create(
        _ query: DatadogContracts14.V2.Logs.Request.CreateQuery,
        _ headers: DatadogContracts14.V2.Logs.Request.CreateHeaders,
        _ request: [Datadog.HTTPLogItem]
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.logs.create(query, headers, request)
    }

    public func createLogplex(
        _ query: DatadogContracts14.V2.Logs.Request.CreateLogplexQuery,
        _ headers: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders,
        _ request: [Byte]
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.logs.createLogplex(query, headers, request)
    }

    public func createText(
        _ query: DatadogContracts14.V2.Logs.Request.CreateTextQuery,
        _ headers: DatadogContracts14.V2.Logs.Request.CreateTextHeaders,
        _ request: String
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.logs.createText(query, headers, request)
    }
}
