public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import IETF_RFC_9562

extension Datadog.Path.V2.Apicatalog.Api {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Apicatalog.Api {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Apicatalog.Api.Item { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Apicatalog.Api.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.apicatalog.api.delete(id: self.id) }
}
