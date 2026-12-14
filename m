Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118B8606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 03:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PFyw7aN+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SR3rGRVk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA13A40A8F;
	Mon, 14 Dec 2026 03:51:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pcPWlLreWx-F; Mon, 14 Dec 2026 03:51:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D992D4074C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797220275;
	b=ILsvHsTG/3fKUTVaT76rRLQnpRgRvNlyh3lf0iNNm9zuEC3UAKdukJSvzWyAPZQFqwhh
	 o5GJJgSziy/b8Vvu2Onjjx2/MHylOsewZrN+GTaqp5hKOd6b6J+3LgPXyudit58JeUcXB
	 bzCGrZ52KhHWMYK0UTXaHB5W+8GTUSE3p3vfE7qKlZQLwWSAnCZi6X4uteMF2aj1Q+WeX
	 n6YFV09FHeiLDvDXvKZOMNgWYfJ8i2svGUhKyhGwmguXWXM1zQ+GtETz9NByQW4lTdmyp
	 GI47GnqgFQ5upk+YdJkEQCfCQSSUTWffSCXiSl8fRRQzOG7ysOmZIHQ/i9MdB07CyFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KEFOadVWV/aXx5EDHAe7bI/OAC85jmq4Cbib8746eKA=;
	b=MoqoExDjR6jDAb8lj7LB8q0p6XjsJ2qe1TLD6spCFKyrNCBFVpLLwoSYw6SDyCrg0AYV
	 7nL0+g58G+ulJlnaFcp+XYdphQfkAi3xNcImofnzy2aJqyNvah+itvWk0Jv6FHjATd8tB
	 S+to/jQhzEe6B0busKV4ucrdF4YtnWJbAPsyld6/i5/8Vf26iGxzpUzW2+l4u1WdSFscI
	 5z8SsiuwLJdSrbPJnLk0EHTZsaINZKJJF+vbRKQGQmMB3tflAe2wrmcxNxee5O5iI2rzx
	 +L1EeenXQDeQhv0hgjVQEHm2beEv2srmPd8WuYqN9WCxySuzcnteULjZEMkfzFJSr/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SR3rGRVk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797220275;
	bh=KEFOadVWV/aXx5EDHAe7bI/OAC85jmq4Cbib8746eKA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PFyw7aN+hy0r5um0qSBdRUyNoqmtZ1FKT1T9Lr2/icdQzTZDKdjoxC6ml+A5t9Bms
	 rlDMrkUI5UybfcsLpBTQjH+MMIaUrmUlzT5B0PFcB8fWHafx7XBWZBC0PoJBFCmj0O
	 GFAb9R2XH4YH1aWOTA281GiTpXN10bOrm6zlZIEk1+skyc9yZ3ZxTn6FEwFyxjLMx6
	 cP/ulo+mSFBQkbJ7JP8MCP0JtI9XlZ20kqYydmbxiBz/TNFnBeAWxb/j6ch1HiBNFi
	 3XAi01ZgXTGCAnQjGVWq+FskJbgnRXk4GGnDODHEKCinw5QWrWRXDRO1XCf+Lv6lmj
	 gG9bSAbf+ILoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D992D4074C;
	Mon, 14 Dec 2026 03:51:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 39EC3372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:51:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2B9E84074C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ofc0_gMSTGJc for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 03:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 12C8F40748
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f29; helo=mail-qv1-xf29.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SR3rGRVk
Received: from mail-qv1-xf29.google.com (mail-qv1-xf29.google.com
 [IPv6:2607:f8b0:4864:20::f29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 12C8F40748
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:51:12 +0000 (UTC)
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-921df8ee95bso31461316d6.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 19:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797220272; x=1797825072;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KEFOadVWV/aXx5EDHAe7bI/OAC85jmq4Cbib8746eKA=;
 b=SR3rGRVk44218hSHYpCintMvo1AzWmMCCYQevt7BymlRbDlcGvQZ64xjBgDfN3nHQ/
 astik2KsigEe07QbhIWMb2FRlN4TW6Of83F+vb/Zr9yPoKzQRhEXthnQO3Pq51qozMQQ
 De+FXAPio3i+nSd4tTAnJIrufJp+0FO7GHSBANuKYHsymHcyCQ05wrAOnRb9tAGZtAVY
 EwgrmVELVifpPQ9TftF9xWYbp0GgknDv1yBTFW7AY8EK4b2AeQcLO4tXVEcweFulUbLT
 2F+EapAqLAjqJFH1V7mlkabpFsvIAf3bwX54ljxGXdBe+ghTGsDg9JdwRkq/PhJDwe5W
 gVOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797220272; x=1797825072;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KEFOadVWV/aXx5EDHAe7bI/OAC85jmq4Cbib8746eKA=;
 b=EmoUC3VXmL+xUudEpASBk/KkDFNTBp8xYtXBI8OffJd8FYJltoRkvDSuIzQ+V2RfW9
 ZdkyGrQeaN/PaNhniOgoCZdgk9AatCI0x+PKJZkrZlPycEfA6BpvSDMkmwCApNYDZxXo
 lfIaDTU7RUk2++kRZDX9PlHz9o0zmqdA/GFKglFFOT6/vVpbAnLL9C2qIpqQynM/nl9P
 C0/1z3EaitLo0H6u/XjxelvyiCLYiY4wbhGGVfycmw0IMQnhwkIAbFwGzfHsyGbxNxlV
 uKnGEFMkb58yEM7bAn4tbLWEFafB8oxFK1s5u+CeazW3jSSTFzWFzDJXtLaw3lgjfYb2
 A7og==
X-Gm-Message-State: AB4q+uFQdMWltUd1qcR3LT4hTnIGsHSQoh/Nnnrnqj4JzLxDpznoCyjM
 cdFJu1f02JxQcrS7UdbgsR/E7cLhZbkW7r6WdEvqYm/SA3XdQImGG2cAjhYpZtsl
X-Gm-Gg: AZFdTZckJKoxmIothmALOqv1jFxayZK4gwKLsGTuZfvPygLkRM2mgSvIXE0yTan11tO
 FplvgwSSVbawulEMUoADZS39L3OlRQNtLLS8SJyRX/bpzMsfg/776xJhK5oYCyd1MJAI8BeCtpI
 /eWV0C8QdjITiCnEFFmDHyJBis5kRIDOzRQmQe7fLDG97TOOzl4t2f11o5S1JJfzFncNbG4/ZTf
 l9vNs6TbwkOTvKvPXrWUS25XhS2fJLirkDmRZyTdgRxK15P4A1sR/2+M6yEajUM2kfb561n6DtR
 apbEa5osFJvrQyktaAe2BuBSzZMordMdMiZAmKzywpatB3jcm7MoLgXT+2VDVPVFsoqmIzRR4po
 QE2IEyuLTgAzqInJBO15K/q8NfWoaLxk2uHmhyGsx6ucysF9JmULLHSrTdSsz20HVYLQnDCxR4X
 sXuX+z6TxZMnzOltWJYVfMhdtefhBZ2t/r9uozOgWzpbuJnETEw3fvCU7OCf9bT9lsjPw9+dAt6
 4sO3+Wrsd4v8nTehT3STY3htCLiTEN/vEg1YjpRMpGj+dF0yL3zunPL/6BXzA39CWIHYZXEb3Ct
 8td8VbJ4LCCr0ipopYCAc3q5W9D1D9ujwPhLY8M5TgdKKxVvs0ujuYH96kjYoDfJm4lm7UgwLPU
 clvVaXOOIi2X7c7wFXaEvylonoYDV4rFuOSex+Xe55/ps9cr5oEngYoZZC1tyZb1RjNvF24jULz
 +zjhLA4rd+9jgrEu/Wvv9VStm14s3e1jBVNaKSS1msrafmIp3aOzpj9EcqZw==
X-Received: by 2002:ad4:5e85:0:b0:921:346e:3b56 with SMTP id
 6a1803df08f44-923fc1b4e46mr102903096d6.21.1797220271610; 
 Sun, 13 Dec 2026 19:51:11 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407cae267sm26302786d6.45.2026.12.13.19.51.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 19:51:11 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com,
	quic_varada@quicinc.com
Subject: [PATCH v2] cmd: blk: fix silent LBA truncation on 32-bit platforms
Date: Sun, 13 Dec 2026 22:50:58 -0500
Message-ID: <20261214035058.343102-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic block commands use hextoul() to parse the starting
LBA. On 32-bit platforms, this silently truncates LBAs above
0xffffffff even when CONFIG_SYS_64BIT_LBA is enabled.

An operation can therefore report success at the wrong address.
Reads may return incorrect data, and writes or erases may corrupt
unrelated blocks.

Use hextoull() for read, write and erase to preserve the full
64-bit LBA regardless of the native word size. This leaves the
existing behavior unchanged on 64-bit platforms, where unsigned
long is already 64 bits wide.

With 512-byte logical sectors, the 32-bit LBA boundary is 2 TiB.
End-to-end 64-bit LBA support requires preserving the full address
throughout the I/O path. Fixing command-level truncation is
necessary independently of any remaining limitations in partition
handling or underlying block drivers.

Tested USB reads on a Seagate GoFlex Home (32-bit ARM) with an 8 TB
disk. Both builds included separate USB changes for large disks.
Before the fix, a read of LBA 0x100000000 succeeded at block 0.
With the fix, the command reported block 4294967296 and the CRC32
of the data changed from 855d0f7c to 7fd03f30. The CRC32 for LBA 0
remained 855d0f7c.

Fixes: 4395f6673901 ("dm: blk: Add a generic function for block device commands")
Fixes: 6a5177a58cd4 ("dm: blk: Add 'erase' generic block device commands")
Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---

Changes in v2:
- Clarify that this is a correctness fix rather than a feature
  enhancement.
- Document the risk of unintended block operations and data corruption.
- Add USB read results at the 2 TiB boundary on 32-bit ARM.
- Add Fixes tags identifying the original defective implementations.
- Clarify the scope within end-to-end 64-bit LBA support.
- No functional changes from v1.

This revision supersedes v1:
https://patchwork.ozlabs.org/project/uboot/patch/20261208223546.964284-1-dolphine1209@gmail.com/

 cmd/blk_common.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/cmd/blk_common.c b/cmd/blk_common.c
index 56529702a47..498011dea0a 100644
--- a/cmd/blk_common.c
+++ b/cmd/blk_common.c
@@ -65,7 +65,7 @@ int blk_common_cmd(int argc, char *const argv[], enum uclass_id uclass_id,
 	default: /* at least 4 args */
 		if (strcmp(argv[1], "read") == 0) {
 			phys_addr_t paddr = hextoul(argv[2], NULL);
-			lbaint_t blk = hextoul(argv[3], NULL);
+			lbaint_t blk = hextoull(argv[3], NULL);
 			ulong cnt = hextoul(argv[4], NULL);
 			struct blk_desc *desc;
 			void *vaddr;
@@ -87,7 +87,7 @@ int blk_common_cmd(int argc, char *const argv[], enum uclass_id uclass_id,
 			return n == cnt ? CMD_RET_SUCCESS : CMD_RET_FAILURE;
 		} else if (strcmp(argv[1], "write") == 0) {
 			phys_addr_t paddr = hextoul(argv[2], NULL);
-			lbaint_t blk = hextoul(argv[3], NULL);
+			lbaint_t blk = hextoull(argv[3], NULL);
 			ulong cnt = hextoul(argv[4], NULL);
 			struct blk_desc *desc;
 			void *vaddr;
@@ -108,7 +108,7 @@ int blk_common_cmd(int argc, char *const argv[], enum uclass_id uclass_id,
 			       n == cnt ? "OK" : "ERROR");
 			return n == cnt ? CMD_RET_SUCCESS : CMD_RET_FAILURE;
 		} else if (strcmp(argv[1], "erase") == 0) {
-			lbaint_t blk = hextoul(argv[2], NULL);
+			lbaint_t blk = hextoull(argv[2], NULL);
 			ulong cnt = hextoul(argv[3], NULL);
 			struct blk_desc *desc;
 			ulong n;
-- 
2.53.0

