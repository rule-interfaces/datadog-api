public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_20
public import IETF_RFC_3339

extension Datadog.Path.V2.Usage {
    public struct BillingDimensionMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var billingDimensionMapping: Datadog.Path.V2.Usage.BillingDimensionMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.BillingDimensionMapping {
    public func list(filterMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, filterView: String? = nil) async throws(Datadog.Failure) -> Datadog.BillingDimensionsMappingResponse {
        try await self.contract.v2.usage.billingDimensionMapping.list(DatadogContracts13.V2.Usage.BillingDimensionMapping.Request.ListQuery(filterMonth: filterMonth, filterView: filterView))
    }
}
