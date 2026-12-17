INSERT INTO "CompanyProfile" (
  "id", "name", "legalName", "logoUrl", "address", "city", "state", "stateCode", "pincode", "phone", "email", "gstin", "pan", "bankName", "bankAccount", "ifsc", "invoicePrefix", "nextInvoiceNo", "billOfSupplyPrefix", "nextBillOfSupplyNo", "makingGstMode", "terms", "createdAt", "updatedAt"
)
SELECT
  'surya-gold-diamonds', 'Surya Gold and Diamonds',
  COALESCE(NULLIF("legalName", ''), 'Surya Gold and Diamonds'),
  "logoUrl", "address", "city", "state", "stateCode", "pincode", "phone", "email", "gstin", "pan", "bankName", "bankAccount", "ifsc",
  'SGD', "nextInvoiceNo", 'BOS', "nextBillOfSupplyNo", "makingGstMode", "terms", CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM "CompanyProfile"
WHERE "id" = 'twinklestar';

UPDATE "Invoice"
SET "companyProfileId" = 'surya-gold-diamonds'
WHERE "companyProfileId" = 'twinklestar';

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
FROM "CompanyProfile" c
WHERE c."id" = 'surya-gold-diamonds' AND i."issuerName" = '';

UPDATE "CompanyProfile"
SET "name" = 'Twinklestar Gold and Diamonds LLP',
    "legalName" = 'Twinklestar Gold and Diamonds LLP',
    "logoUrl" = '', "address" = '', "city" = '', "state" = '', "stateCode" = '', "pincode" = '',
    "phone" = '', "email" = '', "gstin" = '', "pan" = '', "bankName" = '', "bankAccount" = '', "ifsc" = '',
    "invoicePrefix" = 'TWG', "nextInvoiceNo" = 1,
    "billOfSupplyPrefix" = 'TWB', "nextBillOfSupplyNo" = 1,
    "updatedAt" = CURRENT_TIMESTAMP
WHERE "id" = 'twinklestar';
