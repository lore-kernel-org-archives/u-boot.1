Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8473606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ixuu65oe;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tXYJW3Nu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6CA4821C5;
	Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LYcqWkY6nFkj; Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA52F821AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510511;
	b=kfw46lxfjivJ3YGWm3ZvIam3M5f+eZsxxm5Oez5wvExq1yvgyLk6AJdq3z4b+kfg10ug
	 ey7EPu+8UAmU4I4IcvdKCcf3OyhnmNX0AbWQtCnD6a6DtZ67r+T4N6z0fIKzz/Mbrpr7g
	 S106highccZJ2AbBeAMF3qEtXrcQNAJiJXo15u2xkkNnuF0540+cydT8sMdBeitc3Z7HL
	 E9yKjm1cSWF9hmLd4ezShqx+XwLX7FCJRP0EcgMAbN7BR+DbimL+E8rbBrReJNPlvL0gP
	 6/3VeofWXX+9nmkzRYJ/qus+RqkU1cdjZFjpdFd/bHKSDhavkeXeKlzDDxXoSOhLzbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vbxrLeX1rs6aRuelMsvPeOb1MNpARRfgjlnYgcqtgnE=;
	b=lFeXKBcrvtNjcOe0HUiLg5cfJUnnb3UETDUE4lQk3vlSzMqtdS+NpFBrVbO1NVDUKLOi
	 +7wNE00/vLviC4EZoZQfaE8Kvp3l4JmQS0jJr5srP5bYIXa7YxSFVk3oybJZ9hUgjNFwq
	 2/IcUlcmQ3l7h/jJXSomKHGUGSE3WaM9umUn5C2SyYsKxBhA8fzIVlPUZ4Yrm6QtHy7LG
	 ZcasGEYAnXfnGkoxPUGkz+rXed9hJ9xG4TpW1Vpb9J6ulCBM7eO0l13SfHvfBVwbOzWCn
	 qKEiJ8QSXK8UU+Sl6nvLDXdOmdavYx9WRmJAXBgXg8yRcgx/crbVP53W7p/InZfZMAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510511;
	bh=vbxrLeX1rs6aRuelMsvPeOb1MNpARRfgjlnYgcqtgnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ixuu65oeiHzsncYhbslwdVJZrHH4uOcCPuLVOokO/e717MaGlohCxg/pwCtDRgAnr
	 QZ+dC5MdoT5gy6+Dyuo95I0m7IThOgWRD/FepJhhKNIXDddFG1i1U889Obf1dr4uLB
	 +vxrBX97M9I4CzN+W/xbnkyoR9J8P54JQGdVW8+qddyT1RqKutJx3ONY9hKYroYCH3
	 aEA6kayy+5ViHucgTZnAOYUhEWusQCSm0yK4J8vT2MVcSC1FRqya+yNR1PboPGkUlc
	 P3lceaaTQ82Yx9nf1ST8xrirq/8fFFQJTS06hcDWUXyqMpGHlvACCScNTgznYpKfSQ
	 8uSrd0HCpFwig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA52F821AD;
	Thu, 17 Dec 2026 12:28:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D60AD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 62EED40722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQD43OVWBxK5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C55F4070D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=tXYJW3Nu
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C55F4070D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:27 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ec72108a00so298626f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510506; x=1798115306;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vbxrLeX1rs6aRuelMsvPeOb1MNpARRfgjlnYgcqtgnE=;
 b=tXYJW3NuA8GsjBahFByhZL4+058QQhRjLKdJibynlcPa05y41Y/q0kQKMBr18L6GDF
 4Ki+Bf3+auv+7YsU1CDT5XKkg7wKZ0uyKDleXC1VQ882bEm4pwY1aX8EiBSqMuRtlZfo
 CEXbR0o5D0/1Txww+G0uWMACDmAncgRis086Ue8IKffyGVoVHENdf8amSLtrZ2WCYWNt
 VXcZg+PCsJDIpmGd+FXFhyw7tDtys4Pwc9sFoJvJ+xwv+yr1o9XXQRHEYoi1ss+dfQcD
 oQHR4MLeTLUGaS7Q3q/pjzOcCfjCDNWN5Dy33ByjV6aZSIy+SToWB9VfZV1w+885zWJw
 A9tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510506; x=1798115306;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vbxrLeX1rs6aRuelMsvPeOb1MNpARRfgjlnYgcqtgnE=;
 b=ARip6OyZsjev2uP5jVmwNdmhcI8zsWFQs9aU/F+VgCkIs7Crtzb5MnxHURt6o+mHvU
 uFMY59q8T3spGWzRtoV5jKY3AKk03+Vs7eOSH8bD8BCCDZkoSK3NqfmRRC6Oy8t614Dj
 XZSITZeC95cZTTtqTl0dEpNu6Pn9ldjjmEAqbAoWp8YcJcLC2vfDcpBA04aE/+x9SJX9
 LDijd3UGdbU243HGc73j0MtkzBmTGFfuQDMOz8h7BcsWHVQyd73Trb3XNWU8fV7btNQk
 mr5LViB73jkkzU3GhuY4Mj94h8b8g4Sa741Yubw/LxMULeYujfKY9LovGi4M6XCgv4qu
 IxOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGz4oJFD+bNn32NdF7KQg09SbeYcsSB4WqVNvzG/XvaEtsYKSTZF43PJ3nGCoIsqKDXjKnvWFQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFHMT/3VVjf/4nH8483lEHc4MSSdt/dPdFy6MZbNJ1bQ+Ac8HyP
 ZT2XMHU6sbbZzeGs+YUbswIaSqxKH/2n/0Bz6stry391Z+WnkA97l1NOerr2+5ItfI0=
X-Gm-Gg: AZFdTZcLW8UT4J4ujK6y8KYOx2TbTL99Ib9/LHRQZdZR0sMKPJNR/Jh5M55ZjWnyeOL
 zbyi0zK/jCUnppoIUpK+ZRr8V8wA4ZVT7IFcBkCH0trURlg3S/esGHb0y8auxeQKlSA/broAKVV
 CIyAot5k8V4ZekWd5AhKpgdCwVUiZMPTQ8+srescDRAVAl4AZ/Qt8km9stFjaLDSZfLAR9G6bAK
 kawMP8m71sYGXc2ChUWIo569/AfZCx9SJuecBxKtf79CbjnzyzBCi7zxj1R5H8u2iU3kXyXz66Q
 KljlqbZkAosYZkSzp21JQDPJS5pgyezDMAZVrk4c0921xLUX8UrIvJCokeSzOD3YbwN3sVbxJu0
 PFzTym+QPGRNCm+aqacK3LvWMghyLrDY0Y7ZruLEm/yFUM6vBenftlwH3reHy9SQ/LTYqeOdhSO
 g/0fc4oLFBEX76VffxKs400DuZ7sZ1ocb+oHCdN3ZgUt3NzHZQqjnxH1bL5D913lTzmtFLvAen3
 lHaq2kLRK/H7i063njAd2oh62tFpelVz4GcOIOBWQ4gh34rMI0SZbvi3FIVcnA36fRcc2cYJYK3
 KWjbFqR77qucW5GizU1VlLTkVRAfhyyxtGNV4uIc4jgDdC8IrPRWd71i7fBYtDYlYxf/wMnsGXz
 FZ2en6TJrgLMXDAVtiEix0+cNS3NtMHZgGM5FWqJK+UbTXu5nYr2TT3bM+380nL7m27G0RMfdiP
 RWzhx/3NFAzyD45IP6LEOiL/f2N8Jty00ihw3Y028hi061cBRR+TKV/8VgN4j0lvXosQymRAeVR
 BT667lsKbcd1jSrxUa0941WMf7JbUJYoFEBA8i6o3JJyIi/jFr9/Wbat1IaM5NaGAIGs5dfz3Gr
 cw2dLwZ8At9pE8JjCWbmLc4OWV9qq6ETuhXSLQmJV45K23feMEifiw1w1+kK2hp2NaRNeUkxMB3
 FBQ7Qoy2EdO8bO75RbqVVshNddx9w4EWwsB+QIsLtOgmMRIlsYHX6oY/gI+jEfSyitiS/3w8BmR
 aOvXDzxBfdLQ==
X-Received: by 2002:a05:6000:1861:b0:4a7:1fca:e52d with SMTP id
 ffacd0b85a97d-4ec1cb16a28mr3375208f8f.9.1797510505978; 
 Thu, 17 Dec 2026 04:28:25 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:25 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 07/15] efi_loader: check the hashed PE regions against the
 image size
Date: Thu, 17 Dec 2026 14:27:02 +0200
Message-ID: <20261217122750.2860410-8-ilias.apalodimas@linaro.org>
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

efi_image_parse() adds each section's raw data and the extra data after
the sections as regions to be hashed without checking them against the
image size, and it ignores the errors of efi_image_region_add():

- PointerToRawData and SizeOfRawData may run past the end of the image,
  which is then read out of bounds when the regions are hashed;
- the start of the extra data, bytes_hashed + authsz, can wrap around;
- a region that efi_image_region_add() refuses is left out of the hash
  without any error.

Add efi_image_region_add_checked(), which adds a region only if it lies
within the image, use it for every region and fail on its errors. Hash
the padding of a section to the file alignment only as far as the image
goes, so an image whose last section is not padded is still accepted.
Free the sorted section table on the error path, which the new error
exits from the section loop need.

As in Authenticode and EDK2's HashPeImage(), the extra data starts at
SizeOfHeaders plus the sizes of all sections. If the sections leave a gap
in the file, it overlaps the last section. Add it without the overlap
check, so that such an image is still accepted now that errors are no
longer ignored. Overlapping sections are still refused.

Fixes: 4540dabdcaca ("efi_loader: image_loader: support image authentication")
Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 95 ++++++++++++++++++++++++-------
 1 file changed, 76 insertions(+), 19 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 520a0a23017b..eda18d86b6f9 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -410,6 +410,32 @@ static bool pe_range_ok(size_t image_size, size_t off, size_t len)
 	return off < image_size && len <= image_size - off;
 }
 
+/**
+ * efi_image_region_add_checked() - add a region of an image
+ * @regs:	pointer to array of regions
+ * @efi:	pointer to the image
+ * @image_size:	size of the image
+ * @off:	offset of the region in the image
+ * @len:	length of the region
+ * @nocheck:	flag against overlapped regions
+ *
+ * Add the region [@off, @off + @len[ of the image to @regs if it lies
+ * within the image.
+ *
+ * Return:	status code
+ */
+static efi_status_t efi_image_region_add_checked(struct efi_image_regions *regs,
+						 const void *efi,
+						 size_t image_size,
+						 size_t off, size_t len,
+						 int nocheck)
+{
+	if (!pe_range_ok(image_size, off, len))
+		return EFI_INVALID_PARAMETER;
+
+	return efi_image_region_add(regs, efi + off, efi + off + len, nocheck);
+}
+
 /**
  * efi_image_parse() - parse a PE image
  * @efi:	Pointer to image
@@ -418,8 +444,8 @@ static bool pe_range_ok(size_t image_size, size_t off, size_t len)
  * @auth:	Pointer to a pointer to authentication data in PE
  * @auth_len:	Size of @auth
  *
- * Parse image binary in PE32(+) format, assuming that sanity of PE image
- * has been checked by a caller.
+ * Parse image binary in PE32(+) format. Each offset and size taken from the
+ * image is checked against @len before it is used.
  * On success, an address of authentication data in @efi and its size will
  * be returned in @auth and @auth_len, respectively.
  *
@@ -428,12 +454,12 @@ static bool pe_range_ok(size_t image_size, size_t off, size_t len)
 bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 		     WIN_CERTIFICATE **auth, size_t *auth_len)
 {
-	struct efi_image_regions *regs;
+	struct efi_image_regions *regs = NULL;
 	IMAGE_NT_HEADERS32 *nt;
-	IMAGE_SECTION_HEADER *sections, **sorted;
+	IMAGE_SECTION_HEADER *sections, **sorted = NULL;
 	int num_regions, num_sections, i;
 	int ctidx = IMAGE_DIRECTORY_ENTRY_SECURITY;
-	u32 align, size, authsz, authoff, header_size, num_dirs;
+	u32 align, authsz, authoff, header_size, num_dirs;
 	size_t bytes_hashed, opt_off, opt_size, dirs_start;
 	size_t csum_off, subsys_off, dir_off, dir_end;
 	size_t sections_off, sections_size;
@@ -542,14 +568,20 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	 * 1. File headers
 	 */
 	/* Skip CheckSum */
-	efi_image_region_add(regs, efi, efi + csum_off, 0);
+	if (efi_image_region_add_checked(regs, efi, len, 0, csum_off, 0))
+		goto err;
 	if (num_dirs <= ctidx) {
-		efi_image_region_add(regs, efi + subsys_off, efi + header_size,
-				     0);
+		if (efi_image_region_add_checked(regs, efi, len, subsys_off,
+						 header_size - subsys_off, 0))
+			goto err;
 	} else {
 		/* Skip Certificates Table */
-		efi_image_region_add(regs, efi + subsys_off, efi + dir_off, 0);
-		efi_image_region_add(regs, efi + dir_end, efi + header_size, 0);
+		if (efi_image_region_add_checked(regs, efi, len, subsys_off,
+						 dir_off - subsys_off, 0))
+			goto err;
+		if (efi_image_region_add_checked(regs, efi, len, dir_end,
+						 header_size - dir_end, 0))
+			goto err;
 	}
 
 	bytes_hashed = header_size;
@@ -570,14 +602,29 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	qsort(sorted, num_sections, sizeof(sorted[0]), cmp_pe_section);
 
 	for (i = 0; i < num_sections; i++) {
+		size_t size;
+
 		if (!sorted[i]->SizeOfRawData)
 			continue;
 
-		size = (sorted[i]->SizeOfRawData + align - 1) & ~(align - 1);
-		efi_image_region_add(regs, efi + sorted[i]->PointerToRawData,
-				     efi + sorted[i]->PointerToRawData + size,
-				     0);
-		log_debug("section[%d](%s): raw: 0x%x-0x%x, virt: %x-%x\n",
+		if (!pe_range_ok(len, sorted[i]->PointerToRawData,
+				 sorted[i]->SizeOfRawData)) {
+			EFI_PRINT("Invalid section %d\n", i);
+			goto err;
+		}
+		/*
+		 * The padding to the file alignment ends with the image. Round
+		 * up in 64 bits, where the sum of two u32 cannot wrap around.
+		 */
+		size = min_t(u64, ALIGN((u64)sorted[i]->SizeOfRawData, align),
+			     len - sorted[i]->PointerToRawData);
+		if (efi_image_region_add_checked(regs, efi, len,
+						 sorted[i]->PointerToRawData,
+						 size, 0)) {
+			EFI_PRINT("Invalid section %d\n", i);
+			goto err;
+		}
+		log_debug("section[%d](%s): raw: 0x%x-0x%zx, virt: %x-%x\n",
 			  i, sorted[i]->Name,
 			  sorted[i]->PointerToRawData,
 			  sorted[i]->PointerToRawData + size,
@@ -588,13 +635,22 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 		bytes_hashed += size;
 	}
 	free(sorted);
+	sorted = NULL;
 
-	/* 3. Extra data excluding Certificates Table */
-	if (bytes_hashed + authsz < len) {
+	/*
+	 * 3. Extra data excluding Certificates Table
+	 *
+	 * As in Authenticode, the extra data starts after SizeOfHeaders plus
+	 * the sizes of all sections. If the sections leave a gap in the file,
+	 * it overlaps the last section: add it without the overlap check.
+	 */
+	if (bytes_hashed < len && authsz < len - bytes_hashed) {
 		log_debug("extra data for hash: %zu\n",
 			  len - (bytes_hashed + authsz));
-		efi_image_region_add(regs, efi + bytes_hashed,
-				     efi + len - authsz, 0);
+		if (efi_image_region_add_checked(regs, efi, len, bytes_hashed,
+						 len - bytes_hashed - authsz,
+						 1))
+			goto err;
 	}
 
 	/* Return Certificates Table */
@@ -618,6 +674,7 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	return true;
 
 err:
+	free(sorted);
 	free(regs);
 
 	return false;
-- 
2.53.0

