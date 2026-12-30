public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct Processes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var processes: Datadog.Path.V2.Processes { .init(contract: contract) }
}

extension Datadog.Path.V2.Processes {
    public func list(
        search: String? = nil,
        tags: String? = nil,
        from: Int64? = nil,
        to: Int64? = nil,
        pageLimit: Int32? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ProcessSummariesResponse {
        try await self.contract.v2.processes.list(DatadogContracts16.V2.Processes.Request.ListQuery(search: search, tags: tags, from: from, to: to, pageLimit: pageLimit, pageCursor: pageCursor))
    }
}
