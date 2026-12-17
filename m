Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9938E606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QywPa2Uj;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VjlGqSfO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BFB6821AE;
	Thu, 17 Dec 2026 12:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yfQBa9t_Qpd6; Thu, 17 Dec 2026 12:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A640821A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510498;
	b=o/ZMzb1CPGKGIBORV+nSxR7VLFk2GGm9wcXB1Lv/JgwBTCukvNnmWNohHcCwkQvocOVF
	 qsWKxMCAdtHYs5kdoE1uvq/YZ+8po2YQYT/wtKjFyQ5hiOsD4Czwr1ydZCWtiQFlj0gQ7
	 NT4D4sFRScqbSxUjq3zSfGOVLs23e0t7vZKECFbVolu5nkewN0DtUljwsnwZS+k3ojA8h
	 ZvLPtly0TU63bqu/nd3V1pmny6umOjLYbLY2M0Q6j/e2yIVaVWGzM1JsgM4wo7L/qpuQa
	 NLvFz0a7hDvLw8udEi6pQNWFOdpMVffdKgC5vY+f6p8/AS0HPj5mcmSWE+RBAQRFJyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DHaV8AJlK7nn3YdROmBG53qZmPSmqAkYNNK7EiRQrXk=;
	b=evR2/OkuC2ZECCtu1vGQYsYjbpwNX1yFaYbE0g2Bbazr4aGrOQwBcPDBJZ4kpBhwYfC/
	 wtv+c9I8izPTBS7wauEwUb97c2QmGJMro0IACeMh8lu/Er+lchs4F2kAS/6z0xXQoDzpR
	 nu06ivVO75e2wh1IINy8l66n/E76QCIPVz818iUXrjhe+H1E3EkWMADVlieawG4NKgjkt
	 U7j387NSOOcnDwVXm3cil35OVALICCs4Taz1jBGiqOiX0XC2Cca46XVf0H2dR0U8AyBs6
	 Wbcx2TA/eDqmm/JdnXu4RDtk2AmdY/XDd+XIA9zTB8QdDVG1nEXrO4T+goJsP2t9CAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510498;
	bh=DHaV8AJlK7nn3YdROmBG53qZmPSmqAkYNNK7EiRQrXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QywPa2UjGpUy+u8M7pSDA0f18vYU27pYOeth1KQKi3Eg1J+1t2w+MIRT5PECZV0pL
	 HyoWpDmLHlGLE7f6L4rAQdqbXDelpB8Enx4UbNWaduf2l/gInT8E3JrMVRS3LMHpd+
	 tpMYbeiZwdqXAzz3mdrw/6Ze4/yZ7ETAG7oqOxq0l3EyABdj83WT44k6DOUyPskGFn
	 h1XkOpp21F6Vxd2ivi24Xt7+Av2JitL1DlUs57zRGo1ik45NSlNh9ZPcFa7nt8CFWE
	 FGQ+YUR6x0Yj6zKtnEGBVoM+Fl+LtYKcw0dPZ8MgPDMwX57KYeA1Lao+RIIriWTkmS
	 8dFxBiNx5Lgiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A640821A3;
	Thu, 17 Dec 2026 12:28:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D5E01BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4339540B9B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ri5XKysPAXjy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 25C0040B83
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=VjlGqSfO
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 25C0040B83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:14 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso6442795e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510492; x=1798115292;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DHaV8AJlK7nn3YdROmBG53qZmPSmqAkYNNK7EiRQrXk=;
 b=VjlGqSfOixXCYxffpgG8Q020XsXR+N6zFDaq+I7Ra8T2K/FQStYSRf4z4As+b4hbhp
 XzU7NXKmfHWRnk09yxkjtJaL5N9WIahcnYHv87bYMk6pVfmwtkF8lC6AFZMeTNl0a0P2
 HyyLbUD7mE9xxl4i985Sz2/VGtenu89qbfVJDIb8NwVzQ1MA7MVR68QPoi4AtMn4dEVq
 L0DpPLQYTdNeW6CRf/I+vPXztOE2PTgZl0VS+AbARDAsiWp/lsOmHUVE0yTJwauFUZmz
 R0YCrnt+AMEQ2rwVrjL0cRkYDz6xXE8fXkI9/ycaJgDxeki2PX/R8zr3yzlpnorMNR8n
 s0hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510492; x=1798115292;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DHaV8AJlK7nn3YdROmBG53qZmPSmqAkYNNK7EiRQrXk=;
 b=Pis4+7s+Dix72nNVHgunAeRP6lFpG8ZpWELCNdGbCFgZYZoFMCEfiCtjYpCJOVA4Ao
 VM9en9Up3tGV2Leqd41aQhwIvfENQvRSQsjfvvaA0omHF6fza2R5YvG7h1PrNae2VzmQ
 dmmhoveJCwjNYw+sTAWiGH0qcbVKKuhUK1COfQEwcHj5T/+9hRARViMBnM2M/u8JPtsq
 9fpQv0Vvh5CC+7oBQ+YjS8W+dF2cHWOi6KQsNlaECEr6/qIhmXuq+waJ7N5Sf4P6hKpx
 2wGMYbFdPJaTQOJ5FYePhZhIYBRDTY8vDEvGM+7xSwKvGzy6n5glxuzkwzMddTtRz5hz
 vOaw==
X-Forwarded-Encrypted: i=1;
 AL+hErGongq+QoYo8lkPf9ibWCZaJInjmeutpX1f7czUze3cO49iFC3DQtjTOS9jqNjyEkLuStNI1qI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHryKBwskarMi7Fn4qA7/7FeBsExlAkfmbIV+tbh99Aa1w+J0fg
 LMrxUAAwwEHRnpfoN8oufG9sO0YihL47POF6HRqBEDq/g/HcqiV5UxFJxHDVjm2S9tY=
X-Gm-Gg: AZFdTZfBsSAiJRFa5a5YrSo3OOoLjhdsx3TCs82QgBDgTd7FwDtDmS/SGJOnooLbk1Q
 gsj3YPLNSlKZJd/gonCZAUJ2UUiZoEFIUbVCP+DCyqqyjOr2opiL2hbHjUWFY9raEPoY9mh9n4g
 kSJFWzLFdbNAhNiNHiRvewLYdIeVrfS5K3svti/13N4Bd5ewUw0olrzPBuH3BUA7uMhyW4OV8Gb
 Rd1vdJ0FINS4pS6TTOv9xDBgxLK60ZHQOZIksj+4bO2YDzkbmvxcVZ1PFHzBDt4s3w+S8xHIKWc
 +YettKQ+0/E6L4zUY2Dh6wop9tkw0zeGGyFosYScb7hmgw+dAOs3QRWiubcM8PplFm/ZGikvYeb
 8bXbQR0my4Hi8hu/Pgmu/NZyJPEFkQLsb3d1nWTeGTXS2Y5sPx0bE8KhEPEzR4WkNc4hA/+Gkoy
 hZm5BNKb4mdXKyQ8cxb3wgAFgvOvoTCKB4tJp/ivJ2927xGLZKmzobvtjGGdYy6ZHJGVpD9gCRE
 dC6/rSoEW6ZplnUnoGarLggLmtmLW2o8IdKsp3X2IAp/rXfNQc0cP2smciuztQuq/jZs+ywVXT9
 Kf4Q/5B6q8IAW3CoFnM6b6P71ky0b8v38c3CZqU6jlmC4Bp1eCGhxYkUPuuKSfZsWDWElff7GlW
 KCFUuv7UjfRpA/UYjdVMpu+3/Q3IKJ5tABSgBtOcvdSJbZNAb/ifOqeQclY+QBYVMh0MW1xTKVl
 QefExquYv5MgiA3Qw29J6k+PexJbg3JnrX+0kmm8OtQ++AknOdAg6KYzfBMot8QCClYOMVhzM7M
 PkTUalVfy6PoqtdhHFEYpy6JlJVNO+IXq0XIdzYEuEhtYenegAzxe4AB2furILN0zT1uLiPDSNd
 fkI4wN84dmnRkAJGzD+YHTA2qpqIjpZ2ZWzpHSsJVF5OQWBxT3wlocT3bejxJAWo/4Dh0MoOmCO
 80OWmO+ST/7mM2RTWvynGQLDiAgD5ioly6y3e1GsSDfTtnGcw0Rw7AJ4yG9r7apaf3Rrap+AElj
 Wnc8dz+Dj6zQ==
X-Received: by 2002:a05:600c:4690:b0:4bd:940b:dfa0 with SMTP id
 5b1f17b1804b1-4bd9e0cb352mr33699115e9.25.1797510492469; 
 Thu, 17 Dec 2026 04:28:12 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:12 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 03/15] efi_loader: simplify efi_image_parse() for 32/64bit
 images
Date: Thu, 17 Dec 2026 14:26:58 +0200
Message-ID: <20261217122750.2860410-4-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

efi_image_parse() reads the optional header fields it needs and adds the
header regions to be hashed for both 32/64 bit images.

Only collect the offsets of CheckSum, Subsystem, SizeOfHeaders,
FileAlignment and NumberOfRvaAndSizes and add the header regions once.
An unknown optional header magic now returns before the regions are
allocated.

This prepares for checking these values against the image size. No
functional change.

Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 114 +++++++++++++++---------------
 1 file changed, 57 insertions(+), 57 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index a32259fca9f6..a908c9fce110 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -417,89 +417,89 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	IMAGE_SECTION_HEADER *sections, **sorted;
 	int num_regions, num_sections, i;
 	int ctidx = IMAGE_DIRECTORY_ENTRY_SECURITY;
-	u32 align, size, authsz, authoff;
-	size_t bytes_hashed;
+	u32 align, size, authsz, authoff, header_size, num_dirs;
+	size_t bytes_hashed, opt_off;
+	size_t csum_off, subsys_off, dir_off, dir_end;
 
 	dos = (void *)efi;
 	nt = (void *)(efi + dos->e_lfanew);
+	opt_off = (u8 *)&nt->OptionalHeader - (u8 *)efi;
 	authoff = 0;
 	authsz = 0;
 
-	/*
-	 * Count maximum number of regions to be digested.
-	 * We don't have to have an exact number here.
-	 * See efi_image_region_add()'s in parsing below.
-	 */
-	num_regions = 3; /* for header */
-	num_regions += nt->FileHeader.NumberOfSections;
-	num_regions++; /* for extra */
-
-	regs = calloc(sizeof(*regs) + sizeof(struct image_region) * num_regions,
-		      1);
-	if (!regs)
-		goto err;
-	regs->max = num_regions;
-
-	/*
-	 * Collect data regions for hash calculation
-	 * 1. File headers
-	 */
 	if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC) {
 		IMAGE_NT_HEADERS64 *nt64 = (void *)nt;
 		IMAGE_OPTIONAL_HEADER64 *opt = &nt64->OptionalHeader;
 
-		/* Skip CheckSum */
-		efi_image_region_add(regs, efi, &opt->CheckSum, 0);
-		if (nt64->OptionalHeader.NumberOfRvaAndSizes <= ctidx) {
-			efi_image_region_add(regs,
-					     &opt->Subsystem,
-					     efi + opt->SizeOfHeaders, 0);
-		} else {
-			/* Skip Certificates Table */
-			efi_image_region_add(regs,
-					     &opt->Subsystem,
-					     &opt->DataDirectory[ctidx], 0);
-			efi_image_region_add(regs,
-					     &opt->DataDirectory[ctidx] + 1,
-					     efi + opt->SizeOfHeaders, 0);
-
+		csum_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER64,
+					      CheckSum);
+		subsys_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER64,
+						Subsystem);
+		dir_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER64,
+					     DataDirectory[ctidx]);
+		header_size = opt->SizeOfHeaders;
+		align = opt->FileAlignment;
+		num_dirs = opt->NumberOfRvaAndSizes;
+		if (num_dirs > ctidx) {
 			authoff = opt->DataDirectory[ctidx].VirtualAddress;
 			authsz = opt->DataDirectory[ctidx].Size;
 		}
-
-		bytes_hashed = opt->SizeOfHeaders;
-		align = opt->FileAlignment;
 	} else if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR32_MAGIC) {
 		IMAGE_OPTIONAL_HEADER32 *opt = &nt->OptionalHeader;
 
-		/* Skip CheckSum */
-		efi_image_region_add(regs, efi, &opt->CheckSum, 0);
-		if (nt->OptionalHeader.NumberOfRvaAndSizes <= ctidx) {
-			efi_image_region_add(regs,
-					     &opt->Subsystem,
-					     efi + opt->SizeOfHeaders, 0);
-		} else {
-			/* Skip Certificates Table */
-			efi_image_region_add(regs, &opt->Subsystem,
-					     &opt->DataDirectory[ctidx], 0);
-			efi_image_region_add(regs,
-					     &opt->DataDirectory[ctidx] + 1,
-					     efi + opt->SizeOfHeaders, 0);
-
+		csum_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER32,
+					      CheckSum);
+		subsys_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER32,
+						Subsystem);
+		dir_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER32,
+					     DataDirectory[ctidx]);
+		header_size = opt->SizeOfHeaders;
+		align = opt->FileAlignment;
+		num_dirs = opt->NumberOfRvaAndSizes;
+		if (num_dirs > ctidx) {
 			authoff = opt->DataDirectory[ctidx].VirtualAddress;
 			authsz = opt->DataDirectory[ctidx].Size;
 		}
-
-		bytes_hashed = opt->SizeOfHeaders;
-		align = opt->FileAlignment;
 	} else {
 		EFI_PRINT("Invalid optional header magic %x\n",
 			  nt->OptionalHeader.Magic);
+		return false;
+	}
+	dir_end = dir_off + sizeof(IMAGE_DATA_DIRECTORY);
+
+	/*
+	 * Count maximum number of regions to be digested: three for the
+	 * header, one for each section and one for extra data.
+	 * We don't have to have an exact number here.
+	 * See efi_image_region_add()'s in parsing below.
+	 */
+	num_sections = nt->FileHeader.NumberOfSections;
+	num_regions = 4 + num_sections;
+
+	regs = calloc(sizeof(*regs) + sizeof(struct image_region) * num_regions,
+		      1);
+	if (!regs)
 		goto err;
+	regs->max = num_regions;
+
+	/*
+	 * Collect data regions for hash calculation
+	 * 1. File headers
+	 */
+	/* Skip CheckSum */
+	efi_image_region_add(regs, efi, efi + csum_off, 0);
+	if (num_dirs <= ctidx) {
+		efi_image_region_add(regs, efi + subsys_off, efi + header_size,
+				     0);
+	} else {
+		/* Skip Certificates Table */
+		efi_image_region_add(regs, efi + subsys_off, efi + dir_off, 0);
+		efi_image_region_add(regs, efi + dir_end, efi + header_size, 0);
 	}
 
+	bytes_hashed = header_size;
+
 	/* 2. Sections */
-	num_sections = nt->FileHeader.NumberOfSections;
 	sections = (void *)((uint8_t *)&nt->OptionalHeader +
 			    nt->FileHeader.SizeOfOptionalHeader);
 	sorted = calloc(sizeof(IMAGE_SECTION_HEADER *), num_sections);
-- 
2.53.0

