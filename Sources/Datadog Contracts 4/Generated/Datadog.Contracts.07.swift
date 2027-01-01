public import Coder
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_23
public import Datadog_Types_9
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            func get(suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse
            func delete(suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func apply(suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse
            func approve(
                suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Suggestions.Request.Approve
            ) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse
            func reject(
                suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Suggestions.Request.Reject
            ) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/suggestions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/feature-flags/suggestions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Apply: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/suggestions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "apply"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/suggestions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "approve"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Suggestions.Request.Approve.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Reject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/suggestions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reject"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Suggestions.Request.Reject.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approve: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApproveFlagSuggestionData

        public init(data: Datadog.ApproveFlagSuggestionData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Suggestions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RejectFlagSuggestionData

        public init(data: Datadog.RejectFlagSuggestionData) {
            self.data = data
        }
    }
}
