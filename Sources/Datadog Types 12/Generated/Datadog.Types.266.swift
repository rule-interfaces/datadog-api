public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCIndicator: Hashable, Sendable, JSON.Coded {
        public var asGeo: Datadog.IoCGeoLocation?
        public var asType: String?
        public var benignSources: [Datadog.IoCSource]?
        public var categories: [String]?
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var indicator: String?
        public var indicatorType: String?
        public var isMuted: Bool?
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logMatches: Int64?
        public var mAsType: Datadog.IoCIndicator.MAsType?
        public var mPersistence: Datadog.IoCIndicator.MPersistence?
        public var mSignal: Datadog.IoCIndicator.MSignal?
        public var mSources: Datadog.IoCIndicator.MSources?
        public var maliciousSources: [Datadog.IoCSource]?
        public var maxTrustScore: Datadog.IoCIndicator.MaxTrustScore?
        public var muteReason: String?
        public var muteScope: String?
        public var score: Double?
        public var signalMatches: Int64?
        public var signalTier: Int64?
        public var suspiciousSources: [Datadog.IoCSource]?
        public var tags: [String]?
        public var triageState: Datadog.IoCIndicator.TriageState?
        public var triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triagedBy: String?

        public init(
            asGeo: Datadog.IoCGeoLocation? = nil,
            asType: String? = nil,
            benignSources: [Datadog.IoCSource]? = nil,
            categories: [String]? = nil,
            firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            isMuted: Bool? = nil,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logMatches: Int64? = nil,
            mAsType: Datadog.IoCIndicator.MAsType? = nil,
            mPersistence: Datadog.IoCIndicator.MPersistence? = nil,
            mSignal: Datadog.IoCIndicator.MSignal? = nil,
            mSources: Datadog.IoCIndicator.MSources? = nil,
            maliciousSources: [Datadog.IoCSource]? = nil,
            maxTrustScore: Datadog.IoCIndicator.MaxTrustScore? = nil,
            muteReason: String? = nil,
            muteScope: String? = nil,
            score: Double? = nil,
            signalMatches: Int64? = nil,
            signalTier: Int64? = nil,
            suspiciousSources: [Datadog.IoCSource]? = nil,
            tags: [String]? = nil,
            triageState: Datadog.IoCIndicator.TriageState? = nil,
            triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            triagedBy: String? = nil
        ) {
            self.asGeo = asGeo
            self.asType = asType
            self.benignSources = benignSources
            self.categories = categories
            self.firstSeen = firstSeen
            self.id = id
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.isMuted = isMuted
            self.lastSeen = lastSeen
            self.logMatches = logMatches
            self.mAsType = mAsType
            self.mPersistence = mPersistence
            self.mSignal = mSignal
            self.mSources = mSources
            self.maliciousSources = maliciousSources
            self.maxTrustScore = maxTrustScore
            self.muteReason = muteReason
            self.muteScope = muteScope
            self.score = score
            self.signalMatches = signalMatches
            self.signalTier = signalTier
            self.suspiciousSources = suspiciousSources
            self.tags = tags
            self.triageState = triageState
            self.triagedAt = triagedAt
            self.triagedBy = triagedBy
        }
    }
}

extension Datadog.IoCIndicator.MAsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator.MPersistence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator.MSignal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator.MSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator.MaxTrustScore {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator.TriageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_reviewed": .notReviewed
            case "reviewed": .reviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReviewed: "not_reviewed"
        case .reviewed: "reviewed"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicator {
    public enum MAsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicator {
    public enum MPersistence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicator {
    public enum MSignal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicator {
    public enum MSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicator {
    public enum MaxTrustScore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicator {
    public enum TriageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReviewed
        case reviewed
        case other(String)
    }
}
