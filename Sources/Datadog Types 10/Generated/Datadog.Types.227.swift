import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("additionalOwners")
        public var additionalOwners: [Datadog.EntityV3MetadataAdditionalOwnersItems]?
        public var contacts: [Datadog.EntityV3MetadataContactsItems]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("inheritFrom")
        public var inheritFrom: String?
        public var links: [Datadog.EntityV3MetadataLinksItems]?
        public var managed: JSON?
        public var namespace: String?
        public var owner: String?
        public var tags: [String]?

        public init(
            name: String,
            additionalOwners: [Datadog.EntityV3MetadataAdditionalOwnersItems]? = nil,
            contacts: [Datadog.EntityV3MetadataContactsItems]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            id: String? = nil,
            inheritFrom: String? = nil,
            links: [Datadog.EntityV3MetadataLinksItems]? = nil,
            managed: JSON? = nil,
            namespace: String? = nil,
            owner: String? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.additionalOwners = additionalOwners
            self.contacts = contacts
            self.description = description
            self.displayName = displayName
            self.id = id
            self.inheritFrom = inheritFrom
            self.links = links
            self.managed = managed
            self.namespace = namespace
            self.owner = owner
            self.tags = tags
        }
    }
}
