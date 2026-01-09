require "rqrcode"

class Contact < ApplicationRecord
  has_many :infos, dependent: :destroy
  has_many :addresses, dependent: :destroy

  def qr_svg
    qrcode = RQRCode::QRCode.new(qr_content)

    qrcode.as_svg(
      offset: 0,
      color: "000",
      shape_rendering: "crispEdges",
      module_size: 4,
      standalone: true
    )
  end
end
