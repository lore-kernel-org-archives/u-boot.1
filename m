Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8F7606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 16:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l1ad/iwW;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YRv4mWxb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E70C60660;
	Sun, 13 Dec 2026 16:44:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z_gzXFALbXtm; Sun, 13 Dec 2026 16:44:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1997F605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797180251;
	b=pk4KsnorRPCa/BYJcLkmmQ+v9U38/FGXNgMuSIssL6BFuYtXgKvj7mhZvm7BEwV8SEz+
	 7zIN8LDkf1JFLOYO7GVB8+Ij+eVNPcTpxWjp6sD4MUb1oec21mAS9EhHhJlxX1G/LGlqT
	 hziGsXp6OT74Hc8ZDc+kjXa5/b7XZnAOBzdJBP5aRTe7WEBPA36YOgpfwdYuV900njd5X
	 GETJs+Qqk3KJ2RTe69latt1rc+qa/azLK4nPW4/cQwsv2/LwfugYc7lkdBoXoMb2Lg+KJ
	 k85YDHbHuC/kmfihOJdAAwaYetkg48SQSRB1BK/cILUykjnP7Qy8W2HVRSTialQ3sNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=C2u4hLgqE3s8ve1XnS67AgNrLgU2AdUZu+DgJEurDLk=;
	b=VAGnJIgA4hWcs+0yGMqRy43eZ0Agh4hb4FncijIDvBKhGd3dMgfukHJQ7zzPtaus7lpp
	 3ai4eo5Ti9vID92Q2PhORNB7O2sxXEIqHfFnlu3s7mBdF6qStKTt8TfZ72A+IQ2OKiA+a
	 +jRzQgLyz2zyb7dxgZewvCBVBu3QZSdnshm3OXszY0uO7A3N6eY3PQTq3plNAgMUNM5Ae
	 N/06bOSw119VXlHQsaTKJ1DRtsfBlYw8wpZN/A3XFdT47lG7unqB/rz1jESAVf4eKF0Yt
	 mAbZwoZehTQ6ggfOF2KFuQWyES0gemANnAHNq+HBA3pce2TLhpFiUVs6nm6OF/L1Inw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797180251;
	bh=C2u4hLgqE3s8ve1XnS67AgNrLgU2AdUZu+DgJEurDLk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=l1ad/iwWZ8D3UnYqdm7JR2dphb12iN6og+7v0WGHZ/FG83GGPIwQEN1hd1/l1xhW9
	 /B/xYtPHymTTUvFeewahhh5O1KuyuLJrWygc6sPmXe5XIpBJIcLnlI/3XZuyicpMpi
	 Ui7p+wDcHp4jO3LhaUYM6u++mxeM99bLXmPgvu461JcsFfALfMQLru8mk0N8zcRUBs
	 MnRE8NJHW8wrE1nTqII/7Kb/2T4G1KU8x9yIPw8KNDjWduC1b+f62MwM5bcHJb8Xka
	 DM5r9apyzk9Vz1+8vtSt3jN5e6uWYz0DgO2zhqiBuunUExeYzc5+WPQRtn7wUyYE0y
	 otyUPijhzOFVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1997F605F4;
	Sun, 13 Dec 2026 16:44:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E5A03F3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:44:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C926D405C0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:44:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bHRf5fNqo8Iy for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 16:44:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B7D14059C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=YRv4mWxb
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6B7D14059C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:44:07 +0000 (UTC)
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 0181F3F2D2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797180245;
 bh=C2u4hLgqE3s8ve1XnS67AgNrLgU2AdUZu+DgJEurDLk=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=YRv4mWxbfvjQNblV+0oFvvNSWW0SxMIC1Rr/PDSlIG8P6wnf1DRDFgcu0/UjfooJ1
 aULGQAkkC/OuikxwYTobXzsxgmfceYNltONEDdO3ORkyoOKQ4V5hnwtOVApc6IC20C
 EhZ68bu1X985SLIwfsWX370i3bEiL0+FOBMQZUHt/nuKGCfj1KO48XusObv/DvWVCV
 wjwc9miqQ0//H42l0PZDh6KUrrusBHcy4ChZ6maLaSECePApU9lUau18t5w/TOkOpc
 PQFLK7Qq9iVsUTbpgoMEZv08+ossKm1FBfWz+J7ejKCSNV0tTzzXyvzWqv5QuQImyt
 2zdsRma7EGeRuCUL5NhpFZVaNyUzMishuf/2P/P6NYuC+dkhI1JsDnjaOy5USvsg3T
 Xzsc12Z9kwDPjZu3WeaEsP5pCpCYf/HrwHFrkVbWJjsEfQmzxvG6R0l3WOJyxrgfC8
 Pv0SP3VYOGNXbOPRZxWZw3RDfoTIK7aVIekzbpxb0hqWw1cdK6mMNL82znGhKUklMi
 +461jAlZei04t2+sxscAs3mM9LLPegGK8rL9pq09BqtwB9WptfUueUas8s9YtpZbcy
 7Vt3zrwkdlR7SfiFRyb4X5E0ic/QGrsiTyxKydVtGDdKo+XRUqZeHKQCWEjc6h08YS
 liMEGNNtntxhznhisCs5+GRc=
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb818d8dcfso14123475e9.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:44:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180244; x=1797785044;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C2u4hLgqE3s8ve1XnS67AgNrLgU2AdUZu+DgJEurDLk=;
 b=MJW6PI9SphAKlSPcu3asrTDkLSOKwdIb2udoif5Mj0VHjd3z94vQLQp+eU9heV0PTP
 1szFp74Oppeo6ejJDbnO+Pqn9wNDZ6pivZez25/CB2wWupsO5DmSVwCl9oVsCChZQ3kg
 uiwQ9+r7KYH67bLxpPaks35XJvW6OXUGHhN7M3MDfa6v+p1wmbWCzUIijM5r2nh+G/FG
 I2SWw0uqXqYSUU+HMiIZfYfZJPBM3i2lbjFI9A+PjxnjzSn7aXtEeu9NafI7ZmTmSpyI
 MRNPjLDt3IbCs0zpwedM5z2SR+f0veo9aF7koien4Yp3X19E5erGp2ikvS+Z+nnUOnnQ
 549g==
X-Forwarded-Encrypted: i=1;
 AL+hErHf89Fds0W97xkZcUK3cafvhOLw0Zu6hfnPQ+N+9FfiSpRFEim/EmB2R1WgeEfH84Ah1MTmtAg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9+4gqhCXoV+9shMLNy1rar9+aQZ5Z7hsb9B6nfFCiUbjH+5VCJ
 MN28KMop8CZDKqAosGRZkDBaiQWGEW69L8Vm6YjLV6F3/WC4Un+6oZXdanykMyLZ+0lpYbgDcrN
 Pww8HM0k0oIap+epx1+g8yWIYv3wpgka2l9XDBONeu1w7/tFlWlXV2GnQsLEeKlDdly+prdB50T
 cDeeOj/EAkpA==
X-Gm-Gg: AZFdTZckDtAnGF/O4BjmFRaKTC2fV9JxgkcSxVBFCPgLi3v2GbQHViaSO6NTJXzuxoj
 5Q0xzNielZlZikDq9+li8TeXlGBpiCrlKpT2xln7r8LdXgVJnjeuCCVWxc6KIMTMuPpHm+218QW
 liCqf0yciLSanY9sQrrgE8y4AQWCw8t5USECY1YXuEq+TDGJjLL+ESAYdB9r85jjRnYNPC3KNAb
 MysVjxIasPVCPq/H51+sXQcI4werU0RQhHKu4NegiHDfwmYQM5tMBQFOy/qapzzZe8Y4iQ2X0Ni
 57nVChPr1bRkdM/gBGT7sUsz/bdv7whq+Ys5EhWBFV7Pc14PvIXrXmSAsnBWHk9+toH0eYr0mRm
 oQENvpMseZiwft+s27dajlusr567PCwaO4jmj8Zu0/l5gDAWnIzWnc4QJpnGWyIC8I5rzvwjHOk
 ChY2LBgeNu02ZBZiUAjqEjdzf9s7kLQQ==
X-Received: by 2002:a05:600c:3111:b0:4bc:287e:65fc with SMTP id
 5b1f17b1804b1-4bc34d53c0fmr83164945e9.27.1797180244450; 
 Sun, 13 Dec 2026 08:44:04 -0800 (PST)
X-Received: by 2002:a05:600c:3111:b0:4bc:287e:65fc with SMTP id
 5b1f17b1804b1-4bc34d53c0fmr83164835e9.27.1797180244152; 
 Sun, 13 Dec 2026 08:44:04 -0800 (PST)
Received: from workstation5 ([2a02:908:1242:30e0:34b3:4939:d665:d4d2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm128414155e9.4.2026.12.13.08.44.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:44:03 -0800 (PST)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>,
 "Niklas C . Ekebergh" <niklasekebergh@ufl.edu>,
 u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] efi_loader: avoid out-of-bounds write in efi_load_pe()
Date: Sun, 13 Dec 2026 17:44:00 +0100
Message-ID: <20261213164400.181930-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In multiple places we don't check for overflows when calculating addresses
and pointers.

Use __builtin_add_overflow() instead of simple additions.

Reported-by: Ekebergh, Niklas C. <niklasekebergh@ufl.edu>
Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 lib/efi_loader/efi_image_loader.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index a03866c2907..38dbd0c8eed 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -949,9 +949,15 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 	/* Calculate upper virtual address boundary */
 	for (i = num_sections - 1; i >= 0; i--) {
 		IMAGE_SECTION_HEADER *sec = &sections[i];
+		unsigned long size;
 
-		virt_size = max_t(unsigned long, virt_size,
-				  sec->VirtualAddress + section_size(sec));
+		if (__builtin_add_overflow((unsigned long)sec->VirtualAddress,
+					   (unsigned long)section_size(sec),
+					   &size)) {
+			ret = EFI_LOAD_ERROR;
+			goto err;
+		}
+		virt_size = max_t(unsigned long, virt_size, size);
 	}
 
 	/* Read 32/64bit specific header bits */
@@ -1019,15 +1025,23 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 	for (i = num_sections - 1; i >= 0; i--) {
 		IMAGE_SECTION_HEADER *sec = &sections[i];
 		u32 copy_size = section_size(sec);
+		uintptr_t dest, src;
+
+		if (__builtin_add_overflow((uintptr_t)efi_reloc,
+					   (uintptr_t)sec->VirtualAddress,
+					   &dest) ||
+		    __builtin_add_overflow((uintptr_t)efi,
+					   (uintptr_t)sec->PointerToRawData,
+					   &src)) {
+			ret = EFI_LOAD_ERROR;
+			goto err;
+		}
 
 		if (copy_size > sec->SizeOfRawData) {
 			copy_size = sec->SizeOfRawData;
-			memset(efi_reloc + sec->VirtualAddress, 0,
-			       sec->Misc.VirtualSize);
+			memset((void *)dest, 0, sec->Misc.VirtualSize);
 		}
-		memcpy(efi_reloc + sec->VirtualAddress,
-		       efi + sec->PointerToRawData,
-		       copy_size);
+		memcpy((void *)dest, (void *)src, copy_size);
 	}
 
 	/* Run through relocations */
-- 
2.55.0

