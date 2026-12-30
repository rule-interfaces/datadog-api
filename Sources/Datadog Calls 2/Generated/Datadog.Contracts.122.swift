public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.Incidents {
    public struct Import: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents {
    public var `import`: Datadog.Path.V2.Incidents.Import { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Import {
    public func callAsFunction(
        data: Datadog.IncidentImportRequestData,
        include: Datadog.Joined<DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery.Include>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentImportResponse {
        try await self.contract.v2.incidents.`import`(
            DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunctionQuery(include: include),
            DatadogContracts10.V2.Incidents.Import.RequestValues.CallAsFunction(data: data)
        )
    }
}
