public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_22

extension Datadog.Path.V2 {
    public struct Case: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2 {
    public func `case`(_ caseId: String) -> Datadog.Path.V2.Case { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case {
    public func get() async throws(Datadog.Failure) -> Datadog.CaseResponse { try await self.contract.v2.casesValue.get(caseId: self.caseId) }

    public func archive(data: Datadog.CaseEmpty) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.archive(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Archive(data: data))
    }

    public func assign(data: Datadog.CaseAssign) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.assign(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Assign(data: data))
    }

    public func attributes(data: Datadog.CaseUpdateAttributes) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.attributes(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Attributes(data: data))
    }

    public func description(data: Datadog.CaseUpdateDescription) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.description(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Description(data: data))
    }

    public func dueDate(data: Datadog.CaseUpdateDueDate) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.dueDate(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.DueDate(data: data))
    }

    public func priority(data: Datadog.CaseUpdatePriority) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.priority(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Priority(data: data))
    }

    public func resolvedReason(data: Datadog.CaseUpdateResolvedReason) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.resolvedReason(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.ResolvedReason(data: data))
    }

    public func status(data: Datadog.CaseUpdateStatus) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.status(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Status(data: data))
    }

    public func title(data: Datadog.CaseUpdateTitle) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.title(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Title(data: data))
    }

    public func unarchive(data: Datadog.CaseEmpty) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.unarchive(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Unarchive(data: data))
    }

    public func unassign(data: Datadog.CaseEmpty) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.unassign(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Request.Unassign(data: data))
    }
}
