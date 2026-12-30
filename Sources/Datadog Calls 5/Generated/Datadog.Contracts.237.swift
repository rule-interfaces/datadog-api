public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_9
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct FeatureFlag: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func featureFlag(_ featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlag { .init(contract: contract, featureFlagId: featureFlagId) }
}

extension Datadog.Path.V2.FeatureFlag {
    public func get() async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse { try await self.contract.v2.featureFlags.get(featureFlagId: self.featureFlagId) }

    public func update(
        data: Datadog.UpdateFeatureFlagData,
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.UpdateQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> DatadogContracts9.V2.FeatureFlags.Reply.UpdateReply {
        try await self.contract.v2.featureFlags.update(
            featureFlagId: self.featureFlagId,
            DatadogContracts9.V2.FeatureFlags.Request.UpdateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Request.Update(data: data)
        ).body
    }

    public func archive(
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.ArchiveQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> DatadogContracts9.V2.FeatureFlags.Reply.ArchiveReply {
        try await self.contract.v2.featureFlags.archive(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.ArchiveQuery(creationSource: creationSource)).body
    }

    public func requireApproval(data: Datadog.UpdateFeatureFlagApprovalsData) async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse {
        try await self.contract.v2.featureFlags.requireApproval(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.RequireApproval(data: data))
    }

    public func suggestions(data: Datadog.CreateFlagSuggestionData) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse {
        try await self.contract.v2.featureFlags.suggestionsFeatureFlagId(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.SuggestionsFeatureFlagId(data: data))
    }

    public func unarchive(
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.UnarchiveQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> DatadogContracts9.V2.FeatureFlags.Reply.UnarchiveReply {
        try await self.contract.v2.featureFlags.unarchive(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.UnarchiveQuery(creationSource: creationSource)).body
    }

    public func updateReply(
        data: Datadog.UpdateFeatureFlagData,
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.UpdateQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts9.V2.FeatureFlags.Reply.UpdateReply> {
        try await self.contract.v2.featureFlags.update(
            featureFlagId: self.featureFlagId,
            DatadogContracts9.V2.FeatureFlags.Request.UpdateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Request.Update(data: data)
        )
    }

    public func archiveReply(
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.ArchiveQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts9.V2.FeatureFlags.Reply.ArchiveReply> {
        try await self.contract.v2.featureFlags.archive(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.ArchiveQuery(creationSource: creationSource))
    }

    public func unarchiveReply(
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.UnarchiveQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts9.V2.FeatureFlags.Reply.UnarchiveReply> {
        try await self.contract.v2.featureFlags.unarchive(featureFlagId: self.featureFlagId, DatadogContracts9.V2.FeatureFlags.Request.UnarchiveQuery(creationSource: creationSource))
    }
}
