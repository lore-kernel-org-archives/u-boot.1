Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B036606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=by2UcmVo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ETSaKQy9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBCD7821DB;
	Thu, 17 Dec 2026 12:28:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dGLyXbYKNBuT; Thu, 17 Dec 2026 12:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E1E5821D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510524;
	b=Bg+9LUKYOUaaA/we/W/MdJHUC+y3YTGbSbsk47HYhMJgEkVeNkalwBDSNtqrnlJNaM0w
	 PelqJT8VxsXgT0UCdr3rAVhX5IGxhY6MqcKWNAzHqUE/5rMhsfoREyK5uZ2yD4taIrEt7
	 O1FKDvcG9NfGPen+fCqUVmTcoADnGkEdrIzKq9QImQjK6SVcTorJTx+4t708cEGtfAYGE
	 2DyXLo+stxiAFxUoOxzeur93wFeIlKZimpwwOeVA/MfkBiXZ0Kzoczy3YCHDLL8bchufs
	 DmsyinXi0QfoDZQqSer6pkialUFsJd55zLxSx69I7GBshr7ynGhWdMl1CliNCOLsupg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mA+5t45Ac/IscGhGUZqDGK875qkS+OufaEoQTS7P5h4=;
	b=r6cdFU5LSuxDkzkZ41taLdof6ao4fEYT1HW0yYYYMyTChlqz0E8mA1oNWtJeX1CaoP98
	 8DbRWQxooQN399KHIfqtnbvksAcpf5UDdmFxS8CUJ5js8lXnL045bPdwtTRPkySkGg9Dy
	 C9uzwkQwDc5xwCHp8qce2y0YSj6uYaf+hxvP1RjUHF8ww9NetbVBDAMD1xdjxMlKc4mpG
	 RRgv5/GX62y3PjgI0b4RsxCtLDYwtLzw1vhtvBBpUp/YBXhVBi2Sl8FdycsPI/rE62lng
	 U0o2t54OnzS0BmHzhwiSQBEApsysCYO9XdlgdC/1qeL93RwNrWZKgGLXTbeM/X5kmWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ETSaKQy9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510524;
	bh=mA+5t45Ac/IscGhGUZqDGK875qkS+OufaEoQTS7P5h4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=by2UcmVowrV4KeXVEpgpuKoNdxH7iSfL2ee2XCqGyZDQQ9sqMADPM0/yHrA36EDzc
	 8UEViRcny/j90f4b5/IamuuziCbc1KhfsCGUyJu98orcy0H6+dk00CQpYS96N10Ir6
	 UsTq1/UhO09v2AyMAS7dhNkUB/ffGu7Ji+Qy89tXXo0VDYr98LOEWKg//7v0ef9Zqe
	 lIlaXdcjDiZK4nac2ONQVDoshXHeDJhj/jIY9CyOekxAQRMi+xCFPIRTcX2lR0zCxv
	 nJ7hrgss9apy9opNk4hvbmUBkuLRqkuVHK3HZHuk6tnnnf2RYIdWlFy7M1cvBkqZ8E
	 EqxyqHwMDBiPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E1E5821D3;
	Thu, 17 Dec 2026 12:28:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5405E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 970E5821F5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FF-omKIqyTfc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5107821D5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ETSaKQy9
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B5107821D5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:41 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so6755495e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510519; x=1798115319;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mA+5t45Ac/IscGhGUZqDGK875qkS+OufaEoQTS7P5h4=;
 b=ETSaKQy9+UyPWgfYEX5vi2EdwGNUpMdQFZpJPYPCDUNg6pDStvV21VBy2Wqae+VYw3
 x46Av02/3Zf0LdFJ6+EcvK5q6Fo5rP8JEJH7BYBoxsEzzwnHyuXWsXYl9S2A4wPMN7xG
 twUnZQ7dBEgtm4FXle/VSXk3egIgjWnv31DEJZXI8m4YVXjU37IJkX3gTe+W7T4dnWgg
 vcA5eLipt5kN3awEfWttID46oj/Ys0FYThF8MfCrRwL3iYNZmP36JOcwGdwS/M88gnKk
 MKe2isS0NI5M2k1wA7OEMDDQaT2Npo5aZoD4V+nZDGbIaAPWORgefRZpYTx1pZo29lQP
 JfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510519; x=1798115319;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mA+5t45Ac/IscGhGUZqDGK875qkS+OufaEoQTS7P5h4=;
 b=jtpoWr78to+IcqXCMcpjsZUB/l1si8a86lv0RKrCnF5yDZmteYrv8T7vCbhRs6arIS
 6eLJT81BNCGfMY9auQJ4eLUlldwP/NzpaXGjlDdC8DqWWLtq+tztmBJjXnZAGWpV+gw/
 Nr58QD0rmIWgY2gwaJPLzt30HzX1HvEoekfMYBg6AUeZvUe6V5zQV1M4roSUV4z4gAOw
 wqL3z33MtK+aRT2DgrY+PlEj4oT5B2Z43iXPaMuxI9XliMaIz3FRmPYhsW5C1QWHO9As
 rlLjwPVd2lz6eXvqhxGDyxG8ZdDW0kdDNa1XoySkex92SyG9pb9fKVXB9FBTMxw3S1sy
 AoEA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrEQW9qOs/6K/uFq6Bb6u5ugaJhLYDbTkW6j6DmjZ0sSiiecGPJxE9n9s3iuzaygliSfUiyNU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFgBs+bUIjuhPKAFh6l/PzHrPmIy70JNxNSBh5RIvlccPRbH2yn
 fu4kTbsqw12YWSlA4d5dvLBY1R2QTNYFAUmmPELvouyZ7ahiuiy2i/SfqdMrH5jjvdk=
X-Gm-Gg: AZFdTZcM8D6oWQmXzKoAKnomYYI/GfBGov2YN4nakYh5JrtRb5MnAz7FP3ebWqW8K/Z
 6I1DFkubP9nUrd4qpyt7K/V9i5jnujXzbbAoFkPlyf3FmOo6ohm2m1BGsSEWO94fgqqaCHpQgfq
 r3BudwvvRbyCuseNVWDORRUvLMM/MB4/rjN/PSveC2hXPaMmMoDlD1Y3zmBBk+vDzH8zX08EekR
 WnIVsu8blhVcw/p43pdaPVpPvzdH1Bf/BnwLBLobgzC6yD7QaZtEVPsXffUdqll4wseUDKh3GKC
 Xfh+tDpuKF3dcONRiv4Tq/e+s1zCAQCdyJhCPmxZ6UgyW4AkxhVLim57/aePM0+oFvM/NQcrYMN
 3jmLtFc7bZL6Km6uRBqPbchNsNU2qLXFK0btLfMp+7toWCTU2iccXpI1rGVQfXb0wFq3xfwhe2/
 sTo9RKIp8AMovOUWdbCx7XxnX1+wY9txSgS3dME5/K5E0+e3QWr/OOPIyNysK0H+ofwlKMyZUgt
 81uimDoF+1u9taVlMWcBa84uwNJagWyaL6jSYJlBLe8fa6AWu5MumMHuIcS1fJfrd3X9I4CTIpR
 BtUiGa4AC1lF7e5cbJCYT79CMMnGmVcBHdOU+zVeuKsd9h7tMbFQAPHIuKz4h90J9oB41VNzVpb
 6GcKlA6uMC21AEBBTTlkNZ967ywHjCE6+jFpdMDbogKwTdS17W9OUDIIuNYBsCWjSjRdITo14yR
 dJvTDJTN6azcVHV7G84F2eIjC/AFJCn1vQeMV3z1gz8QP67VYSNYCtmjMvVyUgcm1KufcVQAekI
 HsDOHFv68jNs1dL0s6vaz3g5TT52cQ9YL/Zf/XKZ6T1ZQ5pr5bz+J6ePJT9B0XI4rVW76CxsWSw
 74uyUAj3UqkpTLVh92VxrVMvA8XvUwhZZwEM1BESKHTKr6QrCaY9llkDKLwbX7FGcmRqOt6k5b8
 RxObTF6AI8qellWSny4Q//184/yxkugnWfANScA349wqb0SMSR4CtiPcvUgbLxUUO/Z57iTCLg5
 4wpijdOF0feg==
X-Received: by 2002:a05:600c:5394:b0:4a1:f377:5c68 with SMTP id
 5b1f17b1804b1-4bd9e0eec62mr33284025e9.34.1797510519404; 
 Thu, 17 Dec 2026 04:28:39 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:39 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
	u-boot@lists.u-boot-project.org
Subject: [PATCH v4 11/15] efi_loader: check the relocation table against the
 image size
Date: Thu, 17 Dec 2026 14:27:06 +0200
Message-ID: <20261217122750.2860410-12-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ana Bobillo <anabobillo3@gmail.com>

efi_loader_relocate() checks each relocation block and entry against the
end of the relocation table and each target against the image size, but
the table itself is taken from the base relocation data directory as it
is: its address and size are not checked against the image, so the
blocks are read from wherever they point, up to 4 GiB past the image.
The directory is also read when NumberOfRvaAndSizes says the image has
none, in which case its bytes belong to the section table.

Use the base relocation directory only if the image has one, and reject
a relocation table that does not lie within the image, as EDK2's
PeCoffLoaderRelocateImage() does.

This runs before the image is rejected when Secure Boot fails to verify
it.

Fixes: cb149c66342c ("efi_loader: Add PE image loader")
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
---
 lib/efi_loader/efi_image_loader.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 414b90ac74aa..eb6cc3d4e3e5 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -118,9 +118,17 @@ static efi_status_t efi_loader_relocate(const IMAGE_BASE_RELOCATION *rel,
 					unsigned long virt_size)
 {
 	unsigned long delta = (unsigned long)efi_reloc - pref_address;
+	unsigned long rel_off = (const char *)rel - (const char *)efi_reloc;
 	const IMAGE_BASE_RELOCATION *end;
 	int i;
 
+	/* The relocation table must lie within the image */
+	if (rel_size &&
+	    (rel_off > virt_size || rel_size > virt_size - rel_off)) {
+		log_debug("Relocation table exceeds image size\n");
+		return EFI_LOAD_ERROR;
+	}
+
 	if (delta == 0)
 		return EFI_SUCCESS;
 
@@ -1118,7 +1126,8 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			goto err;
 		}
 		handle->entry = efi_reloc + opt->AddressOfEntryPoint;
-		rel_size = opt->DataDirectory[rel_idx].Size;
+		rel_size = opt->NumberOfRvaAndSizes > rel_idx ?
+			   opt->DataDirectory[rel_idx].Size : 0;
 		rel = efi_reloc + opt->DataDirectory[rel_idx].VirtualAddress;
 	} else if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR32_MAGIC) {
 		IMAGE_OPTIONAL_HEADER32 *opt = &nt->OptionalHeader;
@@ -1134,7 +1143,8 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			goto err;
 		}
 		handle->entry = efi_reloc + opt->AddressOfEntryPoint;
-		rel_size = opt->DataDirectory[rel_idx].Size;
+		rel_size = opt->NumberOfRvaAndSizes > rel_idx ?
+			   opt->DataDirectory[rel_idx].Size : 0;
 		rel = efi_reloc + opt->DataDirectory[rel_idx].VirtualAddress;
 	} else {
 		EFI_PRINT("Invalid optional header magic %x\n",
-- 
2.53.0

