import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Scorecard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts18.V2.Scorecard.Campaigns.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListCampaignsResponse
            func create(_ request: DatadogContracts18.V2.Scorecard.Campaigns.Request.Create) async throws(Datadog.Failure) -> Datadog.CampaignResponse
            func get(campaignId: String, _ query: DatadogContracts18.V2.Scorecard.Campaigns.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CampaignResponse
            func replace(campaignId: String, _ request: DatadogContracts18.V2.Scorecard.Campaigns.Request.Replace) async throws(Datadog.Failure) -> Datadog.CampaignResponse
            func delete(campaignId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns: HTTP.Interface {}

extension DatadogContracts18.V2.Scorecard.Campaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/campaigns"
        HTTP.Query.form(DatadogContracts18.V2.Scorecard.Campaigns.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/scorecard/campaigns"
        HTTP.Body.json(DatadogContracts18.V2.Scorecard.Campaigns.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/campaigns"
        \.campaignId
        HTTP.Query.form(DatadogContracts18.V2.Scorecard.Campaigns.Request.GetQuery.self)
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/scorecard/campaigns"
        \.campaignId
        HTTP.Body.json(DatadogContracts18.V2.Scorecard.Campaigns.Request.Replace.self)
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/scorecard/campaigns"
        \.campaignId
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns {
    public enum Request {}
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("filter[campaign][name]")
        public var filterCampaignName: String?
        @Named("filter[campaign][status]")
        public var filterCampaignStatus: String?
        @Named("filter[campaign][owner]")
        public var filterCampaignOwner: String?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil, filterCampaignName: String? = nil, filterCampaignStatus: String? = nil, filterCampaignOwner: String? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.filterCampaignName = filterCampaignName
            self.filterCampaignStatus = filterCampaignStatus
            self.filterCampaignOwner = filterCampaignOwner
        }
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateCampaignRequestData

        public init(data: Datadog.CreateCampaignRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        public var includeMeta: Bool?

        public init(include: String? = nil, includeMeta: Bool? = nil) {
            self.include = include
            self.includeMeta = includeMeta
        }
    }
}

extension DatadogContracts18.V2.Scorecard.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateCampaignRequestData

        public init(data: Datadog.UpdateCampaignRequestData) {
            self.data = data
        }
    }
}
