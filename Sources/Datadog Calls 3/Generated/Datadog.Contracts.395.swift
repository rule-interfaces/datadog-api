public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_20
public import IETF_RFC_3339

extension Datadog.Path.V2.Usage {
    public struct CostByOrg: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var costByOrg: Datadog.Path.V2.Usage.CostByOrg { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.CostByOrg {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse {
        try await self.contract.v2.usage.costByOrg.list(DatadogContracts13.V2.Usage.CostByOrg.Request.ListQuery(startMonth: startMonth, endMonth: endMonth))
    }
}
