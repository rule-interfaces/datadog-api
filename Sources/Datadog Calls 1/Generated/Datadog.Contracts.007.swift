public import Datadog_Contracts_1
public import Datadog_Contracts_10
public import Datadog_Contracts_11
public import Datadog_Contracts_12
public import Datadog_Contracts_13
public import Datadog_Contracts_2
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
            var actionsDatastores: DatadogContracts1.V2.ActionsDatastores { get }
            var actions: DatadogContracts1.V2.Actions { get }
            var agenthealth: DatadogContracts1.V2.Agenthealth { get }
            var agentlessScanning: DatadogContracts1.V2.AgentlessScanning { get }
            var aiGuard: DatadogContracts1.V2.AiGuard { get }
            var aiImpact: DatadogContracts1.V2.AiImpact { get }
            var annotation: DatadogContracts1.V2.Annotation { get }
            var anonymizeUsers: DatadogContracts1.V2.AnonymizeUsers { get }
            var apiKeys: DatadogContracts1.V2.ApiKeys { get }
            var apicatalog: DatadogContracts1.V2.Apicatalog { get }
            var apm: DatadogContracts1.V2.Apm { get }
            var appBuilder: DatadogContracts1.V2.AppBuilder { get }
            var applicationKeys: DatadogContracts1.V2.ApplicationKeys { get }
            var audit: DatadogContracts1.V2.Audit { get }
            var authnMappings: DatadogContracts1.V2.AuthnMappings { get }
            var bitsAi: DatadogContracts1.V2.BitsAi { get }
            var budgets: DatadogContracts1.V2.Budgets { get }
            var casesValue: DatadogContracts1.V2.CasesValue { get }
            var catalog: DatadogContracts2.V2.Catalog { get }
            var ci: DatadogContracts2.V2.Ci { get }
            var cilogs: DatadogContracts2.V2.Cilogs { get }
            var cloudIntegration: DatadogContracts2.V2.CloudIntegration { get }
            var cloudSecurityManagement: DatadogContracts2.V2.CloudSecurityManagement { get }
            var cloudinventoryservice: DatadogContracts2.V2.Cloudinventoryservice { get }
            var codeCoverage: DatadogContracts2.V2.CodeCoverage { get }
            var complianceFindings: DatadogContracts2.V2.ComplianceFindings { get }
            var containerImages: DatadogContracts2.V2.ContainerImages { get }
            var containers: DatadogContracts2.V2.Containers { get }
            var cost: DatadogContracts2.V2.Cost { get }
            var costByTag: DatadogContracts2.V2.CostByTag { get }
            var csm: DatadogContracts2.V2.Csm { get }
            var currentUser: DatadogContracts2.V2.CurrentUser { get }
            var dashboard: DatadogContracts2.V2.Dashboard { get }
            var dashboards: DatadogContracts2.V2.Dashboards { get }
            var dataCapture: DatadogContracts2.V2.DataCapture { get }
            var dataObservability: DatadogContracts2.V2.DataObservability { get }
            var datasets: DatadogContracts2.V2.Datasets { get }
            var ddsql: DatadogContracts3.V2.Ddsql { get }
            var deletion: DatadogContracts3.V2.Deletion { get }
            var dem: DatadogContracts3.V2.Dem { get }
            var deploymentGates: DatadogContracts3.V2.DeploymentGates { get }
            var deployments: DatadogContracts3.V2.Deployments { get }
            var domainAllowlist: DatadogContracts3.V2.DomainAllowlist { get }
            var dora: DatadogContracts3.V2.Dora { get }
            var downtime: DatadogContracts3.V2.Downtime { get }
            var errorTracking: DatadogContracts3.V2.ErrorTracking { get }
            var eudm: DatadogContracts3.V2.Eudm { get }
            var events: DatadogContracts3.V2.Events { get }
            var experiments: DatadogContracts3.V2.Experiments { get }
            var featureFlags: DatadogContracts4.V2.FeatureFlags { get }
            var fleet: DatadogContracts4.V2.Fleet { get }
            var folders: DatadogContracts4.V2.Folders { get }
            var forms: DatadogContracts4.V2.Forms { get }
            var globalOrgs: DatadogContracts4.V2.GlobalOrgs { get }
            var governance: DatadogContracts4.V2.Governance { get }
            var gpu: DatadogContracts4.V2.Gpu { get }
            var hamr: DatadogContracts4.V2.Hamr { get }
            var identityProviders: DatadogContracts4.V2.IdentityProviders { get }
            var idp: DatadogContracts4.V2.Idp { get }
            var incidents: DatadogContracts5.V2.Incidents { get }
            var integrationInterfaces: DatadogContracts5.V2.IntegrationInterfaces { get }
            var integration: DatadogContracts6.V2.Integration { get }
            var integrations: DatadogContracts6.V2.Integrations { get }
            var ipAllowlist: DatadogContracts6.V2.IpAllowlist { get }
            var kubernetes: DatadogContracts6.V2.Kubernetes { get }
            var llmObs: DatadogContracts7.V2.LlmObs { get }
            var login: DatadogContracts7.V2.Login { get }
            var logs: DatadogContracts7.V2.Logs { get }
            var maintenanceWindows: DatadogContracts7.V2.MaintenanceWindows { get }
            var metrics: DatadogContracts7.V2.Metrics { get }
            var modelGroups: DatadogContracts8.V2.ModelGroups { get }
            var modelLabApi: DatadogContracts8.V2.ModelLabApi { get }
            var models: DatadogContracts8.V2.Models { get }
            var monitor: DatadogContracts8.V2.Monitor { get }
            var ndm: DatadogContracts8.V2.Ndm { get }
            var network: DatadogContracts8.V2.Network { get }
            var oauth2: DatadogContracts8.V2.Oauth2 { get }
            var obsPipelines: DatadogContracts8.V2.ObsPipelines { get }
            var onCall: DatadogContracts8.V2.OnCall { get }
            var org: DatadogContracts8.V2.Org { get }
            var orgAuthorizedClients: DatadogContracts8.V2.OrgAuthorizedClients { get }
            var orgConfigs: DatadogContracts8.V2.OrgConfigs { get }
            var orgConnections: DatadogContracts8.V2.OrgConnections { get }
            var orgGroupMemberships: DatadogContracts8.V2.OrgGroupMemberships { get }
            var orgGroupPolicies: DatadogContracts8.V2.OrgGroupPolicies { get }
            var orgGroupPolicyConfigs: DatadogContracts8.V2.OrgGroupPolicyConfigs { get }
            var orgGroupPolicyOverrides: DatadogContracts8.V2.OrgGroupPolicyOverrides { get }
            var orgGroupPolicySuggestions: DatadogContracts8.V2.OrgGroupPolicySuggestions { get }
            var orgGroups: DatadogContracts8.V2.OrgGroups { get }
            var permissions: DatadogContracts8.V2.Permissions { get }
            var personalAccessTokens: DatadogContracts8.V2.PersonalAccessTokens { get }
            var policies: DatadogContracts8.V2.Policies { get }
            var postureManagement: DatadogContracts8.V2.PostureManagement { get }
            var powerpacks: DatadogContracts8.V2.Powerpacks { get }
            var processes: DatadogContracts8.V2.Processes { get }
            var prodlytics: DatadogContracts8.V2.Prodlytics { get }
            var productAnalytics: DatadogContracts9.V2.ProductAnalytics { get }
            var productCatalog: DatadogContracts9.V2.ProductCatalog { get }
            var providerModels: DatadogContracts9.V2.ProviderModels { get }
            var providers: DatadogContracts9.V2.Providers { get }
            var prunedTrace: DatadogContracts9.V2.PrunedTrace { get }
            var query: DatadogContracts9.V2.Query { get }
            var rateLimits: DatadogContracts9.V2.RateLimits { get }
            var referenceTables: DatadogContracts9.V2.ReferenceTables { get }
            var remoteConfig: DatadogContracts9.V2.RemoteConfig { get }
            var replay: DatadogContracts9.V2.Replay { get }
            var reporting: DatadogContracts9.V2.Reporting { get }
            var restrictionPolicy: DatadogContracts9.V2.RestrictionPolicy { get }
            var roles: DatadogContracts9.V2.Roles { get }
            var routingRules: DatadogContracts9.V2.RoutingRules { get }
            var rum: DatadogContracts10.V2.Rum { get }
            var samlConfigurations: DatadogContracts10.V2.SamlConfigurations { get }
            var scorecard: DatadogContracts10.V2.Scorecard { get }
            var seats: DatadogContracts10.V2.Seats { get }
            var securityEntities: DatadogContracts10.V2.SecurityEntities { get }
            var security: DatadogContracts10.V2.Security { get }
            var securityMonitoring: DatadogContracts11.V2.SecurityMonitoring { get }
            var sensitiveDataScanner: DatadogContracts11.V2.SensitiveDataScanner { get }
            var series: DatadogContracts11.V2.Series { get }
            var serviceAccounts: DatadogContracts11.V2.ServiceAccounts { get }
            var services: DatadogContracts11.V2.Services { get }
            var siemHistoricalDetections: DatadogContracts12.V2.SiemHistoricalDetections { get }
            var slo: DatadogContracts12.V2.Slo { get }
            var snapshot: DatadogContracts12.V2.Snapshot { get }
            var sourcemaps: DatadogContracts12.V2.Sourcemaps { get }
            var spans: DatadogContracts12.V2.Spans { get }
            var staticAnalysisSca: DatadogContracts12.V2.StaticAnalysisSca { get }
            var staticAnalysis: DatadogContracts12.V2.StaticAnalysis { get }
            var statuspages: DatadogContracts12.V2.Statuspages { get }
            var stegadography: DatadogContracts12.V2.Stegadography { get }
            var synthetics: DatadogContracts12.V2.Synthetics { get }
            var tags: DatadogContracts12.V2.Tags { get }
            var team: DatadogContracts13.V2.Team { get }
            var teamHierarchyLinks: DatadogContracts13.V2.TeamHierarchyLinks { get }
            var test: DatadogContracts13.V2.Test { get }
            var timeseriesAnomalyInvestigations: DatadogContracts13.V2.TimeseriesAnomalyInvestigations { get }
            var trace: DatadogContracts13.V2.Trace { get }
            var usage: DatadogContracts13.V2.Usage { get }
            var userAuthorizedClients: DatadogContracts13.V2.UserAuthorizedClients { get }
            var userInvitations: DatadogContracts13.V2.UserInvitations { get }
            var users: DatadogContracts13.V2.Users { get }
            var validate: DatadogContracts13.V2.Validate { get }
            var validateKeys: DatadogContracts13.V2.ValidateKeys { get }
            var webIntegrations: DatadogContracts13.V2.WebIntegrations { get }
            var widgets: DatadogContracts13.V2.Widgets { get }
            var wif: DatadogContracts13.V2.Wif { get }
            var workflows: DatadogContracts13.V2.Workflows { get }
        }
    }
}

extension DatadogContracts.API.V2: HTTP.Interface {}

extension DatadogContracts.API.V2 {
    public typealias ActionsDatastores = DatadogContracts1.V2.ActionsDatastores
}

extension DatadogContracts.API.V2 {
    public typealias Actions = DatadogContracts1.V2.Actions
}

extension DatadogContracts.API.V2 {
    public typealias Agenthealth = DatadogContracts1.V2.Agenthealth
}

extension DatadogContracts.API.V2 {
    public typealias AgentlessScanning = DatadogContracts1.V2.AgentlessScanning
}

extension DatadogContracts.API.V2 {
    public typealias AiGuard = DatadogContracts1.V2.AiGuard
}

extension DatadogContracts.API.V2 {
    public typealias AiImpact = DatadogContracts1.V2.AiImpact
}

extension DatadogContracts.API.V2 {
    public typealias Annotation = DatadogContracts1.V2.Annotation
}

extension DatadogContracts.API.V2 {
    public typealias AnonymizeUsers = DatadogContracts1.V2.AnonymizeUsers
}

extension DatadogContracts.API.V2 {
    public typealias ApiKeys = DatadogContracts1.V2.ApiKeys
}

extension DatadogContracts.API.V2 {
    public typealias Apicatalog = DatadogContracts1.V2.Apicatalog
}

extension DatadogContracts.API.V2 {
    public typealias Apm = DatadogContracts1.V2.Apm
}

extension DatadogContracts.API.V2 {
    public typealias AppBuilder = DatadogContracts1.V2.AppBuilder
}

extension DatadogContracts.API.V2 {
    public typealias ApplicationKeys = DatadogContracts1.V2.ApplicationKeys
}

extension DatadogContracts.API.V2 {
    public typealias Audit = DatadogContracts1.V2.Audit
}

extension DatadogContracts.API.V2 {
    public typealias AuthnMappings = DatadogContracts1.V2.AuthnMappings
}

extension DatadogContracts.API.V2 {
    public typealias BitsAi = DatadogContracts1.V2.BitsAi
}

extension DatadogContracts.API.V2 {
    public typealias Budgets = DatadogContracts1.V2.Budgets
}

extension DatadogContracts.API.V2 {
    public typealias CasesValue = DatadogContracts1.V2.CasesValue
}

extension DatadogContracts.API.V2 {
    public typealias Catalog = DatadogContracts2.V2.Catalog
}

extension DatadogContracts.API.V2 {
    public typealias Ci = DatadogContracts2.V2.Ci
}

extension DatadogContracts.API.V2 {
    public typealias Cilogs = DatadogContracts2.V2.Cilogs
}

extension DatadogContracts.API.V2 {
    public typealias CloudIntegration = DatadogContracts2.V2.CloudIntegration
}

extension DatadogContracts.API.V2 {
    public typealias CloudSecurityManagement = DatadogContracts2.V2.CloudSecurityManagement
}

extension DatadogContracts.API.V2 {
    public typealias Cloudinventoryservice = DatadogContracts2.V2.Cloudinventoryservice
}

extension DatadogContracts.API.V2 {
    public typealias CodeCoverage = DatadogContracts2.V2.CodeCoverage
}

extension DatadogContracts.API.V2 {
    public typealias ComplianceFindings = DatadogContracts2.V2.ComplianceFindings
}

extension DatadogContracts.API.V2 {
    public typealias ContainerImages = DatadogContracts2.V2.ContainerImages
}

extension DatadogContracts.API.V2 {
    public typealias Containers = DatadogContracts2.V2.Containers
}

extension DatadogContracts.API.V2 {
    public typealias Cost = DatadogContracts2.V2.Cost
}

extension DatadogContracts.API.V2 {
    public typealias CostByTag = DatadogContracts2.V2.CostByTag
}

extension DatadogContracts.API.V2 {
    public typealias Csm = DatadogContracts2.V2.Csm
}

extension DatadogContracts.API.V2 {
    public typealias CurrentUser = DatadogContracts2.V2.CurrentUser
}

extension DatadogContracts.API.V2 {
    public typealias Dashboard = DatadogContracts2.V2.Dashboard
}

extension DatadogContracts.API.V2 {
    public typealias Dashboards = DatadogContracts2.V2.Dashboards
}

extension DatadogContracts.API.V2 {
    public typealias DataCapture = DatadogContracts2.V2.DataCapture
}

extension DatadogContracts.API.V2 {
    public typealias DataObservability = DatadogContracts2.V2.DataObservability
}

extension DatadogContracts.API.V2 {
    public typealias Datasets = DatadogContracts2.V2.Datasets
}

extension DatadogContracts.API.V2 {
    public typealias Ddsql = DatadogContracts3.V2.Ddsql
}

extension DatadogContracts.API.V2 {
    public typealias Deletion = DatadogContracts3.V2.Deletion
}

extension DatadogContracts.API.V2 {
    public typealias Dem = DatadogContracts3.V2.Dem
}

extension DatadogContracts.API.V2 {
    public typealias DeploymentGates = DatadogContracts3.V2.DeploymentGates
}

extension DatadogContracts.API.V2 {
    public typealias Deployments = DatadogContracts3.V2.Deployments
}

extension DatadogContracts.API.V2 {
    public typealias DomainAllowlist = DatadogContracts3.V2.DomainAllowlist
}

extension DatadogContracts.API.V2 {
    public typealias Dora = DatadogContracts3.V2.Dora
}

extension DatadogContracts.API.V2 {
    public typealias Downtime = DatadogContracts3.V2.Downtime
}

extension DatadogContracts.API.V2 {
    public typealias ErrorTracking = DatadogContracts3.V2.ErrorTracking
}

extension DatadogContracts.API.V2 {
    public typealias Eudm = DatadogContracts3.V2.Eudm
}

extension DatadogContracts.API.V2 {
    public typealias Events = DatadogContracts3.V2.Events
}

extension DatadogContracts.API.V2 {
    public typealias Experiments = DatadogContracts3.V2.Experiments
}

extension DatadogContracts.API.V2 {
    public typealias FeatureFlags = DatadogContracts4.V2.FeatureFlags
}

extension DatadogContracts.API.V2 {
    public typealias Fleet = DatadogContracts4.V2.Fleet
}

extension DatadogContracts.API.V2 {
    public typealias Folders = DatadogContracts4.V2.Folders
}

extension DatadogContracts.API.V2 {
    public typealias Forms = DatadogContracts4.V2.Forms
}

extension DatadogContracts.API.V2 {
    public typealias GlobalOrgs = DatadogContracts4.V2.GlobalOrgs
}

extension DatadogContracts.API.V2 {
    public typealias Governance = DatadogContracts4.V2.Governance
}

extension DatadogContracts.API.V2 {
    public typealias Gpu = DatadogContracts4.V2.Gpu
}

extension DatadogContracts.API.V2 {
    public typealias Hamr = DatadogContracts4.V2.Hamr
}

extension DatadogContracts.API.V2 {
    public typealias IdentityProviders = DatadogContracts4.V2.IdentityProviders
}

extension DatadogContracts.API.V2 {
    public typealias Idp = DatadogContracts4.V2.Idp
}

extension DatadogContracts.API.V2 {
    public typealias Incidents = DatadogContracts5.V2.Incidents
}

extension DatadogContracts.API.V2 {
    public typealias IntegrationInterfaces = DatadogContracts5.V2.IntegrationInterfaces
}

extension DatadogContracts.API.V2 {
    public typealias Integration = DatadogContracts6.V2.Integration
}

extension DatadogContracts.API.V2 {
    public typealias Integrations = DatadogContracts6.V2.Integrations
}

extension DatadogContracts.API.V2 {
    public typealias IpAllowlist = DatadogContracts6.V2.IpAllowlist
}

extension DatadogContracts.API.V2 {
    public typealias Kubernetes = DatadogContracts6.V2.Kubernetes
}

extension DatadogContracts.API.V2 {
    public typealias LlmObs = DatadogContracts7.V2.LlmObs
}

extension DatadogContracts.API.V2 {
    public typealias Login = DatadogContracts7.V2.Login
}

extension DatadogContracts.API.V2 {
    public typealias Logs = DatadogContracts7.V2.Logs
}

extension DatadogContracts.API.V2 {
    public typealias MaintenanceWindows = DatadogContracts7.V2.MaintenanceWindows
}

extension DatadogContracts.API.V2 {
    public typealias Metrics = DatadogContracts7.V2.Metrics
}

extension DatadogContracts.API.V2 {
    public typealias ModelGroups = DatadogContracts8.V2.ModelGroups
}

extension DatadogContracts.API.V2 {
    public typealias ModelLabApi = DatadogContracts8.V2.ModelLabApi
}

extension DatadogContracts.API.V2 {
    public typealias Models = DatadogContracts8.V2.Models
}

extension DatadogContracts.API.V2 {
    public typealias Monitor = DatadogContracts8.V2.Monitor
}

extension DatadogContracts.API.V2 {
    public typealias Ndm = DatadogContracts8.V2.Ndm
}

extension DatadogContracts.API.V2 {
    public typealias Network = DatadogContracts8.V2.Network
}

extension DatadogContracts.API.V2 {
    public typealias Oauth2 = DatadogContracts8.V2.Oauth2
}

extension DatadogContracts.API.V2 {
    public typealias ObsPipelines = DatadogContracts8.V2.ObsPipelines
}

extension DatadogContracts.API.V2 {
    public typealias OnCall = DatadogContracts8.V2.OnCall
}

extension DatadogContracts.API.V2 {
    public typealias Org = DatadogContracts8.V2.Org
}

extension DatadogContracts.API.V2 {
    public typealias OrgAuthorizedClients = DatadogContracts8.V2.OrgAuthorizedClients
}

extension DatadogContracts.API.V2 {
    public typealias OrgConfigs = DatadogContracts8.V2.OrgConfigs
}

extension DatadogContracts.API.V2 {
    public typealias OrgConnections = DatadogContracts8.V2.OrgConnections
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupMemberships = DatadogContracts8.V2.OrgGroupMemberships
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicies = DatadogContracts8.V2.OrgGroupPolicies
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicyConfigs = DatadogContracts8.V2.OrgGroupPolicyConfigs
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicyOverrides = DatadogContracts8.V2.OrgGroupPolicyOverrides
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroupPolicySuggestions = DatadogContracts8.V2.OrgGroupPolicySuggestions
}

extension DatadogContracts.API.V2 {
    public typealias OrgGroups = DatadogContracts8.V2.OrgGroups
}

extension DatadogContracts.API.V2 {
    public typealias Permissions = DatadogContracts8.V2.Permissions
}

extension DatadogContracts.API.V2 {
    public typealias PersonalAccessTokens = DatadogContracts8.V2.PersonalAccessTokens
}

extension DatadogContracts.API.V2 {
    public typealias Policies = DatadogContracts8.V2.Policies
}

extension DatadogContracts.API.V2 {
    public typealias PostureManagement = DatadogContracts8.V2.PostureManagement
}

extension DatadogContracts.API.V2 {
    public typealias Powerpacks = DatadogContracts8.V2.Powerpacks
}

extension DatadogContracts.API.V2 {
    public typealias Processes = DatadogContracts8.V2.Processes
}

extension DatadogContracts.API.V2 {
    public typealias Prodlytics = DatadogContracts8.V2.Prodlytics
}

extension DatadogContracts.API.V2 {
    public typealias ProductAnalytics = DatadogContracts9.V2.ProductAnalytics
}

extension DatadogContracts.API.V2 {
    public typealias ProductCatalog = DatadogContracts9.V2.ProductCatalog
}

extension DatadogContracts.API.V2 {
    public typealias ProviderModels = DatadogContracts9.V2.ProviderModels
}

extension DatadogContracts.API.V2 {
    public typealias Providers = DatadogContracts9.V2.Providers
}

extension DatadogContracts.API.V2 {
    public typealias PrunedTrace = DatadogContracts9.V2.PrunedTrace
}

extension DatadogContracts.API.V2 {
    public typealias Query = DatadogContracts9.V2.Query
}

extension DatadogContracts.API.V2 {
    public typealias RateLimits = DatadogContracts9.V2.RateLimits
}

extension DatadogContracts.API.V2 {
    public typealias ReferenceTables = DatadogContracts9.V2.ReferenceTables
}

extension DatadogContracts.API.V2 {
    public typealias RemoteConfig = DatadogContracts9.V2.RemoteConfig
}

extension DatadogContracts.API.V2 {
    public typealias Replay = DatadogContracts9.V2.Replay
}

extension DatadogContracts.API.V2 {
    public typealias Reporting = DatadogContracts9.V2.Reporting
}

extension DatadogContracts.API.V2 {
    public typealias RestrictionPolicy = DatadogContracts9.V2.RestrictionPolicy
}

extension DatadogContracts.API.V2 {
    public typealias Roles = DatadogContracts9.V2.Roles
}

extension DatadogContracts.API.V2 {
    public typealias RoutingRules = DatadogContracts9.V2.RoutingRules
}

extension DatadogContracts.API.V2 {
    public typealias Rum = DatadogContracts10.V2.Rum
}

extension DatadogContracts.API.V2 {
    public typealias SamlConfigurations = DatadogContracts10.V2.SamlConfigurations
}

extension DatadogContracts.API.V2 {
    public typealias Scorecard = DatadogContracts10.V2.Scorecard
}

extension DatadogContracts.API.V2 {
    public typealias Seats = DatadogContracts10.V2.Seats
}

extension DatadogContracts.API.V2 {
    public typealias SecurityEntities = DatadogContracts10.V2.SecurityEntities
}

extension DatadogContracts.API.V2 {
    public typealias Security = DatadogContracts10.V2.Security
}

extension DatadogContracts.API.V2 {
    public typealias SecurityMonitoring = DatadogContracts11.V2.SecurityMonitoring
}

extension DatadogContracts.API.V2 {
    public typealias SensitiveDataScanner = DatadogContracts11.V2.SensitiveDataScanner
}

extension DatadogContracts.API.V2 {
    public typealias Series = DatadogContracts11.V2.Series
}

extension DatadogContracts.API.V2 {
    public typealias ServiceAccounts = DatadogContracts11.V2.ServiceAccounts
}

extension DatadogContracts.API.V2 {
    public typealias Services = DatadogContracts11.V2.Services
}

extension DatadogContracts.API.V2 {
    public typealias SiemHistoricalDetections = DatadogContracts12.V2.SiemHistoricalDetections
}

extension DatadogContracts.API.V2 {
    public typealias Slo = DatadogContracts12.V2.Slo
}

extension DatadogContracts.API.V2 {
    public typealias Snapshot = DatadogContracts12.V2.Snapshot
}

extension DatadogContracts.API.V2 {
    public typealias Sourcemaps = DatadogContracts12.V2.Sourcemaps
}

extension DatadogContracts.API.V2 {
    public typealias Spans = DatadogContracts12.V2.Spans
}

extension DatadogContracts.API.V2 {
    public typealias StaticAnalysisSca = DatadogContracts12.V2.StaticAnalysisSca
}

extension DatadogContracts.API.V2 {
    public typealias StaticAnalysis = DatadogContracts12.V2.StaticAnalysis
}

extension DatadogContracts.API.V2 {
    public typealias Statuspages = DatadogContracts12.V2.Statuspages
}

extension DatadogContracts.API.V2 {
    public typealias Stegadography = DatadogContracts12.V2.Stegadography
}

extension DatadogContracts.API.V2 {
    public typealias Synthetics = DatadogContracts12.V2.Synthetics
}

extension DatadogContracts.API.V2 {
    public typealias Tags = DatadogContracts12.V2.Tags
}

extension DatadogContracts.API.V2 {
    public typealias Team = DatadogContracts13.V2.Team
}

extension DatadogContracts.API.V2 {
    public typealias TeamHierarchyLinks = DatadogContracts13.V2.TeamHierarchyLinks
}

extension DatadogContracts.API.V2 {
    public typealias Test = DatadogContracts13.V2.Test
}

extension DatadogContracts.API.V2 {
    public typealias TimeseriesAnomalyInvestigations = DatadogContracts13.V2.TimeseriesAnomalyInvestigations
}

extension DatadogContracts.API.V2 {
    public typealias Trace = DatadogContracts13.V2.Trace
}

extension DatadogContracts.API.V2 {
    public typealias Usage = DatadogContracts13.V2.Usage
}

extension DatadogContracts.API.V2 {
    public typealias UserAuthorizedClients = DatadogContracts13.V2.UserAuthorizedClients
}

extension DatadogContracts.API.V2 {
    public typealias UserInvitations = DatadogContracts13.V2.UserInvitations
}

extension DatadogContracts.API.V2 {
    public typealias Users = DatadogContracts13.V2.Users
}

extension DatadogContracts.API.V2 {
    public typealias Validate = DatadogContracts13.V2.Validate
}

extension DatadogContracts.API.V2 {
    public typealias ValidateKeys = DatadogContracts13.V2.ValidateKeys
}

extension DatadogContracts.API.V2 {
    public typealias WebIntegrations = DatadogContracts13.V2.WebIntegrations
}

extension DatadogContracts.API.V2 {
    public typealias Widgets = DatadogContracts13.V2.Widgets
}

extension DatadogContracts.API.V2 {
    public typealias Wif = DatadogContracts13.V2.Wif
}

extension DatadogContracts.API.V2 {
    public typealias Workflows = DatadogContracts13.V2.Workflows
}
