public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON

extension Datadog.Path.V2.Security.ThreatIntel {
    public struct Stix: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.ThreatIntel {
    public var stix: Datadog.Path.V2.Security.ThreatIntel.Stix { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.ThreatIntel.Stix {
    public func create(
        id: String,
        objects: [Datadog.STIXObject],
        tiVendor: String,
        specVersion: String? = nil,
        additional: [String: JSON] = [:],
        contentEncoding: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.STIXIngestResponse {
        try await self.contract.v2.security.threatIntel.stix.create(
            DatadogContracts1.V2.Security.ThreatIntel.Stix.Request.CreateHeaders(tiVendor: tiVendor, contentEncoding: contentEncoding),
            DatadogContracts1.V2.Security.ThreatIntel.Stix.Request.Create(id: id, objects: objects, specVersion: specVersion, additional: additional)
        )
    }
}
