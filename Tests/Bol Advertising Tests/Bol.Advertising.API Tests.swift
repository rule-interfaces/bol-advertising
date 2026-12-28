import Bol_Advertising
import Byte
import GS1_General_Specifications_Standard
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Bol.Advertising.API Tests` {}

extension `Bol.Advertising.API Tests` {
    static func bytes(_ text: Swift.String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Bol.Advertising.Path {
        Bol.Advertising.Path(
            Bol.Advertising.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: Self.bytes(body)) })
        )
    }

    @Test
    func `account budgets are listed with one request of the described method, address, headers and body`() async throws {
        let api = Bol.Advertising.Path(
            Bol.Advertising.API(sending: { request in
                guard request.method == .post,
                    request.target.reference == "/advertiser/sponsored-products/budget-management/account-budgets/list",
                    request.headers[.contentType].map(\.text) == ["application/json"],
                    Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"page":1,"pageSize":5}"#
                else { return HTTP.Router.Response(status: .badRequest) }
                return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"accountBudgets":[]}"#))
            })
        )
        let reply = try await api.accountBudgets.list(page: 1, pageSize: 5)

        #expect(reply.accountBudgets.isEmpty)
    }

    @Test
    func `an ad's EAN is a GTIN that stays readable as it was sent`() throws {
        let ad = try Bol.Advertising.AdResponse.coder.parse(
            json: try JSON.coder.parse(
                Self.bytes(#"{"adId":"1","adGroupId":"2","campaignId":"3","ean":"0842776106209","state":"ENABLED","constraints":[],"adConstraints":[]}"#).span
            )
        )

        #expect(ad.ean.value == (try GS1.GeneralSpecificationsStandard.GTIN("0842776106209")))
        #expect(ad.ean.text == "0842776106209")
    }

    @Test
    func `a bid is written with its amount in euros`() throws {
        let written = try Bol.Advertising.Bid.coder.json(.init(amount: 0.5))
        let expected = try JSON.coder.parse(Self.bytes(#"{"amount":0.5,"currency":"EUR"}"#).span)

        #expect(Self.members(written) == Self.members(expected))
    }

    @Test
    func `a refusal gives bol's title, detail and violations`() async {
        let body =
            #"{"type":"https://api.bol.com/problems","title":"Error validating request.","status":400,"detail":"Bad request","violations":[{"name":"page","reason":"Too high."}]}"#

        await #expect(
            throws: Bol.Advertising.Failure.refused(
                .badRequest,
                title: "Error validating request.",
                detail: "Bad request",
                violations: [.init(name: "page", reason: "Too high.")]
            )
        ) {
            _ = try await Self.answering(.badRequest, body).budgetSettings.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Bol.Advertising.Failure.refused(.forbidden, title: "Forbidden", detail: nil, violations: [])
        var response = HTTP.Router.Response(status: .ok)
        try Bol.Advertising.Failure.refusal.serialize(failure, into: &response)

        #expect(try Bol.Advertising.Failure.refusal.parse(&response) == failure)
    }
}
