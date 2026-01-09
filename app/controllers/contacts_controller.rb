class ContactsController < ApplicationController
before_action :set_contact, only: %i[ show edit update destroy ]
  # GET /contacts or /contacts.json
  def index
    @contacts = Contact.all
  end

  # GET /contacts/1 or /contacts/1.json
  def show
  @contact = Contact.find(params[:id])
# Generate QR code for the contact URL
# #qr_content = contact_url(@contact)
# or only the first phone number
# contact_info = @contact.infos.first&.phone_number || "No Phone"
# qr_content = contact_info
# or we can ganerate vCard
addr = [ @contact.addresses.first&.street,
        @contact.addresses.first&.city,
        @contact.addresses.first&.state,
        @contact.addresses.first&.country,
        @contact.addresses.first&.zip_code ].compact.join(", ")
  addr= "N/A" if addr.blank?

vcard_info = <<~VCARD
  BEGIN:VCARD
  VERSION:3.0

  FN:#{@contact.f_name} #{@contact.l_name}
  TEL:#{@contact.infos.first.phone_number || "N/A"}
  TEL:#{@contact.infos.second&.phone_number || "N/A"}
  EMAIL:#{@contact.infos.first.email || "N/A"}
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
  end

  def all
    @contacts = Contact.all
  end

  # GET /contacts/new
  def new
    @contact = Contact.new
    @contact.infos.build
    @contact.addresses.build
  end

  # GET /contacts/1/edit
  def edit
  end

  # POST /contacts or /contacts.json
  def create
    @contact = Contact.new(contact_params)

    respond_to do |format|
      if @contact.save
        format.html { redirect_to @contact, notice: "Contact was successfully created." }
        format.json { render :show, status: :created, location: @contact }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @contact.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /contacts/1 or /contacts/1.json
  def update
    respond_to do |format|
      if @contact.update(contact_params)
        format.html { redirect_to @contact, notice: "Contact was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @contact }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @contact.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /contacts/1 or /contacts/1.json
  def destroy
    @contact.destroy!

    respond_to do |format|
      format.html { redirect_to contacts_path, notice: "Contact was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_contact
      @contact = Contact.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def contact_params
      # params.expect(contact: [ :f_name, :l_name, :image, :QR ])

      params.require(:contact).permit(:f_name, :l_name, :image, :QR,
        infos_attributes: [ :id, :phone_number, :email, :_destroy ],
        addresses_attributes: [ :id, :street, :city, :state, :zip_code, :country, :_destroy ]
      )
    end
end
