public import Datadog_Contracts_10
public import Datadog_Contracts_11
public import Datadog_Contracts_12
public import Datadog_Contracts_13
public import Datadog_Contracts_14
public import Datadog_Contracts_15
public import Datadog_Contracts_16
public import Datadog_Contracts_17
public import Datadog_Contracts_18
public import Datadog_Contracts_19
public import Datadog_Contracts_20
public import Datadog_Contracts_21
public import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Contracts_4
public import Datadog_Contracts_5
public import Datadog_Contracts_6
public import Datadog_Contracts_7
public import Datadog_Contracts_8
public import Datadog_Contracts_9
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var actionsDatastores: DatadogContracts3.V2.ActionsDatastores { get }
            var actions: DatadogContracts3.V2.Actions { get }
            var agenthealth: DatadogContracts3.V2.Agenthealth { get }
            var agentlessScanning: DatadogContracts3.V2.AgentlessScanning { get }
            var aiGuard: DatadogContracts3.V2.AiGuard { get }
            var aiImpact: DatadogContracts3.V2.AiImpact { get }
            var annotation: DatadogContracts3.V2.Annotation { get }
            var anonymizeUsers: DatadogContracts3.V2.AnonymizeUsers { get }
            var apiKeys: DatadogContracts4.V2.ApiKeys { get }
            var apicatalog: DatadogContracts4.V2.Apicatalog { get }
            var apm: DatadogContracts4.V2.Apm { get }
            var appBuilder: DatadogContracts4.V2.AppBuilder { get }
            var applicationKeys: DatadogContracts4.V2.ApplicationKeys { get }
            var audit: DatadogContracts4.V2.Audit { get }
            var authnMappings: DatadogContracts4.V2.AuthnMappings { get }
            var bitsAi: DatadogContracts4.V2.BitsAi { get }
            var budgets: DatadogContracts4.V2.Budgets { get }
            var casesValue: DatadogContracts5.V2.CasesValue { get }
            var catalog: DatadogContracts5.V2.Catalog { get }
            var ci: DatadogContracts5.V2.Ci { get }
            var cilogs: DatadogContracts5.V2.Cilogs { get }
            var cloudIntegration: DatadogContracts5.V2.CloudIntegration { get }
            var cloudSecurityManagement: DatadogContracts6.V2.CloudSecurityManagement { get }
            var cloudinventoryservice: DatadogContracts6.V2.Cloudinventoryservice { get }
            var codeCoverage: DatadogContracts6.V2.CodeCoverage { get }
            var complianceFindings: DatadogContracts6.V2.ComplianceFindings { get }
            var containerImages: DatadogContracts6.V2.ContainerImages { get }
            var containers: DatadogContracts6.V2.Containers { get }
            var cost: DatadogContracts6.V2.Cost { get }
            var costByTag: DatadogContracts6.V2.CostByTag { get }
            var csm: DatadogContracts6.V2.Csm { get }
            var currentUser: DatadogContracts7.V2.CurrentUser { get }
            var dashboard: DatadogContracts7.V2.Dashboard { get }
            var dashboards: DatadogContracts7.V2.Dashboards { get }
            var dataCapture: DatadogContracts7.V2.DataCapture { get }
            var dataObservability: DatadogContracts7.V2.DataObservability { get }
            var datasets: DatadogContracts7.V2.Datasets { get }
            var ddsql: DatadogContracts7.V2.Ddsql { get }
            var deletion: DatadogContracts7.V2.Deletion { get }
            var dem: DatadogContracts7.V2.Dem { get }
            var deploymentGates: DatadogContracts7.V2.DeploymentGates { get }
            var deployments: DatadogContracts7.V2.Deployments { get }
            var domainAllowlist: DatadogContracts7.V2.DomainAllowlist { get }
            var dora: DatadogContracts7.V2.Dora { get }
            var downtime: DatadogContracts7.V2.Downtime { get }
            var errorTracking: DatadogContracts7.V2.ErrorTracking { get }
            var eudm: DatadogContracts7.V2.Eudm { get }
            var events: DatadogContracts8.V2.Events { get }
            var experiments: DatadogContracts8.V2.Experiments { get }
            var featureFlags: DatadogContracts9.V2.FeatureFlags { get }
            var fleet: DatadogContracts9.V2.Fleet { get }
            var folders: DatadogContracts9.V2.Folders { get }
            var forms: DatadogContracts9.V2.Forms { get }
            var globalOrgs: DatadogContracts9.V2.GlobalOrgs { get }
            var governance: DatadogContracts9.V2.Governance { get }
            var gpu: DatadogContracts10.V2.Gpu { get }
            var hamr: DatadogContracts10.V2.Hamr { get }
            var identityProviders: DatadogContracts10.V2.IdentityProviders { get }
            var idp: DatadogContracts10.V2.Idp { get }
            var incidents: DatadogContracts10.V2.Incidents { get }
            var integrationInterfaces: DatadogContracts11.V2.IntegrationInterfaces { get }
            var integration: DatadogContracts12.V2.Integration { get }
            var integrations: DatadogContracts13.V2.Integrations { get }
            var ipAllowlist: DatadogContracts13.V2.IpAllowlist { get }
            var kubernetes: DatadogContracts13.V2.Kubernetes { get }
            var llmObs: DatadogContracts13.V2.LlmObs { get }
            var login: DatadogContracts14.V2.Login { get }
            var logs: DatadogContracts14.V2.Logs { get }
            var maintenanceWindows: DatadogContracts14.V2.MaintenanceWindows { get }
            var metrics: DatadogContracts14.V2.Metrics { get }
            var modelGroups: DatadogContracts15.V2.ModelGroups { get }
            var modelLabApi: DatadogContracts15.V2.ModelLabApi { get }
            var models: DatadogContracts15.V2.Models { get }
            var monitor: DatadogContracts15.V2.Monitor { get }
            var ndm: DatadogContracts15.V2.Ndm { get }
            var network: DatadogContracts15.V2.Network { get }
            var oauth2: DatadogContracts15.V2.Oauth2 { get }
            var obsPipelines: DatadogContracts15.V2.ObsPipelines { get }
            var onCall: DatadogContracts15.V2.OnCall { get }
            var org: DatadogContracts16.V2.Org { get }
            var orgAuthorizedClients: DatadogContracts16.V2.OrgAuthorizedClients { get }
            var orgConfigs: DatadogContracts16.V2.OrgConfigs { get }
            var orgConnections: DatadogContracts16.V2.OrgConnections { get }
            var orgGroupMemberships: DatadogContracts16.V2.OrgGroupMemberships { get }
            var orgGroupPolicies: DatadogContracts16.V2.OrgGroupPolicies { get }
            var orgGroupPolicyConfigs: DatadogContracts16.V2.OrgGroupPolicyConfigs { get }
            var orgGroupPolicyOverrides: DatadogContracts16.V2.OrgGroupPolicyOverrides { get }
            var orgGroupPolicySuggestions: DatadogContracts16.V2.OrgGroupPolicySuggestions { get }
            var orgGroups: DatadogContracts16.V2.OrgGroups { get }
            var permissions: DatadogContracts16.V2.Permissions { get }
            var personalAccessTokens: DatadogContracts16.V2.PersonalAccessTokens { get }
            var policies: DatadogContracts16.V2.Policies { get }
            var postureManagement: DatadogContracts16.V2.PostureManagement { get }
            var powerpacks: DatadogContracts16.V2.Powerpacks { get }
            var processes: DatadogContracts16.V2.Processes { get }
            var prodlytics: DatadogContracts16.V2.Prodlytics { get }
            var productAnalytics: DatadogContracts16.V2.ProductAnalytics { get }
            var productCatalog: DatadogContracts16.V2.ProductCatalog { get }
            var providerModels: DatadogContracts16.V2.ProviderModels { get }
            var providers: DatadogContracts16.V2.Providers { get }
            var prunedTrace: DatadogContracts17.V2.PrunedTrace { get }
            var query: DatadogContracts17.V2.Query { get }
            var rateLimits: DatadogContracts17.V2.RateLimits { get }
            var referenceTables: DatadogContracts17.V2.ReferenceTables { get }
            var remoteConfig: DatadogContracts17.V2.RemoteConfig { get }
            var replay: DatadogContracts17.V2.Replay { get }
            var reporting: DatadogContracts17.V2.Reporting { get }
            var restrictionPolicy: DatadogContracts17.V2.RestrictionPolicy { get }
            var roles: DatadogContracts17.V2.Roles { get }
            var routingRules: DatadogContracts17.V2.RoutingRules { get }
            var rum: DatadogContracts18.V2.Rum { get }
            var samlConfigurations: DatadogContracts18.V2.SamlConfigurations { get }
            var scorecard: DatadogContracts18.V2.Scorecard { get }
            var seats: DatadogContracts19.V2.Seats { get }
            var securityEntities: DatadogContracts19.V2.SecurityEntities { get }
            var security: DatadogContracts25.V2.Security { get }
            var securityMonitoring: DatadogContracts25.V2.SecurityMonitoring { get }
            var sensitiveDataScanner: DatadogContracts19.V2.SensitiveDataScanner { get }
            var series: DatadogContracts19.V2.Series { get }
            var serviceAccounts: DatadogContracts19.V2.ServiceAccounts { get }
            var services: DatadogContracts19.V2.Services { get }
            var siemHistoricalDetections: DatadogContracts19.V2.SiemHistoricalDetections { get }
            var slo: DatadogContracts19.V2.Slo { get }
            var snapshot: DatadogContracts19.V2.Snapshot { get }
            var sourcemaps: DatadogContracts19.V2.Sourcemaps { get }
            var spans: DatadogContracts19.V2.Spans { get }
            var staticAnalysisSca: DatadogContracts19.V2.StaticAnalysisSca { get }
            var staticAnalysis: DatadogContracts19.V2.StaticAnalysis { get }
            var statuspages: DatadogContracts20.V2.Statuspages { get }
            var stegadography: DatadogContracts20.V2.Stegadography { get }
            var synthetics: DatadogContracts20.V2.Synthetics { get }
            var tags: DatadogContracts20.V2.Tags { get }
            var team: DatadogContracts20.V2.Team { get }
            var teamHierarchyLinks: DatadogContracts21.V2.TeamHierarchyLinks { get }
            var test: DatadogContracts21.V2.Test { get }
            var timeseriesAnomalyInvestigations: DatadogContracts21.V2.TimeseriesAnomalyInvestigations { get }
            var trace: DatadogContracts21.V2.Trace { get }
            var usage: DatadogContracts21.V2.Usage { get }
            var userAuthorizedClients: DatadogContracts21.V2.UserAuthorizedClients { get }
            var userInvitations: DatadogContracts21.V2.UserInvitations { get }
            var users: DatadogContracts21.V2.Users { get }
            var validate: DatadogContracts21.V2.Validate { get }
            var validateKeys: DatadogContracts21.V2.ValidateKeys { get }
            var webIntegrations: DatadogContracts21.V2.WebIntegrations { get }
            var widgets: DatadogContracts21.V2.Widgets { get }
            var wif: DatadogContracts21.V2.Wif { get }
            var workflows: DatadogContracts21.V2.Workflows { get }
        }
    }
}

extension DatadogContracts.API.V2: HTTP.Interface {}

extension DatadogContracts.API.V2 {
    public typealias ActionsDatastores = DatadogContracts3.V2.ActionsDatastores
}

extension DatadogContracts.API.V2 {
    public typealias Actions = DatadogContracts3.V2.Actions
}

extension DatadogContracts.API.V2 {
    public typealias Agenthealth = DatadogContracts3.V2.Agenthealth
}

extension DatadogContracts.API.V2 {
    public typealias AgentlessScanning = DatadogContracts3.V2.AgentlessScanning
}

extension DatadogContracts.API.V2 {
    public typealias AiGuard = DatadogContracts3.V2.AiGuard
}

extension DatadogContracts.API.V2 {
    public typealias AiImpact = DatadogContracts3.V2.AiImpact
}

extension DatadogContracts.API.V2 {
    public typealias Annotation = DatadogContracts3.V2.Annotation
}

extension DatadogContracts.API.V2 {
    public typealias AnonymizeUsers = DatadogContracts3.V2.AnonymizeUsers
}

extension DatadogContracts.API.V2 {
    public typealias ApiKeys = DatadogContracts4.V2.ApiKeys
}

extension DatadogContracts.API.V2 {
    public typealias Apicatalog = DatadogContracts4.V2.Apicatalog
}

extension DatadogContracts.API.V2 {
    public typealias Apm = DatadogContracts4.V2.Apm
}

extension DatadogContracts.API.V2 {
    public typealias AppBuilder = DatadogContracts4.V2.AppBuilder
}

extension DatadogContracts.API.V2 {
    public typealias ApplicationKeys = DatadogContracts4.V2.ApplicationKeys
}

extension DatadogContracts.API.V2 {
    public typealias Audit = DatadogContracts4.V2.Audit
}

extension DatadogContracts.API.V2 {
    public typealias AuthnMappings = DatadogContracts4.V2.AuthnMappings
}

extension DatadogContracts.API.V2 {
    public typealias BitsAi = DatadogContracts4.V2.BitsAi
}

extension DatadogContracts.API.V2 {
    public typealias Budgets = DatadogContracts4.V2.Budgets
}

extension DatadogContracts.API.V2 {
    public typealias CasesValue = DatadogContracts5.V2.CasesValue
}

extension DatadogContracts.API.V2 {
    public typealias Catalog = DatadogContracts5.V2.Catalog
}

extension DatadogContracts.API.V2 {
    public typealias Ci = DatadogContracts5.V2.Ci
}

extension DatadogContracts.API.V2 {
    public typealias Cilogs = DatadogContracts5.V2.Cilogs
}

extension DatadogContracts.API.V2 {
    public typealias CloudIntegration = DatadogContracts5.V2.CloudIntegration
}

extension DatadogContracts.API.V2 {
    public typealias CloudSecurityManagement = DatadogContracts6.V2.CloudSecurityManagement
}

extension DatadogContracts.API.V2 {
    public typealias Cloudinventoryservice = DatadogContracts6.V2.Cloudinventoryservice
}

extension DatadogContracts.API.V2 {
    public typealias CodeCoverage = DatadogContracts6.V2.CodeCoverage
}

extension DatadogContracts.API.V2 {
    public typealias ComplianceFindings = DatadogContracts6.V2.ComplianceFindings
}

extension DatadogContracts.API.V2 {
    public typealias ContainerImages = DatadogContracts6.V2.ContainerImages
}

extension DatadogContracts.API.V2 {
    public typealias Containers = DatadogContracts6.V2.Containers
}

extension DatadogContracts.API.V2 {
    public typealias Cost = DatadogContracts6.V2.Cost
}

extension DatadogContracts.API.V2 {
    public typealias CostByTag = DatadogContracts6.V2.CostByTag
}

extension DatadogContracts.API.V2 {
    public typealias Csm = DatadogContracts6.V2.Csm
}

extension DatadogContracts.API.V2 {
    public typealias CurrentUser = DatadogContracts7.V2.CurrentUser
}

extension DatadogContracts.API.V2 {
    public typealias Dashboard = DatadogContracts7.V2.Dashboard
}

extension DatadogContracts.API.V2 {
    public typealias Dashboards = DatadogContracts7.V2.Dashboards
}

extension DatadogContracts.API.V2 {
    public typealias DataCapture = DatadogContracts7.V2.DataCapture
}

extension DatadogContracts.API.V2 {
    public typealias DataObservability = DatadogContracts7.V2.DataObservability
}

extension DatadogContracts.API.V2 {
    public typealias Datasets = DatadogContracts7.V2.Datasets
}

extension DatadogContracts.API.V2 {
    public typealias Ddsql = DatadogContracts7.V2.Ddsql
}

extension DatadogContracts.API.V2 {
    public typealias Deletion = DatadogContracts7.V2.Deletion
}

extension DatadogContracts.API.V2 {
    public typealias Dem = DatadogContracts7.V2.Dem
}

extension DatadogContracts.API.V2 {
    public typealias DeploymentGates = DatadogContracts7.V2.DeploymentGates
}

extension DatadogContracts.API.V2 {
    public typealias Deployments = DatadogContracts7.V2.Deployments
}

extension DatadogContracts.API.V2 {
    public typealias DomainAllowlist = DatadogContracts7.V2.DomainAllowlist
}

extension DatadogContracts.API.V2 {
    public typealias Dora = DatadogContracts7.V2.Dora
}

extension DatadogContracts.API.V2 {
    public typealias Downtime = DatadogContracts7.V2.Downtime
}

extension DatadogContracts.API.V2 {
    public typealias ErrorTracking = DatadogContracts7.V2.ErrorTracking
}

extension DatadogContracts.API.V2 {
    public typealias Eudm = DatadogContracts7.V2.Eudm
}

extension DatadogContracts.API.V2 {
    public typealias Events = DatadogContracts8.V2.Events
}

extension DatadogContracts.API.V2 {
    public typealias Experiments = DatadogContracts8.V2.Experiments
}

extension DatadogContracts.API.V2 {
    public typealias FeatureFlags = DatadogContracts9.V2.FeatureFlags
}

extension DatadogContracts.API.V2 {
    public typealias Fleet = DatadogContracts9.V2.Fleet
}

extension DatadogContracts.API.V2 {
    public typealias Folders = DatadogContracts9.V2.Folders
}

extension DatadogContracts.API.V2 {
    public typealias Forms = DatadogContracts9.V2.Forms
}

extension DatadogContracts.API.V2 {
    public typealias GlobalOrgs = DatadogContracts9.V2.GlobalOrgs
}

extension DatadogContracts.API.V2 {
    public typealias Governance = DatadogContracts9.V2.Governance
}

extension DatadogContracts.API.V2 {
    public typealias Gpu = DatadogContracts10.V2.Gpu
}

extension DatadogContracts.API.V2 {
    public typealias Hamr = DatadogContracts10.V2.Hamr
}

extension DatadogContracts.API.V2 {
    public typealias IdentityProviders = DatadogContracts10.V2.IdentityProviders
}

extension DatadogContracts.API.V2 {
    public typealias Idp = DatadogContracts10.V2.Idp
}

extension DatadogContracts.API.V2 {
    public typealias Incidents = DatadogContracts10.V2.Incidents
}

extension DatadogContracts.API.V2 {
    public typealias IntegrationInterfaces = DatadogContracts11.V2.IntegrationInterfaces
}

extension DatadogContracts.API.V2 {
    public typealias Integration = DatadogContracts12.V2.Integration
}

extension DatadogContracts.API.V2 {
    public typealias Integrations = DatadogContracts13.V2.Integrations
}

extension DatadogContracts.API.V2 {
    public typealias IpAllowlist = DatadogContracts13.V2.IpAllowlist
}

extension DatadogContracts.API.V2 {
    public typealias Kubernetes = DatadogContracts13.V2.Kubernetes
}

extension DatadogContracts.API.V2 {
    public typealias LlmObs = DatadogContracts13.V2.LlmObs
}

extension DatadogContracts.API.V2 {
    public typealias Login = DatadogContracts14.V2.Login
}

extension DatadogContracts.API.V2 {
    public typealias Logs = DatadogContracts14.V2.Logs
}

extension DatadogContracts.API.V2 {
    public typealias MaintenanceWindows = DatadogContracts14.V2.MaintenanceWindows
}

extension DatadogContracts.API.V2 {
    public typealias Metrics = DatadogContracts14.V2.Metrics
}

extension DatadogContracts.API.V2 {
    public typealias ModelGroups = DatadogContracts15.V2.ModelGroups
}

extension DatadogContracts.API.V2 {
    public typealias ModelLabApi = DatadogContracts15.V2.ModelLabApi
}

extension DatadogContracts.API.V2 {
    public typealias Models = DatadogContracts15.V2.Models
}

extension DatadogContracts.API.V2 {
    public typealias Monitor = DatadogContracts15.V2.Monitor
}

extension DatadogContracts.API.V2 {
    public typealias Ndm = DatadogContracts15.V2.Ndm
}

extension DatadogContracts.API.V2 {
    public typealias Network = DatadogContracts15.V2.Network
}

extension DatadogContracts.API.V2 {
    public typealias Oauth2 = DatadogContracts15.V2.Oauth2
}

extension DatadogContracts.API.V2 {
    public typealias ObsPipelines = DatadogContracts15.V2.ObsPipelines
}

extension DatadogContracts.API.V2 {
    public typealias OnCall = DatadogContracts15.V2.OnCall
}

extension DatadogContracts.API.V2 {
    public typealias Org = DatadogContracts16.V2.Org
}

extension DatadogContracts.API.V2 {
    public typealias OrgAuthorizedClients = DatadogContracts16.V2.OrgAuthorizedClients
}

extension DatadogContracts.API.V2 {
    public typealias OrgConfigs = DatadogContracts16.V2.OrgConfigs
}

extension DatadogContracts.API.V2 {
    public typealias OrgConnections = DatadogContracts16.V2.OrgConnections
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupMemberships = DatadogContracts16.V2.OrgGroupMemberships
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicies = DatadogContracts16.V2.OrgGroupPolicies
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicyConfigs = DatadogContracts16.V2.OrgGroupPolicyConfigs
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicyOverrides = DatadogContracts16.V2.OrgGroupPolicyOverrides
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicySuggestions = DatadogContracts16.V2.OrgGroupPolicySuggestions
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroups = DatadogContracts16.V2.OrgGroups
}

extension DatadogContracts.API.V2 {
    public typealias Permissions = DatadogContracts16.V2.Permissions
}

extension DatadogContracts.API.V2 {
    public typealias PersonalAccessTokens = DatadogContracts16.V2.PersonalAccessTokens
}

extension DatadogContracts.API.V2 {
    public typealias Policies = DatadogContracts16.V2.Policies
}

extension DatadogContracts.API.V2 {
    public typealias PostureManagement = DatadogContracts16.V2.PostureManagement
}

extension DatadogContracts.API.V2 {
    public typealias Powerpacks = DatadogContracts16.V2.Powerpacks
}

extension DatadogContracts.API.V2 {
    public typealias Processes = DatadogContracts16.V2.Processes
}

extension DatadogContracts.API.V2 {
    public typealias Prodlytics = DatadogContracts16.V2.Prodlytics
}

extension DatadogContracts.API.V2 {
    public typealias ProductAnalytics = DatadogContracts16.V2.ProductAnalytics
}

extension DatadogContracts.API.V2 {
    public typealias ProductCatalog = DatadogContracts16.V2.ProductCatalog
}

extension DatadogContracts.API.V2 {
    public typealias ProviderModels = DatadogContracts16.V2.ProviderModels
}

extension DatadogContracts.API.V2 {
    public typealias Providers = DatadogContracts16.V2.Providers
}

extension DatadogContracts.API.V2 {
    public typealias PrunedTrace = DatadogContracts17.V2.PrunedTrace
}

extension DatadogContracts.API.V2 {
    public typealias Query = DatadogContracts17.V2.Query
}

extension DatadogContracts.API.V2 {
    public typealias RateLimits = DatadogContracts17.V2.RateLimits
}

extension DatadogContracts.API.V2 {
    public typealias ReferenceTables = DatadogContracts17.V2.ReferenceTables
}

extension DatadogContracts.API.V2 {
    public typealias RemoteConfig = DatadogContracts17.V2.RemoteConfig
}

extension DatadogContracts.API.V2 {
    public typealias Replay = DatadogContracts17.V2.Replay
}

extension DatadogContracts.API.V2 {
    public typealias Reporting = DatadogContracts17.V2.Reporting
}

extension DatadogContracts.API.V2 {
    public typealias RestrictionPolicy = DatadogContracts17.V2.RestrictionPolicy
}

extension DatadogContracts.API.V2 {
    public typealias Roles = DatadogContracts17.V2.Roles
}

extension DatadogContracts.API.V2 {
    public typealias RoutingRules = DatadogContracts17.V2.RoutingRules
}

extension DatadogContracts.API.V2 {
    public typealias Rum = DatadogContracts18.V2.Rum
}

extension DatadogContracts.API.V2 {
    public typealias SamlConfigurations = DatadogContracts18.V2.SamlConfigurations
}

extension DatadogContracts.API.V2 {
    public typealias Scorecard = DatadogContracts18.V2.Scorecard
}

extension DatadogContracts.API.V2 {
    public typealias Seats = DatadogContracts19.V2.Seats
}

extension DatadogContracts.API.V2 {
    public typealias SecurityEntities = DatadogContracts19.V2.SecurityEntities
}

extension DatadogContracts.API.V2 {
    public typealias Security = DatadogContracts25.V2.Security
}

extension DatadogContracts.API.V2 {
    public typealias SecurityMonitoring = DatadogContracts25.V2.SecurityMonitoring
}

extension DatadogContracts.API.V2 {
    public typealias SensitiveDataScanner = DatadogContracts19.V2.SensitiveDataScanner
}

extension DatadogContracts.API.V2 {
    public typealias Series = DatadogContracts19.V2.Series
}

extension DatadogContracts.API.V2 {
    public typealias ServiceAccounts = DatadogContracts19.V2.ServiceAccounts
}

extension DatadogContracts.API.V2 {
    public typealias Services = DatadogContracts19.V2.Services
}

extension DatadogContracts.API.V2 {
    public typealias SiemHistoricalDetections = DatadogContracts19.V2.SiemHistoricalDetections
}

extension DatadogContracts.API.V2 {
    public typealias Slo = DatadogContracts19.V2.Slo
}

extension DatadogContracts.API.V2 {
    public typealias Snapshot = DatadogContracts19.V2.Snapshot
}

extension DatadogContracts.API.V2 {
    public typealias Sourcemaps = DatadogContracts19.V2.Sourcemaps
}

extension DatadogContracts.API.V2 {
    public typealias Spans = DatadogContracts19.V2.Spans
}

extension DatadogContracts.API.V2 {
    public typealias StaticAnalysisSca = DatadogContracts19.V2.StaticAnalysisSca
}

extension DatadogContracts.API.V2 {
    public typealias StaticAnalysis = DatadogContracts19.V2.StaticAnalysis
}

extension DatadogContracts.API.V2 {
    public typealias Statuspages = DatadogContracts20.V2.Statuspages
}

extension DatadogContracts.API.V2 {
    public typealias Stegadography = DatadogContracts20.V2.Stegadography
}

extension DatadogContracts.API.V2 {
    public typealias Synthetics = DatadogContracts20.V2.Synthetics
}

extension DatadogContracts.API.V2 {
    public typealias Tags = DatadogContracts20.V2.Tags
}

extension DatadogContracts.API.V2 {
    public typealias Team = DatadogContracts20.V2.Team
}

extension DatadogContracts.API.V2 {
    public typealias TeamHierarchyLinks = DatadogContracts21.V2.TeamHierarchyLinks
}

extension DatadogContracts.API.V2 {
    public typealias Test = DatadogContracts21.V2.Test
}

extension DatadogContracts.API.V2 {
    public typealias TimeseriesAnomalyInvestigations = DatadogContracts21.V2.TimeseriesAnomalyInvestigations
}

extension DatadogContracts.API.V2 {
    public typealias Trace = DatadogContracts21.V2.Trace
}

extension DatadogContracts.API.V2 {
    public typealias Usage = DatadogContracts21.V2.Usage
}

extension DatadogContracts.API.V2 {
    public typealias UserAuthorizedClients = DatadogContracts21.V2.UserAuthorizedClients
}

extension DatadogContracts.API.V2 {
    public typealias UserInvitations = DatadogContracts21.V2.UserInvitations
}

extension DatadogContracts.API.V2 {
    public typealias Users = DatadogContracts21.V2.Users
}

extension DatadogContracts.API.V2 {
    public typealias Validate = DatadogContracts21.V2.Validate
}

extension DatadogContracts.API.V2 {
    public typealias ValidateKeys = DatadogContracts21.V2.ValidateKeys
}

extension DatadogContracts.API.V2 {
    public typealias WebIntegrations = DatadogContracts21.V2.WebIntegrations
}

extension DatadogContracts.API.V2 {
    public typealias Widgets = DatadogContracts21.V2.Widgets
}

extension DatadogContracts.API.V2 {
    public typealias Wif = DatadogContracts21.V2.Wif
}

extension DatadogContracts.API.V2 {
    public typealias Workflows = DatadogContracts21.V2.Workflows
}
