public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_10
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.AccessPolicies {
    public struct Email: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.AccessPolicies {
    public var email: Datadog.Path.V2.Page.AccessPolicies.Email { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.AccessPolicies.Email {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.StatusPageEmailAccessPolicyArrayResponse {
        try await self.contract.v2.statuspages.accessPolicies.email.list(pageId: self.pageId, DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Request.ListQuery(include: include))
    }

    public func create(data: Datadog.CreateStatusPageEmailAccessPolicyRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.StatusPageEmailAccessPolicyResponse {
        try await self.contract.v2.statuspages.accessPolicies.email.create(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Request.CreateQuery(include: include),
            DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Request.Create(data: data)
        )
    }
}
