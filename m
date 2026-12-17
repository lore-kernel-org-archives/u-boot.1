Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B78606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cWCCpOu/;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PApYvJZg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F065082178;
	Thu, 17 Dec 2026 12:28:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3NJy-u_Q6bvP; Thu, 17 Dec 2026 12:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 02330821A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510500;
	b=Zzx95cLw6CbwhnNIxMl1k2UMAeIROLUDDt9MWm+qdWU94jkqtoQn+U3oKqkVTY/H4WCJ
	 c7zfUNkjrJbmX4emCeyzI1OAVeExvF3LcBMdfWZdYd5jRFzzDLPsczCjCJMUSaH9J6JRE
	 /ZQWWRO8ahsqFiqOgzvgD8TaCKQV0k7ORBK5bFWcWiAx/ag0Or9DIZg3l9UqE7MddWOks
	 cZUVjV+/0jMY/S50yMQdnrocvjXXo+iW9SZkFbvYwsvL+9JWXbKNhEdRa59wBdDitZezv
	 7azi7HbNqvG6Mzp8yWLSv+13HJD1J+pnNnhzcjojh7+9ApJXbyzR7GU99+I8ISMqqGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vZFFejd5IpHyZYRUR6yJUfFGDUWgc8qmDvsLYCbi9I4=;
	b=OULH5u2/H7cXYeVCTitEUuwBMAR76eHY+AP0S+zU24muSuHMXSx2Uk2C0wyAUNknqOpW
	 yc58lH5CqXOCtQlt/n9E1rvpLethX57yycV/IK0H96RbfCmdM0f0HzFivFQ3DvA7PO+9l
	 KjWHp3gIi2Tyrh7PenAjcLIvlxlI+Z1vC77GKVXrqrU3HzsPl3Vbvc3CCHyZyhIAaFlRD
	 cBnQxNpUc3kV7/6+GAStooU052O0oaeOnUr1jkHb3UsHsUQzzZO3y4fOoFbcgtnQponLQ
	 AlB6iZHo3M16V79gw8IrE+8oNwzRcGk8zUmdfpIrGVN1NfKgztPLBmZZnFWraaR7QEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510500;
	bh=vZFFejd5IpHyZYRUR6yJUfFGDUWgc8qmDvsLYCbi9I4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cWCCpOu/eyWK3/VEab29VxNN+AsswB26b8YDriIgDX74Qxn3x6XNALsSwwRg5GHOf
	 IM+zeS1uwRjUW2PagMzWpzGTVTJHx1kwn/CHyCM68q/NzooDI3xZjQo62eHIjPi2mm
	 x10TPcfNDK6SEgxdfOGhnSvG2QdDA1SjOfohvSzTv0Izimzp2GINMBu7E0rrP6VInl
	 Qd3/HL+tabh9yKHZqTunzrdlh5VixfXsvZNvTcwqxohhUqA0HpXIulVw6gX6oRC/fx
	 GeWEXOr/WK0npxMTzmU9W8EayOIyUPL8VmgxVj21rsWD1UE9AbHCvCicXKsf1n2RE4
	 l/tWC3h5zAHeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02330821A4;
	Thu, 17 Dec 2026 12:28:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4854475E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2E1796068F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mj1F80U7BsJv for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C95960F2F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=PApYvJZg
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1C95960F2F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:17 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so4868225e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510496; x=1798115296;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZFFejd5IpHyZYRUR6yJUfFGDUWgc8qmDvsLYCbi9I4=;
 b=PApYvJZgxaHDGPP3RCepfwKuqUe1KQV4XdJrMpjZCPChoGPuJB/uW+BRozYX+q6DyH
 I+W6SOa5l58p7+TWq6XTWO8dy9EISYLwjwIXpjFZfomxOYlfaEo6RPw27asCiUe48aJx
 XPtzwnZghmN3I8usr4XMoYmKATUvZuo5qTDqL7kAhQqennjUyMCpjXmbP4eqBXL7KS+D
 qxUqBJd+rxSrWDa6r5kG1pqm9lMpRmnwP9tDvoqIW9xgc5+2I0nvqxIbJp8mHAczMAxn
 lPM5RR8dGh+FAu7P3a6C0eHdoGyrFSPjzwJM67VJ1JORGU0ToZ6tP3fKHB0h9yVZVRxr
 os3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510496; x=1798115296;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZFFejd5IpHyZYRUR6yJUfFGDUWgc8qmDvsLYCbi9I4=;
 b=noBE3rqnrHwtS7X5Wodj9XBpLoZibJ6PxfEfldEQ0sBHV2moe3XcVH8gGYaqmhtYCC
 HimLH0OZ+jdjESCwydWHd46APoY04y83w1k4UDAlq8882vsXR+zTC+gFI5kmGhxj0CzK
 MX4Dbud8DlvJa+M3N/ADQRJvTBicjI/paQtbHJxg9EwOdHgSPJW4P9HHWxrQkTFnt8Gc
 bVmMU7+ncWkvzVUQB0hyg5IH9L+OX0vJnojSJalaY1gjMM5tM4xnCL6WYoJGjcW13t5A
 W7h1t008+oDIf46WQ0iJbiQI2nNwL3Qbj2hC4YbfvEsj9oexUX+7Ri5iaoGZpclWeV26
 Pqfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYXmUQIIGm0ZqjSjeDrHxYwVcvAVilge4wNLASmNWcjhf1oGOiBKQwKAHUfofbqqn2gaAhdZ0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHfW8Gnx23g67ksXY7v8vEF3bZy6YYxppMbdK6N85Uik/rrVmfS
 RNX3LevW4wRKhJ9wKzmkXRVGFTczEUgRywl744raKySOZ2wq+Hi+aO8YsvSVt6r3cqk=
X-Gm-Gg: AZFdTZcnCCZecpkTYwZZrNrI381EWci/9adN00lsh/0zFzIyYhucITzxU6Dh4Ceetjj
 yJhv9oafG5a8Kge84Qy5iVLJwySzW+97GNi4qMQljB/rQ6bBSaHw0N0tcshYMt5lx0EHcPD/3cn
 nLdfvkv9EFl/RNn0u6pXdlZoGYPDNCNdPL2tH6BUCuf1Li5TXNEruturtCB1i1pvxbUytSkbv95
 srwqk6I1JKknR664ZxQYioI1OXwLhgovrJV3jUOUOwtsKGSfzOiJeIFlsq5hZ40Nu07rjv6Khsl
 fuDMedp8RAtKv3UnxJgUMEBFVGB6sBHB6diNP397n/WjS8Rg7bzaykeIwbD6fDK7826/p6xRrNs
 KXINdpuVnIZFyYt33qKsnHrrAzFVd/irMlgz8XywwCX6rpHVh9OMPn4yamZWEq3uPtNiwfBbumE
 yy9jy7VhIAHpWmwc/BesrhpcQzOR42NQyP+Gl03EvdZYaTmZkAjE6b9az7bHtNxi/mMYsv+Tn+t
 iKpMRC+7TlzqhbjQ1+w+TWGRUdDrbu27sQ1zL9E7XYjczTn4lfQGyP2zk+lvHWGyuzEMR7xbjL2
 XaG5FNCmn3pxtOaJTulHDDq4+za4Upme5k/PwZ8MvXYeHJdCONwUjPA/weLyMKxfxp11zu7hkZZ
 4TPhHP2qJoErKy7Edb29bphu77M4qP5ZQwC3H4FFIIJHOWWUXw7w00h0/0lp932C+AhdF/XQ/69
 5AmTSojMn8YXDdBuCuV8taNCQ7av9Djp+agaXkQ7GWFE6yrcRfirWSKe8lOC4VMtOwxjqcI+ULq
 EPUgVUgsBeFbakbozD0/uuon2tojkPTm4lICXiFNsYsklkXx819WUQGnh+I3AtJ2riXKuBOHnaT
 xDrA7HCL/EK0YEf8Pl4md0oqP9jVBSi0lVDcEMODrs6/QszDygbWBB9wOOlhvnYRO/69e2ufV4h
 rTDH/sjuOM5NbVmbbJZmX/ujE3DBSGFMk9xEe0AU0M/mL+aRcADp6MzgE+GpSlkZ8ywQ/M2fXV+
 foP5UMQljCBfAXmy1ZQjV0CUrharXxu94=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id
 5b1f17b1804b1-4bd9e0cc192mr23947085e9.19.1797510495807; 
 Thu, 17 Dec 2026 04:28:15 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:15 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 04/15] efi_loader: check the PE headers in efi_image_parse()
Date: Thu, 17 Dec 2026 14:26:59 +0200
Message-ID: <20261217122750.2860410-5-ilias.apalodimas@linaro.org>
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

efi_image_parse() collects the regions of an image to be hashed for
Secure Boot and for TCG2 measurements. It assumes that the caller has
checked the image: it reads the section table wherever
SizeOfOptionalHeader and NumberOfSections put it and hashes SizeOfHeaders
bytes of header, without checking either against the image size.

Call efi_check_pe() first. Require the optional header to hold exactly
the data directories it declares, at most 16, as EDK2 and shim do.
Require the section table and SizeOfHeaders to lie within the image, and
the section table to lie within SizeOfHeaders.

barebox, whose EFI loader is based on this file, added similar checks in
4ec1f7166778 ("efi: validate PE parser input ranges").

Fixes: 4540dabdcaca ("efi_loader: image_loader: support image authentication")
Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 58 ++++++++++++++++++++++++++-----
 1 file changed, 50 insertions(+), 8 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index a908c9fce110..ea38a9b07c21 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -393,6 +393,22 @@ void *efi_prepare_aligned_image(void *efi, u64 *efi_size)
 	}
 }
 
+/**
+ * pe_range_ok() - check that a range lies within the image
+ * @image_size:	size of the image
+ * @off:	offset of the range from the start of the image
+ * @len:	length of the range
+ *
+ * The range must start inside the image, so an empty range at the end of
+ * the image is refused too.
+ *
+ * Return:	true if @off < @image_size and @off + @len <= @image_size
+ */
+static bool pe_range_ok(size_t image_size, size_t off, size_t len)
+{
+	return off < image_size && len <= image_size - off;
+}
+
 /**
  * efi_image_parse() - parse a PE image
  * @efi:	Pointer to image
@@ -412,25 +428,34 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 		     WIN_CERTIFICATE **auth, size_t *auth_len)
 {
 	struct efi_image_regions *regs;
-	IMAGE_DOS_HEADER *dos;
 	IMAGE_NT_HEADERS32 *nt;
 	IMAGE_SECTION_HEADER *sections, **sorted;
 	int num_regions, num_sections, i;
 	int ctidx = IMAGE_DIRECTORY_ENTRY_SECURITY;
 	u32 align, size, authsz, authoff, header_size, num_dirs;
-	size_t bytes_hashed, opt_off;
+	size_t bytes_hashed, opt_off, opt_size, dirs_start;
 	size_t csum_off, subsys_off, dir_off, dir_end;
+	size_t sections_off, sections_size;
 
-	dos = (void *)efi;
-	nt = (void *)(efi + dos->e_lfanew);
-	opt_off = (u8 *)&nt->OptionalHeader - (u8 *)efi;
 	authoff = 0;
 	authsz = 0;
 
+	/*
+	 * efi_check_pe() checks the DOS and PE signatures and that the image
+	 * is large enough to hold a 64bit NT header, which is longer than a
+	 * 32bit one. Every optional header field and data directory entry
+	 * read below therefore lies within the image.
+	 */
+	if (efi_check_pe(efi, len, (void **)&nt) != EFI_SUCCESS)
+		return false;
+	opt_off = (u8 *)&nt->OptionalHeader - (u8 *)efi;
+	opt_size = nt->FileHeader.SizeOfOptionalHeader;
+
 	if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC) {
 		IMAGE_NT_HEADERS64 *nt64 = (void *)nt;
 		IMAGE_OPTIONAL_HEADER64 *opt = &nt64->OptionalHeader;
 
+		dirs_start = offsetof(IMAGE_OPTIONAL_HEADER64, DataDirectory);
 		csum_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER64,
 					      CheckSum);
 		subsys_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER64,
@@ -447,6 +472,7 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	} else if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR32_MAGIC) {
 		IMAGE_OPTIONAL_HEADER32 *opt = &nt->OptionalHeader;
 
+		dirs_start = offsetof(IMAGE_OPTIONAL_HEADER32, DataDirectory);
 		csum_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER32,
 					      CheckSum);
 		subsys_off = opt_off + offsetof(IMAGE_OPTIONAL_HEADER32,
@@ -467,13 +493,30 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	}
 	dir_end = dir_off + sizeof(IMAGE_DATA_DIRECTORY);
 
+	/*
+	 * The optional header must hold exactly the data directories it
+	 * declares, at most 16, as EDK2 and shim require. The section table
+	 * follows the optional header; it and the whole header area
+	 * (SizeOfHeaders) must lie within the image.
+	 */
+	num_sections = nt->FileHeader.NumberOfSections;
+	sections_off = opt_off + opt_size;
+	sections_size = (size_t)num_sections * sizeof(IMAGE_SECTION_HEADER);
+	if (num_dirs > IMAGE_NUMBEROF_DIRECTORY_ENTRIES ||
+	    opt_size != dirs_start + num_dirs * sizeof(IMAGE_DATA_DIRECTORY) ||
+	    !pe_range_ok(len, sections_off, sections_size) ||
+	    !pe_range_ok(len, 0, header_size) ||
+	    header_size < sections_off + sections_size) {
+		EFI_PRINT("Invalid PE headers\n");
+		return false;
+	}
+
 	/*
 	 * Count maximum number of regions to be digested: three for the
 	 * header, one for each section and one for extra data.
 	 * We don't have to have an exact number here.
 	 * See efi_image_region_add()'s in parsing below.
 	 */
-	num_sections = nt->FileHeader.NumberOfSections;
 	num_regions = 4 + num_sections;
 
 	regs = calloc(sizeof(*regs) + sizeof(struct image_region) * num_regions,
@@ -500,8 +543,7 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	bytes_hashed = header_size;
 
 	/* 2. Sections */
-	sections = (void *)((uint8_t *)&nt->OptionalHeader +
-			    nt->FileHeader.SizeOfOptionalHeader);
+	sections = (void *)((uint8_t *)efi + sections_off);
 	sorted = calloc(sizeof(IMAGE_SECTION_HEADER *), num_sections);
 	if (!sorted) {
 		EFI_PRINT("Out of memory\n");
-- 
2.53.0

