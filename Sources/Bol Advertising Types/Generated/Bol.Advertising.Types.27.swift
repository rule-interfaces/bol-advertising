public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdResponse: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("adGroupId")
        public var adGroupId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var state: Bol.Advertising.AdResponse.State
        public var constraints: [String]
        @Named("adConstraints")
        public var adConstraints: [Bol.Advertising.AdResponse.AdConstraints]

        public init(
            adId: String,
            campaignId: String,
            adGroupId: String,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            state: Bol.Advertising.AdResponse.State,
            constraints: [String],
            adConstraints: [Bol.Advertising.AdResponse.AdConstraints]
        ) {
            self.adId = adId
            self.campaignId = campaignId
            self.adGroupId = adGroupId
            self.ean = ean
            self.state = state
            self.constraints = constraints
            self.adConstraints = adConstraints
        }
    }
}

extension Bol.Advertising.AdResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "ARCHIVED": .archived
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .archived: "ARCHIVED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.AdResponse.AdConstraints.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKLISTED": .blocklisted
            case "NOT_BEST_OFFER": .notBestOffer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocklisted: "BLOCKLISTED"
        case .notBestOffer: "NOT_BEST_OFFER"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.AdResponse.AdConstraints.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NL": .nl
            case "BE": .be
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "NL"
        case .be: "BE"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.AdResponse.AdConstraints {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocklisted
        case notBestOffer
        case other(String)
    }
}

extension Bol.Advertising.AdResponse.AdConstraints {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension Bol.Advertising.AdResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension Bol.Advertising.AdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdConstraints: Hashable, Sendable, JSON.Coded {
        public var reason: Bol.Advertising.AdResponse.AdConstraints.Reason?
        public var country: Bol.Advertising.AdResponse.AdConstraints.Country?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reason: Bol.Advertising.AdResponse.AdConstraints.Reason? = nil,
            country: Bol.Advertising.AdResponse.AdConstraints.Country? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reason = reason
            self.country = country
            self.creationDateTime = creationDateTime
        }
    }
}
