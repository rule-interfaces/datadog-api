public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_24

extension Datadog.Path.V2.Query {
    public struct Scalar: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Query {
    public var scalar: Datadog.Path.V2.Query.Scalar { .init(contract: contract) }
}

extension Datadog.Path.V2.Query.Scalar {
    public func callAsFunction(data: Datadog.ScalarFormulaRequest) async throws(Datadog.Failure) -> Datadog.ScalarFormulaQueryResponse {
        try await self.contract.v2.query.scalar(DatadogContracts17.V2.Query.Scalar.RequestValues.CallAsFunction(data: data))
    }
}
