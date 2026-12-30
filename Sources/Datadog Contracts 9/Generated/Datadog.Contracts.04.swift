public import Coder
public import Datadog_Types
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface

extension DatadogContracts9.V2.FeatureFlags.History {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts9.V2.FeatureFlags.History.Export.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> String
        }
    }
}

extension DatadogContracts9.V2.FeatureFlags.History.Export: HTTP.Interface {}

extension DatadogContracts9.V2.FeatureFlags.History.Export.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/history/export"
        HTTP.Query.form(DatadogContracts9.V2.FeatureFlags.History.Export.RequestValues.CallAsFunctionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts9.V2.FeatureFlags.History.Export {
    public enum RequestValues {}
}

extension DatadogContracts9.V2.FeatureFlags.History.Export.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var teams: [String]?
        public var tags: [String]?
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var includeSuggestionEvents: Bool?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            teams: [String]? = nil,
            tags: [String]? = nil,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            includeSuggestionEvents: Bool? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.teams = teams
            self.tags = tags
            self.featureFlagId = featureFlagId
            self.environmentId = environmentId
            self.includeSuggestionEvents = includeSuggestionEvents
        }
    }
}
