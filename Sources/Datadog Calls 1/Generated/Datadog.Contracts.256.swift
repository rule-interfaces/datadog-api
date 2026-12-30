public import Coder
import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.DataCapture {
    public struct Override: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.DataCapture {
    public func override(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.DataCapture.Override { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.DataCapture.Override {
    public func replace(data: Datadog.AiGatewayCaptureUpdateRequestData) async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureOverrideResponse {
        try await self.contract.v2.dataCapture.overrides.replace(id: self.id, DatadogContracts7.V2.DataCapture.Overrides.Request.Replace(data: data))
    }

    public func delete(data: Datadog.AiGatewayCaptureDeleteRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.dataCapture.overrides.delete(id: self.id, DatadogContracts7.V2.DataCapture.Overrides.Request.Delete(data: data))
    }
}
