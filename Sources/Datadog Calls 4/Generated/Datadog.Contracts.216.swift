public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Types_22
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping {
    public struct Strategies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping {
    public var strategies: Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategies { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategies {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        filterName: String? = nil,
        filterStrategyType: DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery.FilterStrategyType? = nil,
        filterQuery: String? = nil,
        filterId: String? = nil,
        filterUpdatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterUpdatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyListResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.list(
            DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.ListQuery(
                pageNumber: pageNumber,
                pageSize: pageSize,
                filterName: filterName,
                filterStrategyType: filterStrategyType,
                filterQuery: filterQuery,
                filterId: filterId,
                filterUpdatedAtFrom: filterUpdatedAtFrom,
                filterUpdatedAtTo: filterUpdatedAtTo,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.SignalGroupingStrategyCreateData) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.create(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Create(data: data)).body
    }

    public func createReply(
        data: Datadog.SignalGroupingStrategyCreateData
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Reply.CreateHeaders, Datadog.SignalGroupingStrategyResponse> {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.create(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Create(data: data))
    }
}
