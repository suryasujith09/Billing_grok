CREATE TABLE "CompanyProfile" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "legalName" TEXT NOT NULL DEFAULT '',
    "logoUrl" TEXT NOT NULL DEFAULT '',
    "address" TEXT NOT NULL DEFAULT '',
    "city" TEXT NOT NULL DEFAULT '',
    "state" TEXT NOT NULL DEFAULT '',
    "stateCode" TEXT NOT NULL DEFAULT '',
    "pincode" TEXT NOT NULL DEFAULT '',
    "phone" TEXT NOT NULL DEFAULT '',
    "email" TEXT NOT NULL DEFAULT '',
    "gstin" TEXT NOT NULL DEFAULT '',
    "pan" TEXT NOT NULL DEFAULT '',
    "bankName" TEXT NOT NULL DEFAULT '',
    "bankAccount" TEXT NOT NULL DEFAULT '',
    "ifsc" TEXT NOT NULL DEFAULT '',
    "invoicePrefix" TEXT NOT NULL DEFAULT '',
    "nextInvoiceNo" INTEGER NOT NULL DEFAULT 1,
    "billOfSupplyPrefix" TEXT NOT NULL DEFAULT '',
    "nextBillOfSupplyNo" INTEGER NOT NULL DEFAULT 1,
    "makingGstMode" TEXT NOT NULL DEFAULT 'SEPARATE_5',
    "terms" TEXT NOT NULL DEFAULT '',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CompanyProfile_pkey" PRIMARY KEY ("id")
);

INSERT INTO "CompanyProfile" (
    "id", "name", "legalName", "logoUrl", "address", "city", "state", "stateCode",
    "pincode", "phone", "email", "gstin", "pan", "bankName", "bankAccount", "ifsc",
    "invoicePrefix", "nextInvoiceNo", "billOfSupplyPrefix", "nextBillOfSupplyNo", "makingGstMode", "terms", "updatedAt"
)
SELECT
    'twinklestar', 'Twinklestar Gold and Diamonds LLP', 'Twinklestar Gold and Diamonds LLP', "logoUrl", "address", "city", "state", "stateCode",
    "pincode", "phone", "email", "gstin", "pan", "bankName", "bankAccount", "ifsc",
    "invoicePrefix", "nextInvoiceNo", "billOfSupplyPrefix", "nextBillOfSupplyNo", "makingGstMode", "terms", CURRENT_TIMESTAMP
FROM "Shop" WHERE "id" = 'default';

UPDATE "CompanyProfile"
SET "name" = 'Twinklestar Gold and Diamonds LLP', "legalName" = 'Twinklestar Gold and Diamonds LLP'
WHERE "id" = 'twinklestar';

INSERT INTO "CompanyProfile" ("id", "name", "legalName", "invoicePrefix", "billOfSupplyPrefix", "updatedAt")
VALUES
  ('surya-security-services', 'Surya Security Services', 'Surya Security Services', 'SSS', 'SSB', CURRENT_TIMESTAMP),
  ('surya-tax-filing', 'Surya Tax filling', 'Surya Tax filling', 'STF', 'STB', CURRENT_TIMESTAMP);

ALTER TABLE "Invoice"
  ADD COLUMN "companyProfileId" TEXT NOT NULL DEFAULT 'twinklestar',
  ADD COLUMN "issuerName" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerLegalName" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerLogoUrl" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerAddress" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerCity" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerState" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerStateCode" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerPincode" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerPhone" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerEmail" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerGstin" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerPan" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerBankName" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerBankAccount" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerIfsc" TEXT NOT NULL DEFAULT '',
  ADD COLUMN "issuerTerms" TEXT NOT NULL DEFAULT '';

UPDATE "Invoice" AS i
SET "issuerName" = c."name",
    "issuerLegalName" = c."legalName",
    "issuerLogoUrl" = c."logoUrl",
    "issuerAddress" = c."address",
    "issuerCity" = c."city",
    "issuerState" = c."state",
    "issuerStateCode" = c."stateCode",
    "issuerPincode" = c."pincode",
    "issuerPhone" = c."phone",
    "issuerEmail" = c."email",
    "issuerGstin" = c."gstin",
    "issuerPan" = c."pan",
    "issuerBankName" = c."bankName",
    "issuerBankAccount" = c."bankAccount",
    "issuerIfsc" = c."ifsc",
    "issuerTerms" = c."terms"
FROM "CompanyProfile" AS c
WHERE c."id" = 'twinklestar';

ALTER TABLE "Invoice"
  ADD CONSTRAINT "Invoice_companyProfileId_fkey"
  FOREIGN KEY ("companyProfileId") REFERENCES "CompanyProfile"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE INDEX "Invoice_companyProfileId_invoiceType_date_idx"
  ON "Invoice"("companyProfileId", "invoiceType", "date");

DROP INDEX IF EXISTS public."Invoice_type_fy_serial_key";
CREATE UNIQUE INDEX "Invoice_company_type_fy_serial_key"
  ON public."Invoice" (
    "companyProfileId",
    "invoiceType",
    (substring("invoiceNo" FROM '/([0-9]{2}-[0-9]{2})/[0-9]+$')),
    ((substring("invoiceNo" FROM '([0-9]+)$'))::BIGINT)
  )
  WHERE "invoiceNo" ~ '[0-9]+$';

ALTER TABLE "CompanyProfile" ENABLE ROW LEVEL SECURITY;
