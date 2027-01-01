public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Recover {
    public struct Request: Sendable {
        package let contract: DatadogContracts.API
        package let requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Rum.Recover {
    public func request(_ requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Rum.Recover.Request { .init(contract: contract, requestId: requestId) }
}

extension Datadog.Path.V2.Rum.Recover.Request {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMRecoveryRequestResponse { try await self.contract.v2.rum.recover.requests.get(requestId: self.requestId) }

    public func update(data: Datadog.RUMRecoveryCancelData) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCancelResponse {
        try await self.contract.v2.rum.recover.requests.update(requestId: self.requestId, DatadogContracts10.V2.Rum.Recover.Requests.Request.Update(data: data))
    }
}
