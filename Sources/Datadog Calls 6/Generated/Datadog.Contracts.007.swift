public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgConnection: Sendable {
        package let contract: DatadogContracts.API
        package let connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func orgConnection(_ connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.OrgConnection { .init(contract: contract, connectionId: connectionId) }
}

extension Datadog.Path.V2.OrgConnection {
    public func update(data: Datadog.OrgConnectionUpdate) async throws(Datadog.Failure) -> Datadog.OrgConnectionResponse {
        try await self.contract.v2.orgConnections.update(connectionId: self.connectionId, DatadogContracts16.V2.OrgConnections.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgConnections.delete(connectionId: self.connectionId) }
}
