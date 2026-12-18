# Network Protocols and Email

Computers can communicate only when both sides agree on how to exchange information. A **protocol** is that agreement: it defines message formats, the order of messages, and how participants respond to success or failure. Standards let independently written programs communicate without needing to know each other's implementation language.

## Protocols Work Together

Network communication is built from layers. Each layer has a narrower job, and an application protocol relies on lower layers to carry its messages.

For example, a simplified SMTP connection uses:

1. **SMTP**, the application protocol, to submit or relay email.
2. **TLS (Transport Layer Security)**, when correctly configured, to encrypt the connection and detect tampering in transit.
3. **TCP (Transmission Control Protocol)**, to provide an ordered byte stream between the two systems.
4. **IP (Internet Protocol)**, to route packets between networks.

A **port** identifies a service endpoint on a computer. It is not encryption or authentication by itself; the protocol and the service configuration determine what happens over that connection. Other protocols use different combinations of transports, so this stack is an example rather than a rule for every application.

## SMTP Sends Email

The [Simple Mail Transfer Protocol (SMTP)](https://www.rfc-editor.org/rfc/rfc5321) is used to submit and transfer email. It is not the protocol used to read a mailbox, and it does not define the complete format of an email message; message headers and content have a separate specification, [Internet Message Format (RFC 5322)](https://www.rfc-editor.org/rfc/rfc5322).

A typical path looks like this:

```text
Mail app --SMTP submission--> sender's mail provider
                                    |
                       SMTP relay to recipient's
                       mail server (found through DNS MX)
                                    v
                         recipient's mail server
                                    |
                             stores message
                                    v
                         recipient's mailbox
                                    ^
                                    | IMAP or POP3
                               mail reader
```

In more detail:

1. A mail app submits an outgoing message to its provider. Message submission is commonly configured on TCP port 587, where **STARTTLS** upgrades the connection to TLS, or on port 465 with **implicit TLS**, which starts before SMTP commands.
2. The provider looks up the recipient domain's **MX (mail exchange) record** in the **Domain Name System (DNS)**. An MX record identifies a server responsible for receiving mail for that domain.
3. Mail servers relay the message using SMTP, normally on TCP port 25.
4. The receiving provider stores the message in the recipient's mailbox.
5. A mail reader accesses that mailbox using the **Internet Message Access Protocol (IMAP)** or **Post Office Protocol version 3 (POP3)**. Those are different protocols from SMTP.

The split between submission and relay allows a provider to apply different policies to messages sent by its customers and messages passed between mail servers. The standards describe message submission on port 587 and SMTP relay on port 25; email-specific TLS guidance also covers implicit TLS on port 465.

SMTP is a conversation: one side sends a command and the other responds with a three-digit status code. The sides proceed through a sequence of steps to identify the sender, recipient, and message. A server can reject a message or recipient, and successful submission does not guarantee immediate delivery to the mailbox; the sending system may retry a temporary failure or report a later delivery failure.

## SMTP Is Not HTTP

Both SMTP and the **Hypertext Transfer Protocol (HTTP)** are application protocols, but they solve different problems:

| Protocol | Main job |
| --- | --- |
| [HTTP](https://www.rfc-editor.org/rfc/rfc9110) | Exchange requests and responses for websites and APIs |
| [SMTP](https://www.rfc-editor.org/rfc/rfc5321) | Submit and relay email |
| [IMAP](https://www.rfc-editor.org/rfc/rfc9051) | Access and manage messages in a server mailbox |
| [POP3](https://www.rfc-editor.org/rfc/rfc1939) | Retrieve messages from a server mailbox |
| [DNS](https://www.rfc-editor.org/rfc/rfc1034) | Look up names and records, including the mail servers for a domain |

An application normally uses a library or a provider's service rather than implementing a protocol itself. The distinction still matters when diagnosing a failure: an HTTP API returning an error, a DNS lookup failing, an SMTP server rejecting a recipient, and a TCP connection timing out are different problems at different layers.

## TLS Protects a Connection, Not Every Part of Email

TLS can protect a connection between a mail app and its provider, or between two mail servers when both sides use it and certificates are properly verified. It does not by itself encrypt a message end-to-end from sender to recipient, nor does it mean that stored mail is encrypted. Email may pass through multiple systems, so the protection on one connection should not be mistaken for protection across the entire delivery path.

For SMTP, use a mail provider's documented submission settings rather than guessing ports or disabling certificate checks. Keep credentials out of source code, and do not treat an open TCP port as proof that the service is secure.

## Further Reading

- [SMTP, RFC 5321](https://www.rfc-editor.org/rfc/rfc5321)
- [Internet Message Format, RFC 5322](https://www.rfc-editor.org/rfc/rfc5322)
- [Message Submission for Mail, RFC 6409](https://www.rfc-editor.org/rfc/rfc6409)
- [TLS for Email Submission and Access, RFC 8314](https://www.rfc-editor.org/rfc/rfc8314)
- [HTTP Semantics, RFC 9110](https://www.rfc-editor.org/rfc/rfc9110)
- [Domain Names: Concepts and Facilities, RFC 1034](https://www.rfc-editor.org/rfc/rfc1034)
- [Transmission Control Protocol, RFC 9293](https://www.rfc-editor.org/rfc/rfc9293)
