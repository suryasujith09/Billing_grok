"use server";

import { revalidatePath } from "next/cache";
import { prisma } from "@/lib/db";
import { getSession } from "@/lib/session";

export type CompanyProfileActionState = { ok: true } | { ok: false; error: string } | null;

export async function saveCompanyProfileAction(_prev: CompanyProfileActionState, formData: FormData): Promise<CompanyProfileActionState> {
  const session = await getSession();
  if (session?.role !== "admin") return { ok: false, error: "Administrator access is required to update invoice company details." };
  const id = String(formData.get("id") ?? "");
  if (!["twinklestar", "surya-gold-diamonds", "surya-security-services", "surya-tax-filing"].includes(id)) return { ok: false, error: "Select a valid company profile." };
  const invoicePrefix = String(formData.get("invoicePrefix") ?? "").trim().toUpperCase();
  const billOfSupplyPrefix = String(formData.get("billOfSupplyPrefix") ?? "").trim().toUpperCase();
  if (!/^[A-Z0-9]{1,3}$/.test(invoicePrefix) || !/^[A-Z0-9]{1,3}$/.test(billOfSupplyPrefix)) {
    return { ok: false, error: "Invoice prefixes must be 1 to 3 letters or numbers so every serial fits the invoice number limit." };
  }
  try {
    await prisma.companyProfile.update({ where: { id }, data: {
      legalName: String(formData.get("legalName") ?? "").trim(),
      logoUrl: String(formData.get("logoUrl") ?? "").trim(),
      address: String(formData.get("address") ?? "").trim(),
      city: String(formData.get("city") ?? "").trim(),
      state: String(formData.get("state") ?? "").trim(),
      stateCode: String(formData.get("stateCode") ?? "").trim(),
      pincode: String(formData.get("pincode") ?? "").trim(),
      phone: String(formData.get("phone") ?? "").trim(),
      email: String(formData.get("email") ?? "").trim(),
      gstin: String(formData.get("gstin") ?? "").trim().toUpperCase(),
      pan: String(formData.get("pan") ?? "").trim().toUpperCase(),
      bankName: String(formData.get("bankName") ?? "").trim(),
      bankAccount: String(formData.get("bankAccount") ?? "").trim(),
      ifsc: String(formData.get("ifsc") ?? "").trim().toUpperCase(),
      invoicePrefix,
      billOfSupplyPrefix,
      makingGstMode: String(formData.get("makingGstMode") ?? "SEPARATE_5"),
      terms: String(formData.get("terms") ?? "").trim(),
    } });
    revalidatePath("/settings/companies");
    revalidatePath("/billing");
    revalidatePath("/invoices");
    revalidatePath("/non-gst-invoices");
    return { ok: true };
  } catch (error) {
    return { ok: false, error: error instanceof Error ? error.message : "Could not save this company profile." };
  }
}
