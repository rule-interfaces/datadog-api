import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Eudm {
    public struct Devices: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Eudm {
    public var devices: Datadog.Path.V2.Eudm.Devices { .init(contract: contract) }
}

extension Datadog.Path.V2.Eudm.Devices {
    public func list(bssid: [String]? = nil, pageLimit: Int64? = nil, pageCursor: String? = nil) async throws(Datadog.Failure) -> Datadog.DeviceBaseArray {
        try await self.contract.v2.eudm.devices.list(DatadogContracts7.V2.Eudm.Devices.Request.ListQuery(bssid: bssid, pageLimit: pageLimit, pageCursor: pageCursor))
    }
}
