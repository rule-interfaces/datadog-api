public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension DatadogContracts9.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            var export: DatadogContracts9.V2.FeatureFlags.History.Export { get }
            func list(_ query: DatadogContracts9.V2.FeatureFlags.History.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListFeatureFlagHistoryResponse
        }
    }
}

extension DatadogContracts9.V2.FeatureFlags.History: HTTP.Interface {}

extension DatadogContracts9.V2.FeatureFlags.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/history"
        HTTP.Query.form(DatadogContracts9.V2.FeatureFlags.History.Request.ListQuery.self)
    }
}

extension DatadogContracts9.V2.FeatureFlags.History {
    public enum Request {}
}

extension DatadogContracts9.V2.FeatureFlags.History.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var teams: [String]?
        public var tags: [String]?
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var includeSuggestionEvents: Bool?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            teams: [String]? = nil,
            tags: [String]? = nil,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            includeSuggestionEvents: Bool? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.teams = teams
            self.tags = tags
            self.featureFlagId = featureFlagId
            self.environmentId = environmentId
            self.includeSuggestionEvents = includeSuggestionEvents
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}
