Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF63E606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xP6XqNoF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CD86811D3;
	Wed,  9 Dec 2026 02:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mi37MmPU4Amd; Wed,  9 Dec 2026 02:17:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2A2E81121
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782674;
	b=hB+NrOhvyfAKwaaXVzOPU19o+BX7IvmYNFWvvfq1Wh4eyCUZyg4P+QIYt1/li/beYFfd
	 49txtXVyljs87K8E4ppchE4MJwXvA0IjU0fXm0FyG8BwBSU0sqYV9UEsHOpyGoFkqxp6e
	 Pe+nwNnbH4t/8FvZnKr8EoMi63LParDgHgqApcTjzWdHn81rdKmNoyyDQnZnmSRFNQ6Oe
	 /H9RhZWKnN44PAncIjbQD2ZfdYTkPN3CUrsYzKXN5JWOIdGrRKjkhRvfAXWRL0RmWkME1
	 MNAotuVcAiAeSJLlNOs7YzD1UJNfVGPX3rbbaRl3SVQWVvLyzUdlGwMni/p51uaThNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tgM7NDnXWnklfAv8iDEzJYyyTray74nU/wttGz6jHyo=;
	b=pZAFr73x1GJEyZlHKoEa6euv65wq9W9Eqe3W5eacfRgwWlTBZw+ngjQF9POAugNLbDDy
	 dom9yB/OF8OBkDIs5QigXdt9ARG4wJfK/6ESHtmvHjjBAvyukBhcTnq/3nzOcb2bpfq53
	 zx1WMpv2You9mLUXNXlBNX3hqStH/gQs/Q6w3dbXEQ2ftb+4o0bwtbpqZEEInbGI0VLx/
	 l0eiYjwa1TaS21U+TqbpbPGcVfwXnuDrvHPgsq6Ked0o5PdaEswFs1cqiTUVvNmtSX5sR
	 j3SGCt0DBxlHqn9Sj8vJEobjPDIcOmQA4qnTEZj4uOkS5rBYp/FpMQTHtXJVJjnKfIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782674;
	bh=tgM7NDnXWnklfAv8iDEzJYyyTray74nU/wttGz6jHyo=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xP6XqNoFVcLgjsaRRggs4FJ0Ko9ZszrzK6ScJh80UcAbdlQNuED8K7FjOCBAhu+7d
	 Ugt5sj/0mAShq9mF6MbCia1Mtd+Kiau8aTCY1/L7OqlOcEsZBzPZtfdX0x2gvd7Va0
	 seGxDrJV5BH5AYDciaTrLSKrXBhhvgpNAy3q0146ZK3CEG4jkgN9F5OnOIDL62adip
	 3SUNP6uGhGi5ym4rQjRmdb7p8faZOqf1WhVvwSUzcBemmDC/oXlyN8rdktV0itteul
	 jazzkosFG2YnxwjY0TjhLmKMAYen9MlhMsp37kRPjmOv08kC48IxNOnvuBiu57EU4/
	 A3zscVrw+vWpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2A2E81121;
	Wed,  9 Dec 2026 02:17:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B8101BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:22:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 70F1E402DE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UW9sAe-H23w6 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:22:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 835FB4007E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=74.125.82.41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=74.125.82.41;
 helo=mail-dl1-f41.google.com; envelope-from=emacsray@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=maskray.me
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 835FB4007E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:22:43 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so102110c88.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 10:22:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754162; x=1797358962;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tgM7NDnXWnklfAv8iDEzJYyyTray74nU/wttGz6jHyo=;
 b=y3KDDbq2tzIuaXZkVrd1odAYqC+r12s+ifbZMbk0118EbxlDgEVIRHdX69tklHppE4
 yymjq0DKeKbsIHdRfCcqvlcDGP199rNaFkWYi4vuj5a8B9ashKxsIWqRo1g5MYnj6P2B
 sua238+maByPWVIH2eRMntbPJ2TVGhaFmq+CtzBbxpilxo1PHSk1pLBNmoXYMeO9sHR1
 UbBNs/YirW3Up2aqdnGZYVq5xHV+HKQiIv4LwPJ+6QoIZqsllv75yvHkD64a0TZHxK4Z
 nDGagIgWdmRyx+4O+ESXkaTIwC4FrbLzoAj8xqwNglPvHzW3qXDX1UuPF6BOoWmFUOdQ
 I/PA==
X-Gm-Message-State: APuU4Z9HRLxhNRgdWEWRudpDHOicbLdMBqb8uEtWZtevA6qoQRArZhVY
 B29SS1opKFLgWr1QTLtg8pLUmsCTd61cSuREjPdOQSElG3EySgYlQN1IR2f0dg==
X-Gm-Gg: AZFdTZc2tnWB+jFqvIyDdlVC7DneeiDdlJbKVraXQ3i4Q2eihMyXdl+++qPV2VBdHfD
 Acj3uIdAYnRoTxWqwpipWIjJ8TyCyfk/dwfcir8Dxe8xseLJldkIypsDRerqcShNW/vfE1cnSCg
 H5DPdexVaMmP4FoPBUirkyxDJhsjkNo0TV6ViFQ2oQpjhUw4V1qAvTsCrOouKagWwlreBMP4qMF
 9sdCHr0+4gXJddM+MbQwRIilCVreH/oofs393uILPJrNPJ3rP/q5xIBZdQ8OEBcfONQ9ffXwLDD
 gt21C0ZetoMH2cr/xZABJwC2b+W3Dno+bNXaCzPAkdDIfrqxyPDCMvMDkmXo/c/zFpcrBtO9Nno
 /GEkYpqnnIfL1CeVrsVbu7OKigPaUiC337N4Thsh6Kxc/m4W9NSbBXzKto3PuTjNhDzRflt1czN
 pM+gdjdmJ1/toEF5UjVtdfMDqP6UW9sMfczALs6gNELYec5eixmQSeDctwf3L+lTlmsWaPxEXEj
 lxwagDVzmx+I5zHhVrAzSreTc1mWOqy2v/9Da4hiAJiu7mE04iEqkspYXH7MLckL761uz0YmCjh
 Ru5hX/Pzqof5STgC0PvMemgVZdYjzPibu5XQdMZq0SGhkjfI+8jB06esGjNgXaTI+88=
X-Received: by 2002:a05:7022:ea43:b0:14a:8cff:fbb8 with SMTP id
 a92af1059eb24-1b5fe86a1f3mr4127c88.28.1796754162074; 
 Tue, 08 Dec 2026 10:22:42 -0800 (PST)
Received: from localhost ([2601:647:4100:10b4::3c9])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe6ad149sm95094c88.14.2026.12.08.10.22.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:22:41 -0800 (PST)
From: Fangrui Song <i@maskray.me>
Date: Tue, 08 Dec 2026 10:22:29 -0800
Subject: [PATCH] arm64: Use an OVERLAY command for .rela.dyn and .bss
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-lld-overlay-v1-1-ca4541b74ea4@maskray.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpJyLiKmLR6mCkQVoaIu6uW
 L7F/xcE8kwB6uwCT5EDL3OCyjPoRj0PJNgmA0osFcpKOGfFEsk7fQq0BRqURiuJkIrVU8/Hd2v
 a32E3E3Xbu4D7fgC2Kd3LbwAAAA==
X-Change-ID: 20261208-lld-overlay-2d42b20ba102
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Smith <peter.smith@arm.com>, Fangrui Song <i@maskray.me>
X-Mailer: b4 0.15.2
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

.bss shares memory with .rela.dyn. The script expresses this with the
(OVERLAY) section type, which makes .bss non-allocatable. GNU ld still
assigns it the address ADDR(.rela.dyn), but ld.lld gives non-allocatable
sections address 0, so __bss_start is 0 and U-Boot linked with ld.lld
does not boot.

Describe the sharing with an OVERLAY command instead. Both sections
stay allocatable and start at the same address. Define _end inside
.rela.dyn, since . after the OVERLAY is past the larger of the two.

With GNU ld, u-boot.bin for qemu_arm64 is unchanged, with and without
CONFIG_MMU_PGPROT. With ld.lld, qemu_arm64 now boots.

LLM-aided

Signed-off-by: Fangrui Song <i@maskray.me>
---
The ld.lld behavior was discussed at
https://github.com/llvm/llvm-project/issues/202266

ld.lld supports symbol assignments in OVERLAY output sections since
LLVM 23 [1]. With LLVM 23, a board whose .bss is larger than .rela.dyn
also needs --hash-style=gnu, because ld.lld may place the orphan .hash
inside the OVERLAY; LLVM 24 fixes that [2]. An older ld.lld now fails
at link time instead of producing an image that does not boot.

[1] https://github.com/llvm/llvm-project/pull/203524
[2] https://github.com/llvm/llvm-project/pull/250072
---
 arch/arm/cpu/armv8/u-boot.lds | 37 +++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/arch/arm/cpu/armv8/u-boot.lds b/arch/arm/cpu/armv8/u-boot.lds
index 231ab28b..bc6e93f4 100644
--- a/arch/arm/cpu/armv8/u-boot.lds
+++ b/arch/arm/cpu/armv8/u-boot.lds
@@ -142,27 +142,32 @@ SECTIONS
 	. = ALIGN(8);
 	__image_copy_end = .;
 
-	.rela.dyn ALIGN(8) : {
-		__rel_dyn_start = .;
-		*(.rela*)
-		__rel_dyn_end = .;
-		. = ALIGN(8);
-	}
-
-	_end = .;
-
 	/*
+	 * These sections occupy the same memory, but their lifetimes do
+	 * not overlap: U-Boot initializes .bss only after applying dynamic
+	 * relocations and therefore after it doesn't need .rela.dyn any more.
+	 *
 	 * arch/arm/lib/crt0_64.S assumes __bss_start - __bss_end % 8 == 0
 	 */
-	.bss ADDR(.rela.dyn) (OVERLAY) : {
-		__bss_start = .;
-		*(.bss*)
-		. = ALIGN(8);
-		__bss_end = .;
+	OVERLAY ALIGN(8) : {
+		.rela.dyn {
+			__rel_dyn_start = .;
+			*(.rela*)
+			__rel_dyn_end = .;
+			. = ALIGN(8);
+			/* _end is the image end, which excludes .bss */
+			_end = .;
+		}
+		.bss {
+			__bss_start = .;
+			*(.bss*)
+			. = ALIGN(8);
+			__bss_end = .;
 #ifdef CONFIG_MMU_PGPROT
-		. = ALIGN(CONSTANT(COMMONPAGESIZE));
+			. = ALIGN(CONSTANT(COMMONPAGESIZE));
 #endif
-		__end_data = .;
+			__end_data = .;
+		}
 	}
 
 	/DISCARD/ : { *(.dynsym) }

---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261208-lld-overlay-2d42b20ba102

Best regards,
--  
Fangrui Song <i@maskray.me>

