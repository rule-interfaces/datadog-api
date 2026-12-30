public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageAttributes: Hashable, Sendable, JSON.Coded {
        public var containerCount: Int64?
        public var imageFlavors: [Datadog.ContainerImageFlavor]?
        public var imageTags: [String]?
        public var imagesBuiltAt: [String]?
        public var name: String?
        public var osArchitectures: [String]?
        public var osNames: [String]?
        public var osVersions: [String]?
        public var publishedAt: String?
        public var registry: String?
        public var repoDigest: String?
        public var repository: String?
        public var shortImage: String?
        public var sizes: [Int64]?
        public var sources: [String]?
        public var tags: [String]?
        public var vulnerabilityCount: Datadog.ContainerImageVulnerabilities?

        public init(
            containerCount: Int64? = nil,
            imageFlavors: [Datadog.ContainerImageFlavor]? = nil,
            imageTags: [String]? = nil,
            imagesBuiltAt: [String]? = nil,
            name: String? = nil,
            osArchitectures: [String]? = nil,
            osNames: [String]? = nil,
            osVersions: [String]? = nil,
            publishedAt: String? = nil,
            registry: String? = nil,
            repoDigest: String? = nil,
            repository: String? = nil,
            shortImage: String? = nil,
            sizes: [Int64]? = nil,
            sources: [String]? = nil,
            tags: [String]? = nil,
            vulnerabilityCount: Datadog.ContainerImageVulnerabilities? = nil
        ) {
            self.containerCount = containerCount
            self.imageFlavors = imageFlavors
            self.imageTags = imageTags
            self.imagesBuiltAt = imagesBuiltAt
            self.name = name
            self.osArchitectures = osArchitectures
            self.osNames = osNames
            self.osVersions = osVersions
            self.publishedAt = publishedAt
            self.registry = registry
            self.repoDigest = repoDigest
            self.repository = repository
            self.shortImage = shortImage
            self.sizes = sizes
            self.sources = sources
            self.tags = tags
            self.vulnerabilityCount = vulnerabilityCount
        }
    }
}
