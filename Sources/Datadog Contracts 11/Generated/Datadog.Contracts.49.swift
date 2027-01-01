import Coder_Macros
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete { get }
            var bulkExport: DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport { get }
            var convert: DatadogContracts11.V2.SecurityMonitoring.Rules.Convert { get }
            var health: DatadogContracts11.V2.SecurityMonitoring.Rules.Health { get }
            var hygiene: DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene { get }
            var proposals: DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals { get }
            var test: DatadogContracts11.V2.SecurityMonitoring.Rules.Test { get }
            var validation: DatadogContracts11.V2.SecurityMonitoring.Rules.Validation { get }
            var restore: DatadogContracts11.V2.SecurityMonitoring.Rules.Restore { get }
            var versionHistory: DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.Rules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringListRulesResponse
            func create(_ request: Datadog.SecurityMonitoringRuleCreatePayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse
            func update(ruleId: String, _ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Request.Update) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse
            func delete(ruleId: String) async throws(Datadog.Failure)
            func testRuleId(ruleId: String, _ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Request.TestRuleId) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleTestResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/rules"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Rules.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules"
        HTTP.Body.json(Datadog.SecurityMonitoringRuleCreatePayload.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/rules/health")
        "api/v2/security_monitoring/rules"
        \.ruleId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/security_monitoring/rules/bulk_delete")
        "api/v2/security_monitoring/rules"
        \.ruleId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.TestRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules"
        \.ruleId
        "test"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Request.TestRuleId.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var query: String?
        public var sort: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, query: String? = nil, sort: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.query = query
            self.sort = sort
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("calculatedFields")
        public var calculatedFields: [Datadog.CalculatedField]?
        public var cases: [Datadog.SecurityMonitoringRuleCase]?
        @Named("complianceSignalOptions")
        public var complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions?
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        @Named("groupSignalsBy")
        public var groupSignalsBy: [String]?
        @Named("hasExtendedTitle")
        public var hasExtendedTitle: Bool?
        @Named("isEnabled")
        public var isEnabled: Bool?
        public var message: String?
        public var name: String?
        public var options: Datadog.SecurityMonitoringRuleOptions?
        public var queries: [Datadog.SecurityMonitoringRuleQuery]?
        @Named("referenceTables")
        public var referenceTables: [Datadog.SecurityMonitoringReferenceTable]?
        @Named("schedulingOptions")
        public var schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions?
        public var tags: [String]?
        @Named("thirdPartyCases")
        public var thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCase]?
        public var version: Int32?

        @inline(never)
        public init(
            calculatedFields: [Datadog.CalculatedField]? = nil,
            cases: [Datadog.SecurityMonitoringRuleCase]? = nil,
            complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions? = nil,
            customMessage: String? = nil,
            customName: String? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            groupSignalsBy: [String]? = nil,
            hasExtendedTitle: Bool? = nil,
            isEnabled: Bool? = nil,
            message: String? = nil,
            name: String? = nil,
            options: Datadog.SecurityMonitoringRuleOptions? = nil,
            queries: [Datadog.SecurityMonitoringRuleQuery]? = nil,
            referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
            schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions? = nil,
            tags: [String]? = nil,
            thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCase]? = nil,
            version: Int32? = nil
        ) {
            self.calculatedFields = calculatedFields
            self.cases = cases
            self.complianceSignalOptions = complianceSignalOptions
            self.customMessage = customMessage
            self.customName = customName
            self.filters = filters
            self.groupSignalsBy = groupSignalsBy
            self.hasExtendedTitle = hasExtendedTitle
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.referenceTables = referenceTables
            self.schedulingOptions = schedulingOptions
            self.tags = tags
            self.thirdPartyCases = thirdPartyCases
            self.version = version
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRuleId: Hashable, Sendable, JSON.Coded {
        public var rule: Datadog.SecurityMonitoringStandardRuleTestPayload?
        @Named("ruleQueryPayloads")
        public var ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]?

        public init(rule: Datadog.SecurityMonitoringStandardRuleTestPayload? = nil, ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]? = nil) {
            self.rule = rule
            self.ruleQueryPayloads = ruleQueryPayloads
        }
    }
}
