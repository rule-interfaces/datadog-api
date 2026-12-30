public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerAttributes: Hashable, Sendable, JSON.Coded {
        public var containerId: String?
        public var createdAt: String?
        public var host: String?
        public var imageDigest: String?
        public var imageName: String?
        public var imageTags: [String]?
        public var name: String?
        public var startedAt: String?
        public var state: String?
        public var tags: [String]?

        public init(
            containerId: String? = nil,
            createdAt: String? = nil,
            host: String? = nil,
            imageDigest: String? = nil,
            imageName: String? = nil,
            imageTags: [String]? = nil,
            name: String? = nil,
            startedAt: String? = nil,
            state: String? = nil,
            tags: [String]? = nil
        ) {
            self.containerId = containerId
            self.createdAt = createdAt
            self.host = host
            self.imageDigest = imageDigest
            self.imageName = imageName
            self.imageTags = imageTags
            self.name = name
            self.startedAt = startedAt
            self.state = state
            self.tags = tags
        }
    }
}
