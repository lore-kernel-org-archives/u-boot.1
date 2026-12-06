Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7C0606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 00:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BfAB92Gz;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=F4bJC3bP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21CF640541;
	Sun,  6 Dec 2026 00:49:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KC4CM9qozlXC; Sun,  6 Dec 2026 00:49:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65B2140517
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796518157;
	b=NABN/klTHzxSZvQCrrRUVKmVJ6wvYZBspkt6Biv5oLOf9MzQnGcpvYgQKCi9trLjwHNE
	 W/vERPr1vqSr74CzyZTO/2zhNBxe0oJ2u4uaxdYWQkXMj1xcjxjMqzhmm7lNfu9nVsaZE
	 /fQrvd5I1u1AR7ch66qNVwmxajOSN5lefADw3JqWRZQyEW8wBmPzHocoEp7YZPJO1iV8L
	 vl3m/ZZNowcBrybf284R8pZtyxK0APdKh0TPeq+tuZsp5Z6+osjbeujJYREsS90RWEhSP
	 B8XVCWKyIEKeT8os8iSgcnn0VSQ28hsAjJaZWPbmOIlImr/QLS2dep4uEZ5FAOzz7HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796518157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B92ULe2iinBQjkCEGCZ6KQHOQLlcv3PWgTwFdyRGOCw=;
	b=Uw09W9V1Qq6DjxUpg/DqxSbhSkBDjeCiJMvmnCHeOUwByyZTNYhyAraOmD0HzBbvcpAl
	 0E+YFfJRI8WBn/ppc2j64F5yjyu+y78gne5KUbaZUo+ZqQIX/Zoj9mkMgxUQNfP9ZELKY
	 GwJl9HTGMt+heUpxxbGyFViBoEc5E0pL8Q/JoU9pYsnIOH/cU6SjPbcO8f5/9NQP9+0V6
	 fpUa45oT3F08ZZsJbDqIlVwytSf9Ydhkc4U3o9XIGOrHyykE3XVFFq7FWia59ZHtfPr1W
	 btraSg6lo4UydwxC7gFFageXSK/HisnfogykhvdGhg0qJwKhbxW1IaNNf9sgZiwyhPw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=F4bJC3bP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796518157;
	bh=B92ULe2iinBQjkCEGCZ6KQHOQLlcv3PWgTwFdyRGOCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BfAB92GzsUBR4oPZWmu3zNZWsDsKYbiwpQLUypXkRjTCPr20a3hIYGsOUv8AFYLul
	 OcTc6ktqIzmpUMGxNr7kmX/koMQF3kTDzyYeXgDHP3vET8U3QbhBgl7ZcAiPDwtHHe
	 lZ2eEzcJFINXTqlAJpueMcdfjqT6tnLxkLHIFE/P4c0UsPiSBOqwnrki9eE+urx4K1
	 GFSLPXYAgfNug/4SMj4Df/OANIhLCR+cAkJIwEA862YJH6MnQbXUUmpIGzPCWbCWMM
	 AL+q07v7DLJ5jSTq/DZAr+PKcLgqvXB2u431eReba/ZHb9yDrPrwVt9TkJFOhWLV5h
	 UVUF0eeuQKMOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65B2140517;
	Sun,  6 Dec 2026 00:49:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 842902C7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8203640517
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zz2uZRVP_RPH for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 00:49:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB98A40511
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::12"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=F4bJC3bP
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB98A40511
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:15 +0000 (UTC)
Received: from localhost.localdomain (unknown [82.65.104.223])
 (Authenticated sender: vjardin@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPSA id B5A4113F86E;
 Sun,  6 Dec 2026 01:48:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796518153;
 bh=hINxfhGVJkUFoypnCn7vfa4l+w+izv9z+WHv7/5tNzs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=F4bJC3bP8u618KFRvBqWE1bm8fYCMORdgVPJbuClvVaX4Xil2OXdo+apSZ2ghBG+n
 PXHvXz6435fvnAHsJspQNjXsy1vDKYrMUximEg4686daYEGrZgHgA4X/Nv7YmMWG+/
 phq7T2dWEwPPYX6gEQUIXr0udfdRshTPdTrVPaL+GytQ0NJ+7+lnikUKsVEvh7cduZ
 r3N3cFddq4ysdD1KIRieES1m7bVq0nWhT6T0Nykee/n1S06ec1RKyh549ro8k8Igw1
 FHhSjOhNbyeM6W7OtlJm3Y+xPxGlYTxh0RfsT7WOiiLvP58SZdMJBFh2pGZaa+yGs8
 caGVrsswmHRrQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Simon Glass <sjg@chromium.org>, Denis Mukhin <dmukhin@ford.com>,
 Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, E Shattow <e@freeshell.de>,
 Vincent Jardin <vjardin@free.fr>,
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 1/4] dts/upstream: mips: no repeat of the dtbs rule of
 scripts/Makefile.dts
Date: Sun,  6 Dec 2026 01:48:16 +0100
Message-ID: <20261206004826.2156344-2-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206004826.2156344-1-vjardin@free.fr>
References: <20261206004826.2156344-1-vjardin@free.fr>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dts/upstream/src/mips/Makefile includes scripts/Makefile.dts, which
already adds $(dtb-y) to targets and defines the dtbs rule, and then
defines both a second time.

The boston build warns:

  dts/upstream/src/mips/Makefile:12: warning: overriding recipe for target 'dtbs'
  scripts/Makefile.dts:27: warning: ignoring old recipe for target 'dtbs'

Fixes: d3730b53d9ae ("dts/upstream: Add Makefile for MIPS")
Signed-off-by: Vincent Jardin <vjardin@free.fr>

---

(no changes since v3)

Changes in v3:
- New patch. The boston builds already warned about the dtbs rule that
  the MIPS Makefile repeats; "scripts: Makefile.dts: build the device
  tree with DEVICE_TREE= too" (Tom Rini)

 dts/upstream/src/mips/Makefile | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/dts/upstream/src/mips/Makefile b/dts/upstream/src/mips/Makefile
index 9a8f6aa3584..0b44161d5db 100644
--- a/dts/upstream/src/mips/Makefile
+++ b/dts/upstream/src/mips/Makefile
@@ -2,13 +2,7 @@
 
 include $(srctree)/scripts/Makefile.dts
 
-targets += $(dtb-y)
-
 # Add any required device tree compiler flags here
 DTC_FLAGS += -a 0x8
 
-PHONY += dtbs
-dtbs: $(addprefix $(obj)/, $(dtb-y))
-	@:
-
 clean-files := */*.dtb */*.dtbo
-- 
2.43.0

