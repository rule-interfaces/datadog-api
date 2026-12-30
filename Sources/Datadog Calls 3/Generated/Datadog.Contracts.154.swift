public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.Ndm {
    public struct Devices: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ndm {
    public var devices: Datadog.Path.V2.Ndm.Devices { .init(contract: contract) }
}

extension Datadog.Path.V2.Ndm.Devices {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterTag: String? = nil) async throws(Datadog.Failure) -> Datadog.ListDevicesResponse {
        try await self.contract.v2.ndm.devices.list(DatadogContracts15.V2.Ndm.Devices.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filterTag: filterTag))
    }
}
