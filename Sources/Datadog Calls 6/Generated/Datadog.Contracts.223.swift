public import Byte
public import Datadog_Calls_1
public import Datadog_Contracts_24
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V1 {
    public struct Input: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var input: Datadog.Path.V1.Input { .init(contract: contract) }
}

extension Datadog.Path.V1.Input {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: DatadogContracts24.V1.Input.Request.CreateQuery,
        _ headers: DatadogContracts24.V1.Input.Request.CreateHeaders,
        _ request: [Datadog.V1HTTPLogItem]
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.input.create(query, headers, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createLogplex(
        _ query: DatadogContracts24.V1.Input.Request.CreateLogplexQuery,
        _ headers: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders,
        _ request: [Byte]
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.input.createLogplex(query, headers, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createText(
        _ query: DatadogContracts24.V1.Input.Request.CreateTextQuery,
        _ headers: DatadogContracts24.V1.Input.Request.CreateTextHeaders,
        _ request: String
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.input.createText(query, headers, request)
    }
}
