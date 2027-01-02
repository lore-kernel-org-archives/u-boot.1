Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785B9606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 10:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kXq/0R9l;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=jg441tV3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E4EF606DB;
	Sat,  2 Jan 2027 10:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ggXqNJqN0MTF; Sat,  2 Jan 2027 10:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 917DD60606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798887311;
	b=Y5OhlbdYFxX6G1eGDOFTfN7i2kd8IPXDSMlijF0RTahJPaJetDPVpG00ceFdtsZRMXRI
	 CDnFSb5ESiSYp1fQQ2hJrXuPNdxeHv/64LhKL7qGlRo/OUDOpeC0OdacoXtySnsx268xc
	 Ov0DCHivG3QSRSjXCdOH6sBYSk7MLu/m10nRTwMU4RdRWMydqq8FgmfsdZgaYcBcwnGsK
	 Cqd9CmdIAfLdR9r6KRL4+DaQmliT83GtnTWl90xW48J2JVgpnbuSeDk+cgyqjyVYreDxA
	 itXA4CW+C05saa1mwL/rO5dnJMIlS/8WKNItMJEG4laftOSZa06bdeztO2oQUqJtnSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798887311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=94oohjbdXOqVYwtVEYlwD6U6uEZGR6ddA1xT7iDBuEc=;
	b=S7kM7dQu2Nc6HCRrN96cBuwyqadix41YwMFjpGF+QoNlUo0SmnXjKwufXEKJjyabsvKk
	 gKRWom8dRjEXTC+ngKZQqZduT9zNZi+rwO/vj+smZwn5S5IRzDTwX3YWUzLU3+n++0h2F
	 RFyJg/dJrcEjRrm367rzGTBLAPQVorSMFPWwoOTv+kczlf2QPcucL4QQXpFntWl1b+nNN
	 fSMn22pn2xcQpPAiFTEg+nf2H1EzJt5SC+gnIrFKvouY8RfWflhHwkbjHXmrJ942JbRQm
	 g1XoUvUseJ52vf0aaVIOi0Y0TAczQJAyY+aCC+FPWqajF/NgAe9A29yU57ROzq8vokA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmx.de;
	dkim=pass header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=jg441tV3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798887311;
	bh=94oohjbdXOqVYwtVEYlwD6U6uEZGR6ddA1xT7iDBuEc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kXq/0R9lEuzgE9cwNdhqLR+Bq5ELf7uH9f6+6iMOjt70BhQlIAEeMkBirouI9OjtO
	 aqlWdpsggllHtpm5doQdI0In4CvSb5szCfUqyoA8XmcoWBUjVo/nEHUsddqVmsRX2A
	 sIffYEluRSYR+5x8Dx+sK6B3S/xSqdDCm+X+/Xv8DM9OzVt2L+NFmo+mvmi3k/OyqR
	 YwUHGUGFZ+hg9FD9dUs+PfVb5tk0S2t6/iqf1jdrlla6r2FUeMqflKPRVOMJmwxVPF
	 FDZDFVgIwGvYa2LDJid7QRxSXecV8S4kehnydQg0QKfxF2YD+sydkQsfya+pzeCfLQ
	 JXBneSRj6EDFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 917DD60606;
	Sat,  2 Jan 2027 10:55:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0783106
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:55:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A4F5460606
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GwRoY_83WtFg for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 10:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2A71460600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.17.20
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=jg441tV3
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A71460600
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:55:08 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798887306; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:h4kXXfnOXtsyHS7ISOjFSHzfwHVV
 DLcTQhnD07raLKxJ4a8U0zyxKmE/EEIv8zftgWisrV0DpZFMzDLN0b+Xifh/tendlg2h8xh0c3n
 4cPbHbYN5SpnKtprI8sC3wr0pNWcNBGpG+1uSXn6EipH2nB6aFrSMNVB0sNJ6YN6A6kRAgi6I86
 hJFXLv5/+Cu2ppuw0oVSqHuVvj4hXki9FZBnBVFkmO3Lbq77UjygK4aePBgKEWcI3NbuzrCwnt8
 caaj0La8K5OLteOnhSSJ798aHSKD/Adk8c0x9W2XUnjzOwLrU6Zv1BpHQDmmdaEf/4D1kp9Ome9
 /HC0PR8p0p4CRw==;
Message-Instance: m=1; h=sha256: ynru56vnXTNhWLbExYCQMrMvrO7l1K/FJo19XCFMHGQ=:
 a9HTNT25rZvOSTL1iHxZwfrp/cKXEyK+zSN1QCrnysE=, sha512:
 Gs8bWrG4Y3pLZJyqBiJ9C7Efl+YsOV+BBbnS0BIFVZtXJBUbnwlO6B1Deh+mRVa6K4xkOlKiBiK8RHOEX8jDJw==:
 7Bet8y/Jc3pVqGMEQxzvm1nFHwBhSrqekG9q8V1+wx75SmdVUkBbKHQ8KvnvLXYlGg98bO0N5UI3zd9UD3ME1w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798887304; x=1799492104; i=xypron.glpk@gmx.de;
 bh=94oohjbdXOqVYwtVEYlwD6U6uEZGR6ddA1xT7iDBuEc=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=jg441tV347zmlEBVqD5J4yMDVLopA/HZgM+7IaNYMgVj2B5f70O1789n07PcS6en
 n02iXbi305KX0BePbxmdai0vz6OZ+0YbFwah4w4GWewRD/gYP5mhQjw+sO/AIPKPQ
 5wG3+Q9tZ1n1KDM6cVMMd4r5Uy8YsKBAGq8kBszKCTJ3kLAHHsZ1rSqRwkcLC+fAt
 fGi5t/FoaKkyY8QbTJso6hg4KHFQKQd62InBmXLZ7Qn2z/Fc0hcpln4UT6ywEpolQ
 rvKlrDQoi0dN5LZouyIn4KL67LGUXsT7mRwNuYL5UOGaLLZ0ifXMjeoTrK3gOTkYn
 12DOR0ndD/Y5L1isuw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MzQgC-1yW7VO1aPw-016AQu; Sat, 02
 Jan 2027 11:55:02 +0100
Message-ID: <9b775b2c-d0fa-4dcf-a835-465420b26181@gmx.de>
Date: Sat, 2 Jan 2027 11:55:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] efi_loader: Handle offset or absent runtime ACPI
 tables
To: Dan Holmes-Mitra <dholmesm@google.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
References: <20261203022028.04-00-dholmesm@google.com>
 <20261203022028.04-04-dholmesm@google.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261203022028.04-04-dholmesm@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:RpfhnbyxlyN3n7P8LyGWvZk/lSWgBQx3PBICisJAzgfetVvd7aN
 8uRYeXox1jlWCt8oyP7QkkO8c1qVhXniBCeMnXniEPnvrxVoiHk72S0C6QPZGk81YWbvbLh
 WTHUo2n7XEBvA9d5592VVtEBxnc0f8jNkpFzzYp0MxP3pGaHXz5LXVBWikgeIi/8T/g0QOi
 Nfbr7n/jhACKSZaGPDAGw==
UI-OutboundReport: notjunk:1;M01:P0:R483bWUJwXU=;pZLaEeTKj+RawvoP5dqVv5RdzI8
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:21, Dan Holmes-Mitra wrote:
> When QFW loads QEMU ACPI tables into BLOBLISTT_ACPI_TABLES, the RSDP is
> placed after etc/acpi/tables rather than at offset 0 of the bloblist.
> efi_acpi_register() previously passed map_to_sysmem(tab) to
> efi_install_configuration_table() instead of gd_acpi_start(), handing
> payloads raw DSDT/FACP bytes instead of the RSDP.
>=20
> Prefer gd_acpi_start() when non-zero (while falling back to
> map_to_sysmem(tab) so prior-stage bloblist ACPI handoffs keep working),
> and treat absent runtime ACPI tables (!tab in bloblist mode, or
> !gd_acpi_start() otherwise) as a non-fatal no-op in efi_acpi_register().
> In efi_install_fdt(), check whether EFI_ACPI_TABLE_GUID was actually
> installed so platforms built with CONFIG_GENERATE_ACPI_TABLE fall back
> to FDT when no ACPI tables exist while still honoring EBBR for
> prior-stage bloblist ACPI handoffs.

The change in efi_install_fdt() seems to be additive to the change in=20
efi_acpi.c. Please, consider putting it into a separate patch.

>=20
> Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
> ---
>   lib/efi_loader/efi_acpi.c   | 6 +++++-
>   lib/efi_loader/efi_helper.c | 9 +++++++--
>   2 files changed, 12 insertions(+), 3 deletions(-)
>=20
> diff --git a/lib/efi_loader/efi_acpi.c b/lib/efi_loader/efi_acpi.c
> index 046986a751..af7b38934e 100644
> --- a/lib/efi_loader/efi_acpi.c
> +++ b/lib/efi_loader/efi_acpi.c
> @@ -40,14 +40,18 @@ efi_status_t efi_acpi_register(void)
>   		void *tab =3D bloblist_get_blob(BLOBLISTT_ACPI_TABLES, &size);
>  =20
>   		if (!tab)
> -			return EFI_NOT_FOUND;
> +			return EFI_SUCCESS;
>   		addr =3D map_to_sysmem(tab);
>  =20
>   		ret =3D efi_add_memory_map(addr, size,
>   					 EFI_ACPI_RECLAIM_MEMORY);
>   		if (ret !=3D EFI_SUCCESS)
>   			return ret;
> +		if (gd_acpi_start())
> +			addr =3D gd_acpi_start();
>   	} else {
> +		if (!gd_acpi_start())
> +			return EFI_SUCCESS;
>   		/* Mark space used for tables */
>   		start =3D ALIGN_DOWN(gd->arch.table_start, EFI_PAGE_MASK);
>   		end =3D ALIGN(gd->arch.table_end, EFI_PAGE_MASK);
> diff --git a/lib/efi_loader/efi_helper.c b/lib/efi_loader/efi_helper.c
> index 44b806aadc..928863af66 100644
> --- a/lib/efi_loader/efi_helper.c
> +++ b/lib/efi_loader/efi_helper.c
> @@ -544,14 +544,19 @@ void *efi_get_configuration_table(const efi_guid_t=
 *guid)
>    */
>   efi_status_t efi_install_fdt(void *fdt)
>   {
> +	static const efi_guid_t acpi_guid =3D EFI_ACPI_TABLE_GUID;

Firmware is size constrained. We should not duplicate GUIDs. Instead we=20
should export a single instance for each GUID.

In patch 2 you described that QEMU x86 i440fx provides a 20-byte ACPI=20
1.0 RSDP. We must use a GUID that matches the RSDP version, in this case=
=20
ACPI_TABLE_GUID {0xeb9d2d30, 0x2d88, 0x11d3, {0x9a, 0x16, 0x00, 0x90,=20
0x27, 0x3f, 0xc1, 0x4d}} for ACPI 1.0.

Best regards

Heinrich

>   	struct bootm_headers img =3D { 0 };
> +	bool has_acpi;
>   	efi_status_t ret;
>  =20
> +	has_acpi =3D CONFIG_IS_ENABLED(GENERATE_ACPI_TABLE) &&
> +		   efi_get_configuration_table(&acpi_guid);
 > +>   	/*
>   	 * The EBBR spec requires that we have either an FDT or an ACPI table
>   	 * but not both.
>   	 */
> -	if (CONFIG_IS_ENABLED(GENERATE_ACPI_TABLE) && fdt)
> +	if (has_acpi && fdt)
>   		log_warning("Can't have ACPI table and device tree - ignoring DT.\n"=
);
>  =20
>   	if (fdt =3D=3D EFI_FDT_USE_INTERNAL) {
> @@ -582,7 +587,7 @@ efi_status_t efi_install_fdt(void *fdt)
>   		return EFI_LOAD_ERROR;
>   	}
>  =20
> -	if (CONFIG_IS_ENABLED(GENERATE_ACPI_TABLE)) {
> +	if (has_acpi) {
>   		/* Create memory reservations as indicated by the device tree */
>   		efi_carve_out_dt_rsv(fdt);
>   		return EFI_SUCCESS;

