Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB38606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L96MA0yr;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+VOpxRh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DF1260F45;
	Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PAzjAAKGMGJv; Thu, 17 Dec 2026 12:28:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E6B860F3B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510521;
	b=gRyXLl/TQUYztWSQZOFUBZu8pxGTR4+fbl5XjW1cB9NkbnQmdn4gpag2v76/RHMrEBO8
	 BBb0C4RUt1hqMn40ITF+chf2gsL50xr4K1rSJ+AxV2P44gI+JEylcTPJDqNK+UtdUYarB
	 urLInHJhpU3nd7X2c5Q1pDED+K8D/KpV5oLxE66orYDRYSjRrar2n/2zYdH2unKd9wQAc
	 BcPP3gVEODuSD54MZImk5ahQlkWevzkxdEIBOVo2JspBA9OCUgNlfl7419muiShmpNDjc
	 SX2eVqVQR24pwjIJ1VCrBXaNs7hvbXJCrxnaNci/sf0f/Jsfm1VwVxeXRQEQgBWEr/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510521;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pV/wEnkTx+Wjo1eMkcwsTsyhz7rlvkLtHytpYiKbOO8=;
	b=iuumMNnKrtK0iazgj0FISJsgBh5wjohS4y7ohrW09FAruhWQn8MEJQYHSvvIh5O2FTi8
	 iiFCDQU6ymSEMRESF2PsoZJGWq6JXQ4QVDRF8E4jWTP2ElYfH23p6FhB5Vh7XDNTYwhz9
	 iGdLGNfELhmfYAw8nTHhw2RnsTTh3QDwuuh/Kay/wdC/Y+HWy2f61kkX0DwWG+Mn/2wHC
	 wQ/mT71/Mc3pagPvSFKgGI4FbfGwqJ0nFseVFbd6ik51famby9LsJh6LCauTSgdvI//qu
	 zephQuA/X2bTraaPgFA9j1ahS57OFFRlU05A4U7oDJjP3PLCsy4lnKwFwdQbaDBZC8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510521;
	bh=pV/wEnkTx+Wjo1eMkcwsTsyhz7rlvkLtHytpYiKbOO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L96MA0yr5nZBATU4IXhNMr0MVUU3yVKa/0mGEz1A3Ri+DerGRWkdXx6BG5Xga2yjR
	 sVUesomigiFvpWVrxdzr9aGCl59FiAomWFbjySO1zFpDDIjZWPZk/BbI0eU7iE1xOZ
	 YpODJBkb0GzeO1NbBAc9P346abrT2h6yiQFZ2vlPcXtZvV5U1XW2HitN1MOdiKb2PD
	 yKokyD/wwUxhO5NWqT9SRZMsSpzqADRCPNRxMI2olLX2ulZMVHvELdepjEVK3Fome6
	 YTWJGCgnrxZas/DMH8R58SHEMKR26cKnVtZ7taLKwTJo11jMegLvDAeseL0xWHWBDe
	 6AhWBbCt5qLbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E6B860F3B;
	Thu, 17 Dec 2026 12:28:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83F94D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 68CA3821BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SpGEi38Os2a5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B4FE821C3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=s+VOpxRh
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B4FE821C3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:37 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4eb1151b3easo507162f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510516; x=1798115316;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pV/wEnkTx+Wjo1eMkcwsTsyhz7rlvkLtHytpYiKbOO8=;
 b=s+VOpxRhSIXJm+FADV6CXrfUvd0+0WkJ/H4MKFtd8XiD2dWwf6xnRpQWhZJHiN+YY1
 AyxUmDilQwa4PlIJG0eAukMOKQkFUEsCBz/CUHXFyKbIoFNyDPIrFJ/ShW9Sv3QSJVnV
 WyolIhp4UnywsKNY/wv2hxoRTi2OIMr35lxkYipz2N4cYePCfmy5nygY8QLysz6PAYkA
 5vZTbNZELqv4LSxUQuQaWtMTpIKxkcP1APjQn0ROMhZWzY7fVRsyQ4hdN5g/rN/OPKMD
 7yIix4A4MqzfjNVI/PAsUnr50NV8QzOw2B97PLoI4ls2Wx85VNhjkTVpNvewnMo2LiRV
 bHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510516; x=1798115316;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pV/wEnkTx+Wjo1eMkcwsTsyhz7rlvkLtHytpYiKbOO8=;
 b=gwZOjS0MIhJqPKYpSKqk4Mq0gNyDXQOB5H4t+GoXgIZ3l44sgDgQWTo/9n/c024rNb
 NIuS31fDjCY9vGW9/2xrDW9f4npiTanxTUkCBxpwcSyAyNvX57FPC6xJFqUuVp6UNthY
 CBfy4vyLm4yGAOkfyXVUV4apRzwOv5GM/bL9yRkRwe62EkeHsaIkhxKxoYUcyZJ76yX/
 YIILtAvvW3L0ScmHZGrQyh0TK9PSfzUy+zF/R5KVHPZgzoUUJ4Ywm2dY8U0v46FyKDxJ
 s9tOQ0pSVb+PxaKABDrW6fItCtP3zL0p0LWzHDDJmYNCBbMw3W13H4D0lDaceYk5Gutu
 lhJg==
X-Forwarded-Encrypted: i=1;
 AL+hErEwIQ2o6KICdWqRUkCNM8Rz9UvVtStT58u2QhisSJif2FbSilPdJNnKBcbOk7u8IRB68Ays7+o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFx2eV+rXSL+6feb3ULrRQyJNRbs6D8BYQCatE9oG71LDbT121t
 J/huyo/IrPpiJ3dpC5RV5czMUtFvzCpq3Dv1P0tcvYFF/pJeQ+N4cnIX3XXSqhIt47EnJ3JuFUK
 auuv6hr0=
X-Gm-Gg: AZFdTZct7l9N/1cxb/6EARxBV2YkX6SD1Vy2wuWzCOk9USNA/KmvTZi7DB9IO7q4Num
 JeWgzaotT00LX5SJaxZPlYeoS9qjFKyd0++CkGujfAWLvljvbGK+kJf6B5Hs09Z4MdA0IrI5vna
 hXHVzLN17xsQpzjiXRb52TasZ4Y+5/en6Ll6mhVfA0BzAyzcJ/cwSDoymYSWSF/i+Ubp/a+HGZJ
 kVjKPQlYTHQM+f/c+I+jNFnLqOD4SL2rx60q8LX5xyO0DRHcTF4spU2/gVq5AZ2xDcITE80I/61
 ouOWVZhK+PQj+9hbrLQxduderi3x8Av4lOabxuxpFUjepzaWTKHe0yaVzezwFEqgKQdYC+GYVL7
 f/7QtpnRcHqYU57/88qvpRCrsTJWG7vOfON7hjCMN08OQkDeiDEPg35AX6YKGBSZ6TYlz7Fx6xu
 Px8RPGBjnQZo3Wc3EA8vsoR/qAVExy5g93iY8EeRYX/xCH7yImT0GW+M4lJVYMrPV1hWPrPzorc
 1A4mPtTZWcq/BrVC3QrObmYTz/sospQ4Dp3dyy61bZgEqfOGImc9h87DYCjLBZQnyBuXmRXMDit
 hPH4pCzsgS5n6yzlxk7Y85+i4T8pJLP0AQSz6n/HuqHdyH/1EUC0ajx9G7ZF/TSjcJ/6ZKoLwd5
 eGE2x+rlDJDJ9ZFmu9UYqE3JinC/8TJb/058lmwky7NiUfb6BLsPR/JHpozhwmqYHapIiwSN4ay
 pMs8F/O/4xH7ZelpnfGor4xIRlaAgHGuvkvqZ0GGigz5cUzA9iJDowBKBTFxxekvfNFdXJUtavZ
 yZSRGwvbugxjMnoztfaUw1o7iuMV4MPws/tfqQ6mZMfxArOBo9QeAATZdJy7z46iX2lPwl9DOSX
 L9B2ApUcqnNes2q9OlOGv2KcCFbhXA6JWtPrwXZIU1o5GAO1pomMfBbK2l67GdrLBJYECF0WeRw
 ozeaMRdKayKnDen057lJgYM+COsKcGzQ6pzKz94MuYygNRmn7mMS0gno/JVD9xOzazdRKMMZhOc
 LKDJNqNWiQYQ==
X-Received: by 2002:adf:e19e:0:b0:4a6:9f2f:414b with SMTP id
 ffacd0b85a97d-4ec1eae7695mr3577822f8f.32.1797510516103; 
 Thu, 17 Dec 2026 04:28:36 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:35 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 10/15] efi_loader: copy only the PE headers to the loaded
 image
Date: Thu, 17 Dec 2026 14:27:05 +0200
Message-ID: <20261217122750.2860410-11-ilias.apalodimas@linaro.org>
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

efi_load_pe() copies the headers of the image, from the DOS header to
the end of the section table, to the start of the loaded image. It
computes their size as

  sizeof(IMAGE_DOS_HEADER) + sizeof(IMAGE_NT_HEADERS32) +
  SizeOfOptionalHeader + NumberOfSections * sizeof(IMAGE_SECTION_HEADER)

IMAGE_NT_HEADERS32 already holds a 32bit optional header, so the optional
header is counted twice, and the DOS stub between the DOS header and the
NT headers at e_lfanew is not counted. For an image without a DOS stub
the copy runs 224 bytes past the section table, and past the end of a
small image.

The loaded image is allocated to the highest end of a section.
An image with empty section headers and a smalllittle section data makes
the copy write past the allocation.

Copy the headers up to the end of the section table, which is already
checked to lie within the image. Refuse a section that takes up memory
but starts below the end of the headers, as it would overwrite them, and
an image whose sections end before the headers, so that the loaded image
always holds them. EDK2's PeCoffLoaderGetImageInfo() likewise refuses a
section with raw data that starts below SizeOfHeaders.

Fixes: 8458bf648fd7 ("efi_loader: set image_base and image_size to correct values")
Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 4d64d247c247..414b90ac74aa 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -1004,7 +1004,6 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			 struct efi_loaded_image *loaded_image_info)
 {
 	IMAGE_NT_HEADERS32 *nt;
-	IMAGE_DOS_HEADER *dos;
 	IMAGE_SECTION_HEADER *sections;
 	int num_sections;
 	void *efi_reloc;
@@ -1014,6 +1013,7 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 	int rel_idx = IMAGE_DIRECTORY_ENTRY_BASERELOC;
 	uint64_t image_base;
 	unsigned long virt_size = 0;
+	size_t hdr_size;
 	int supported = 0;
 	efi_status_t ret;
 
@@ -1053,6 +1053,13 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 		EFI_PRINT("Image not authenticated\n");
 	}
 
+	/*
+	 * The PE headers, up to the end of the section table, are copied to
+	 * the start of the loaded image. The check above keeps the section
+	 * table within the image.
+	 */
+	hdr_size = (void *)(sections + num_sections) - efi;
+
 	/* Calculate upper virtual address boundary */
 	for (i = num_sections - 1; i >= 0; i--) {
 		IMAGE_SECTION_HEADER *sec = &sections[i];
@@ -1077,9 +1084,24 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			return EFI_LOAD_ERROR;
 		}
 
+		/*
+		 * A section that takes up memory must not overlap the headers,
+		 * which are loaded first.
+		 */
+		if (section_size(sec) && sec->VirtualAddress < hdr_size) {
+			EFI_PRINT("Section %d overlaps the PE headers\n", i);
+			return EFI_LOAD_ERROR;
+		}
+
 		virt_size = max_t(unsigned long, virt_size, end);
 	}
 
+	/* The loaded image must hold the headers */
+	if (virt_size < hdr_size) {
+		EFI_PRINT("No section after the PE headers\n");
+		return EFI_LOAD_ERROR;
+	}
+
 	/* Read 32/64bit specific header bits */
 	if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC) {
 		IMAGE_NT_HEADERS64 *nt64 = (void *)nt;
@@ -1137,11 +1159,7 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 #endif
 
 	/* Copy PE headers */
-	memcpy(efi_reloc, efi,
-	       sizeof(*dos)
-		 + sizeof(*nt)
-		 + nt->FileHeader.SizeOfOptionalHeader
-		 + num_sections * sizeof(IMAGE_SECTION_HEADER));
+	memcpy(efi_reloc, efi, hdr_size);
 
 	/* Load sections into RAM */
 	for (i = num_sections - 1; i >= 0; i--) {
-- 
2.53.0

