public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Reporting.Schedule {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Reporting.Schedule {
    public var list: Datadog.Path.V2.Reporting.Schedule.List { .init(contract: contract) }
}

extension Datadog.Path.V2.Reporting.Schedule.List {
    public func callAsFunction(
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        filterTitle: String? = nil,
        filterAuthorUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterRecipients: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ReportScheduleListResponse {
        try await self.contract.v2.reporting.schedule.list(
            DatadogContracts17.V2.Reporting.Schedule.List.RequestValues.CallAsFunctionQuery(
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                filterTitle: filterTitle,
                filterAuthorUuid: filterAuthorUuid,
                filterRecipients: filterRecipients
            )
        )
    }
}
