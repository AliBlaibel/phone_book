module ApplicationHelper
  US_STATES = [
    [ "Alabama", "AL" ],
    [ "Alaska", "AK" ],
    [ "Arizona", "AZ" ],
    [ "California", "CA" ],
    [ "New York", "NY" ],
    [ "Texas", "TX" ]
  ]
  COUNTRIES = [
    [ "United States" ],
    [ "Canada" ],
    [ "Mexico" ],
    [ "United Kingdom" ],
    [ "Australia" ],
    [ "Germany" ],
    [ "France" ],
    [ "India" ],
    [ "China" ],
    [ "Japan" ],
    [ "Iraq" ],
    [ "Brazil" ],
    [ "South Africa" ],
    [ "Italy" ],
    [ "Spain" ],
    [ "Russia" ],
    [ "Netherlands" ],
    [ "Sweden" ],
    [ "Norway" ],
    [ "Denmark" ],
    [ "Jordan" ]
  ]

  def render_qr_code(contact)
    # Generate QR code for the contact URL
    # #qr_content = contact_url(contact)
    # or only the first phone number
    # contact_info = contact.infos.first&.phone_number || "No Phone"
    # qr_content = contact_info
    # or we can ganerate vCard
    addr = [ contact.addresses.first&.street,
          contact.addresses.first&.city,
          contact.addresses.first&.state,
          contact.addresses.first&.country,
          contact.addresses.first&.zip_code ].compact.join(", ")
    addr= "N/A" if addr.blank?

    vcard_info = <<~VCARD
    BEGIN:VCARD
    VERSION:3.0

    FN:#{contact.f_name} #{contact.l_name}
    TEL:#{contact.infos.first&.phone_number || "N/A"}
    TEL:#{contact.infos.second&.phone_number || "N/A"}
    EMAIL:#{contact.infos.first&.email || "N/A"}
    ADR:#{addr}
    END:VCARD
    VCARD

    qrcode = RQRCode::QRCode.new(vcard_info)

    @qr_svg = qrcode.as_svg(
      offset: 0,
      color: "ff0000",
      shape_rendering: "crispEdges",
      module_size: 2,
      standalone: true
    )
    @qr_svg.html_safe
  end
end
