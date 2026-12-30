public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesDependenciesItems: Hashable, Sendable, JSON.Coded {
        public var exclusions: [String]?
        public var group: String?
        public var isDev: Bool?
        public var isDirect: Bool?
        public var language: String?
        public var locations: [Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItems]?
        public var name: String?
        public var opaque: Bool?
        public var packageManager: String?
        public var purl: String?
        public var reachableSymbolProperties: [Datadog.ScaRequestDataAttributesDependenciesItemsReachableSymbolPropertiesItems]?
        public var requiresTransitiveEnrichment: Bool?
        public var targetFrameworks: [String]?
        public var version: String?
        public var versionConstraint: Bool?
        public var versionRange: String?

        public init(
            exclusions: [String]? = nil,
            group: String? = nil,
            isDev: Bool? = nil,
            isDirect: Bool? = nil,
            language: String? = nil,
            locations: [Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItems]? = nil,
            name: String? = nil,
            opaque: Bool? = nil,
            packageManager: String? = nil,
            purl: String? = nil,
            reachableSymbolProperties: [Datadog.ScaRequestDataAttributesDependenciesItemsReachableSymbolPropertiesItems]? = nil,
            requiresTransitiveEnrichment: Bool? = nil,
            targetFrameworks: [String]? = nil,
            version: String? = nil,
            versionConstraint: Bool? = nil,
            versionRange: String? = nil
        ) {
            self.exclusions = exclusions
            self.group = group
            self.isDev = isDev
            self.isDirect = isDirect
            self.language = language
            self.locations = locations
            self.name = name
            self.opaque = opaque
            self.packageManager = packageManager
            self.purl = purl
            self.reachableSymbolProperties = reachableSymbolProperties
            self.requiresTransitiveEnrichment = requiresTransitiveEnrichment
            self.targetFrameworks = targetFrameworks
            self.version = version
            self.versionConstraint = versionConstraint
            self.versionRange = versionRange
        }
    }
}
