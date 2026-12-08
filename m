Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBDB606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tw+9CDCX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTol87ZI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9745140A88;
	Wed,  9 Dec 2026 02:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LWy6nLdDkhqg; Wed,  9 Dec 2026 02:18:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E256B40A6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782685;
	b=qK2CapLvaEhLe1BxibknxPePN+oqHJf6ffAcQvNMnrR87GTHHeejFG/Y20hwe/cO/cwO
	 0APM3gL8eIHljAyzPb6gosjykOV1F8qyoRVAga38mqhykelQXRM8iLJVQYrydyZk26WDh
	 n2L57ySrTi/HmJjHZgTi1BCjuOe6wANxzjWReSIXUKDXMYr/ozWrSfSursuXVVGJBa8B3
	 /E4MlpyKO2vkuNyiXrMy4LALLtX2pfaRQk0vteXdtE26PpaE9cNiNTD7plp4gSD0CnQWG
	 yvy8puxZFimWv3YyBJru+y0MaDm9YjV4TD0jF4sd00nuYk9wbZ8x4s791AOzlLlzshA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hMoxvNJ5UIN1NiQlJ2QtUHT+0pA13qf24FlzcHUOPd8=;
	b=ZjpPQlq+5J4DVGPYxhYx+QXwhdJNrvDH1OpTUPHp2RPQj7GmnTFxZsVUTR7ciBNRE6pH
	 T89xY/d7OwMffXn4BTPgBckTOjYmSQlraKaXPk1s4H9PH0t55mCkmJpsxFgievNwTsByR
	 LzHT8uAPyuxhWa/caTwMtl/DD5EYwQr1zM5ySoHSo+o4e/iWATK8rcLsPzhQcsnTa9xtV
	 eNqLLKRpQcxyn6FC5P9a47n0bv8tyUsHbQUeM/UODYO/A069ErsxwuHqBlo3nUIh195al
	 UluuoZsZkd3VqZ2swfkkRLP+yWz8t49zHqY7KeamJOYyCUlfrb1/66vb2RSaX4CLUpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782685;
	bh=hMoxvNJ5UIN1NiQlJ2QtUHT+0pA13qf24FlzcHUOPd8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Tw+9CDCXh8OGEFzWKY1EthHktjEuK2ijwdIyhIRcAlcYu3Sba3xklroCOC+BcAmPf
	 LNAJEmeor3a8QmPu/c2ls9xHHnDS4Yb/4ru+CMzm4HccQR9eZbf/E4BGDbDUjX7cBr
	 ftCVhovuTUTqaw861yOGQA4doSF4vdUctN2ZRV/HfoAfSA45E2Yg0gtgCcR9eu4I04
	 DxXz8ah2jRxGvGHMzTKT1ld37n5cQTtYipiw9GF0uFHoWmhqrA3+Kj+wSbJv4ayj2U
	 f9gH4XZuCjQKF4Gsay0fth6sqr8NY7VA5ax3Dj+LzeSLDcbimLKhXvhQwkOVZfBsiP
	 2ukklGnzgyBeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E256B40A6F;
	Wed,  9 Dec 2026 02:18:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CD651BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6148960ABA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sro3hOG1ubws for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:36:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 88C4560A8D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f35; helo=mail-qv1-xf35.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JTol87ZI
Received: from mail-qv1-xf35.google.com (mail-qv1-xf35.google.com
 [IPv6:2607:f8b0:4864:20::f35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 88C4560A8D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:28 +0000 (UTC)
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-921d97dcfddso3735496d6.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796769387; x=1797374187;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hMoxvNJ5UIN1NiQlJ2QtUHT+0pA13qf24FlzcHUOPd8=;
 b=JTol87ZIatp9AUmpi4BlkrZ7eC5wt3Bp/7HLh5sHqgrWalHfIqt7vEfdQV0045p70c
 j4DuORZ8yqhoquuIR2wVv9YGkTxELM5Ls6HeNh4ci4RTySJyG3MDiu9ilJ9/QwKZSYos
 RYVul20MJI3f+kUdi/r8kkxlsPS0HHYrr0cL3m48+Q7M9+dCNdzWDqkiyAOkImnGGZcY
 viZx9JQ2BKH4DGdH1tg9Ks1alQ3b+Sl+uA9LBXgwoyTLy2rAdlZ1oYYnfvSNuNK9Bybd
 cPL6B+8Czaeugde7WzH5EJslPuLZ6CPoJeTKbf4boxx1FBc129UjPcHsLsy8IMsvvBv1
 pCNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769387; x=1797374187;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMoxvNJ5UIN1NiQlJ2QtUHT+0pA13qf24FlzcHUOPd8=;
 b=Sw/WQGvU/gxvqSNW96zGEDPj2Gvc9et5SVnuiMg9xKIetYOBSmDkG+w88Nbj+2I/ms
 ZotElzqyogaODFyKSW/hdGqiR8OinmX7fhlB/OfjsFRVLJkteKmEOiRSkldGol6EHjWN
 InszRJ5E0EZsVpIeO5FZi+EkNHNnXu6Rx4z6+b0hlQqdZsDEwxoMv4F0vq0Stp4ANV1F
 Lgtl4vFXs6M5Gekt9lCNlhMhSqrTPVsVoecqMQkklCb3gzKz+Unjay5J9CRUkW/nhEdB
 Gd+nCdG+CgmxC364oGna+mE5l0dXs1IagnsuvvMPaQiNDNDbQ1TLF2I8agl0AvxlLE54
 Z+WQ==
X-Gm-Message-State: AB4q+uEoc5uzWgneKAQ/JsoFNHISvBUSMYcHF90VRVToxYzXdmgxaiu/
 R2borGXFUoFIf/VLmNvDAYpap7w+OUADMwQYkGn16G9UP/9say2NGB+e4QUU903R
X-Gm-Gg: AZFdTZd8HSb5vP0KFIh/EF7Thy5qcaMcl6moY6EH4ftf6PqFCEqKQsWAOOHUfjYP4Da
 KNlsDe9Zhmmcq/IPo2TCFSSK9Pl6ig5TU+ugys311xDTciLZ/wJgRBiUMkValhGWy/bLREanWpY
 ik8/Vcj2QtQoXH0nPqv8B6BmCt+SckfD391Wj1hUOMf79jfo3wOyz4eClfXoLFalRnQ4iIysH1x
 LmOhg37KgJGC/4QHhC0S1D2XWPlXwTRyWEgLwKkP0bsTJmW3iyUm5VADXQO0II+zVw2oGp6vuuM
 hUXWbFJsVZ4tsff1RBEngjWE75Pi4hGFVy++MG51MqfLOiQUeuaAXEDXwbqfos9F+yysxu8fHmh
 ydp/jAK6vYP3UGrQbPJZEHWVGhtSXvkOf+cH1zZlOlXI8q88gItdeiKfPZDAfLkpBvsLIwqlHJs
 0fDVnti9sWcM7k5ks7EU8pNkNpqw3WyyEIWmn1xk0LfHM083Y91Rzg7h0b1zWecQC5kW11jNjtZ
 pNv9b8vcs/28sGigP9YDK1daEUVlIH7PaOSOGM8DotAfK/mBwLc1haAL04yeoBZjPs+l7XaX0LQ
 GO//kEpLBLNuNFLzM6tdsWmNUhXD2+EjyvLK2FWRphT4zCvsJo5yq8PnTSviL3yB/sjYzY8g04E
 sGTEF81CEYHERRP1Ky6FTdjzv8hua12XcUE/5h0Xxfp/UPsygI8b3Dj17pVdopvwahdyREdgqQL
 CwcnvLwGyc79OWSI016J4hSY5u2yKd+hD5nQDB
X-Received: by 2002:a05:6214:5b03:b0:921:23e5:37ed with SMTP id
 6a1803df08f44-923c36e5fa3mr9256396d6.56.1796769387166; 
 Tue, 08 Dec 2026 14:36:27 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3028656sm5164746d6.4.2026.12.08.14.36.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:36:26 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com,
	dolphine1209@gmail.com
Subject: [PATCH] cmd: blk: parse 64-bit block addresses
Date: Tue,  8 Dec 2026 17:35:46 -0500
Message-ID: <20261208223546.964284-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic block commands parse the starting LBA with hextoul().
On 32-bit builds with CONFIG_SYS_64BIT_LBA enabled, this truncates
addresses above 0xffffffff before they are assigned to lbaint_t.
Read, write and erase can then operate on the wrong blocks.

Use hextoull() to parse the starting LBA for all three operations.

Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---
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

