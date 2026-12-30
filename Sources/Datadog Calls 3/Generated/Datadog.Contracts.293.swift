public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Reporting {
    public struct Print: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Reporting {
    public var print: Datadog.Path.V2.Reporting.Print { .init(contract: contract) }
}

extension Datadog.Path.V2.Reporting.Print {
    public func callAsFunction(data: Datadog.PrintReportRequestData) async throws(Datadog.Failure) -> Datadog.PrintReportResponse {
        try await self.contract.v2.reporting.print(DatadogContracts17.V2.Reporting.Print.RequestValues.CallAsFunction(data: data))
    }
}
