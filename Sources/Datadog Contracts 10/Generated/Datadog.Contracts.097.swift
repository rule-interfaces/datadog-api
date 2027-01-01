import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security.Siem.EntityRisks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contributors: Contributors.Interface, Sendable {
        public protocol Interface {
            func get(entityId: String, _ query: DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.EntityRiskContributorsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/siem/entity_risks"
        \.entityId
        "contributors"
        HTTP.Query.form(DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int64?
        public var sort: String?
        @Named("filter[type]")
        public var filterType: [DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterType]?
        @Named("filter[severity]")
        public var filterSeverity: [DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterSeverity]?
        @Named("filter[log_source]")
        public var filterLogSource: [String]?
        @Named("filter[contributing_only]")
        public var filterContributingOnly: Bool?

        public init(
            limit: Int64? = nil,
            sort: String? = nil,
            filterType: [DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterType]? = nil,
            filterSeverity: [DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterSeverity]? = nil,
            filterLogSource: [String]? = nil,
            filterContributingOnly: Bool? = nil
        ) {
            self.limit = limit
            self.sort = sort
            self.filterType = filterType
            self.filterSeverity = filterSeverity
            self.filterLogSource = filterLogSource
            self.filterContributingOnly = filterContributingOnly
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterSeverity {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case detectionRule = "detection_rule"
        case misconfiguration
        case identityRisk = "identity_risk"
    }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery {
    public enum FilterSeverity: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
    }
}
