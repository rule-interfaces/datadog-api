public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HourlyUsage: HourlyUsage.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Usage.HourlyUsage.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.HourlyUsageResponse
        }
    }
}

extension DatadogContracts13.V2.Usage.HourlyUsage: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.HourlyUsage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/hourly_usage"
        HTTP.Query.form(DatadogContracts13.V2.Usage.HourlyUsage.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Usage.HourlyUsage {
    public enum Request {}
}

extension DatadogContracts13.V2.Usage.HourlyUsage.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[timestamp][start]")
        public var filterTimestampStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("filter[product_families]")
        public var filterProductFamilies: String
        @Named("filter[timestamp][end]")
        public var filterTimestampEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[include_descendants]")
        public var filterIncludeDescendants: Bool?
        @Named("filter[include_connected_accounts]")
        public var filterIncludeConnectedAccounts: Bool?
        @Named("filter[include_breakdown]")
        public var filterIncludeBreakdown: Bool?
        @Named("filter[versions]")
        public var filterVersions: String?
        @Named("page[limit]")
        public var pageLimit: Int32?
        @Named("page[next_record_id]")
        public var pageNextRecordId: String?

        public init(
            filterTimestampStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            filterProductFamilies: String,
            filterTimestampEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterIncludeDescendants: Bool? = nil,
            filterIncludeConnectedAccounts: Bool? = nil,
            filterIncludeBreakdown: Bool? = nil,
            filterVersions: String? = nil,
            pageLimit: Int32? = nil,
            pageNextRecordId: String? = nil
        ) {
            self.filterTimestampStart = filterTimestampStart
            self.filterProductFamilies = filterProductFamilies
            self.filterTimestampEnd = filterTimestampEnd
            self.filterIncludeDescendants = filterIncludeDescendants
            self.filterIncludeConnectedAccounts = filterIncludeConnectedAccounts
            self.filterIncludeBreakdown = filterIncludeBreakdown
            self.filterVersions = filterVersions
            self.pageLimit = pageLimit
            self.pageNextRecordId = pageNextRecordId
        }
    }
}
