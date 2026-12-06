Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A25B606A321
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 00:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n/FhTEHl;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ROAdq96I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E384780F5E;
	Sun,  6 Dec 2026 00:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6M6pLjN3cYa; Sun,  6 Dec 2026 00:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3664D80F3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796518178;
	b=UPVd9KEFBnv/PBFpj2nmZ3Q/QP80fDigNvJ31OVd4ioQ7BQLtlICAabJ+yNjqle2y22e
	 8yUPVtlA/gs/q7o5b4Xy4lH5C3EDP/iSk6OVotbZTXYT/ypcAC+20e7RoRlm/EnQ34z6V
	 Vdy3FpgJNcKUxweaoZis3gjynWNB3149HDf4zsyRfwmd7T5tYLQnwQFeL+/a00LbtT4Su
	 FLvZK3wPxXGYWmLsEZdkyWg8fiSLUKpdinLBT0aQ/wh5bFqBRoKCW1ho0HIj8SPn7Ytca
	 ExrVv16CsB4SoqIFAk+Zt0Iu+a8W0g1/nDXJ2HaM3un+2GNWtzVx6pO/gdUO68boNQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796518178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=f04Rw4F3CSpMpg1+RGhgK6n99gqLQCUshtt9YGGVybQ=;
	b=E+R70I+Ab2U8vsZ2VqQ2DGZWe7mGh3XAXHSFnYxsIWQ9f91yvC4YayL98csMPOaElI9D
	 AK+Q7h9iqA/RkCeHOKiZSDLSMTnYFDYETMoIQw7QRVnkqdEjybJyd4GK3AYf8igb1XDYs
	 n01yeUOceRqSU1CFLlbA5OZaMI/e6zA/xUx4HwdgQTyECGm0BkLCxYWLVhf/VQT8eRuqE
	 LBGRVejjErNDZg8OZWOXSThXFU/EcMNZ109Dgdr6wGSYoVYbHSRWcMYdPh5TJ79U9ZQq3
	 7pswdlBxagmiX3Uv7utjTPE6NK7HbIPx+C5t3swzw/QdoEzxN0kAwYWJDvzUi2NL2xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796518178;
	bh=f04Rw4F3CSpMpg1+RGhgK6n99gqLQCUshtt9YGGVybQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n/FhTEHlc6UezFtSSN048z6pKaUfPF9vRbtbKPZk523XWtXIYQsafRjEz8/+/+NZ2
	 LLy+2udKT31AvjbFdcMsohV1n68n2z+ZZqDQxhbNm18EwZkJjOYaGlCVErvaMq0Wyg
	 d0GMrIJyHPllhiclGXdotnsGnc3PuHu39wp92opn6y2AvA8rv6Uy8Z+e9ajAll4eKc
	 QypnDboXf40JG7u7pWCT40oKwzeYy56uFlD1plCATgmVKb0zLcGO30w4CqPVZ5/2UA
	 hxHijJkhXwznh7BEDh7Zvo3m/vhOZYDG70N3YnSieOxbGxNNFXeg3YjbxKsZnDAgXg
	 Ht60RezsyZPCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3664D80F3D;
	Sun,  6 Dec 2026 00:49:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C792BD
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C6D004051F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZcJc1JT6E0Hg for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 00:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AF1E40511
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::12"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=ROAdq96I
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2AF1E40511
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:36 +0000 (UTC)
Received: from localhost.localdomain (unknown [82.65.104.223])
 (Authenticated sender: vjardin@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPSA id 3CCA713F86E;
 Sun,  6 Dec 2026 01:49:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796518174;
 bh=K3u2/+GILralJYb8ZD7xnx/mbHdVZmDgJQSeS6rMvJE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ROAdq96Iidkrt/88gPmBwSQH0nuAFFi0mp57CNGZOais6K7qbZ3zC5qfw5At8+btY
 yIH1r6ZXQnSUP210LMBoRTD3kRvZATAZlCDzeK9L55fAQynN1JZl1OAiGBsMs56hLJ
 DTqLTmRbIqtAYduOJZOjZfaKt4zcu8Z2mzi/naaLsJO7LJviq35UaIJe+d4iU1nLA4
 fk5L1/askA8DIjKItXFhrWJ815c4b1BdF4r9D66Z21dtAf07IVtlxESTtVJyZ/d58D
 oRIjOUl7FvS8oXvKxg2mBqK+SK2PkG+/PammbgACOoFc10t3W9XHFGhA+PIMSga6Ql
 WwH8/9QIhDqEQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Simon Glass <sjg@chromium.org>, Denis Mukhin <dmukhin@ford.com>,
 Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, E Shattow <e@freeshell.de>,
 Vincent Jardin <vjardin@free.fr>
Subject: [PATCH v4 2/4] scripts: Makefile.dts: build the device tree with
 DEVICE_TREE= too
Date: Sun,  6 Dec 2026 01:48:17 +0100
Message-ID: <20261206004826.2156344-3-vjardin@free.fr>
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

The directories built based on scripts/Makefile.dts,
dts/upstream/src/<arch> and its vendor directories, list the device trees
of Kconfig only:
CONFIG_DEFAULT_DEVICE_TREE, CONFIG_OF_LIST and CONFIG_SPL_OF_LIST.

If "make DEVICE_TREE=<name>" selects another one in dts/Makefile, nothing
builds it, it stops with:

  Device Tree Source (dts/upstream/src/arm64/freescale/<name>.dtb) is not
  correctly specified.

The arch/<arch>/dts directories are not affected: their dtb-y lists are
explicit and DEVICE_TREE picks one of them.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---

(no changes since v1)

 scripts/Makefile.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/Makefile.dts b/scripts/Makefile.dts
index 3871a4ad412..fd9ff420585 100644
--- a/scripts/Makefile.dts
+++ b/scripts/Makefile.dts
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0+
 
-dtb-y += $(patsubst %,%.dtb,$(subst ",,$(CONFIG_DEFAULT_DEVICE_TREE) $(CONFIG_OF_LIST) $(CONFIG_SPL_OF_LIST)))
+dtb-y += $(patsubst %,%.dtb,$(sort $(DEVICE_TREE) \
+	$(subst ",,$(CONFIG_DEFAULT_DEVICE_TREE) $(CONFIG_OF_LIST) $(CONFIG_SPL_OF_LIST))))
 dtb-y += $(patsubst %,%.dtbo,$(subst ",,$(CONFIG_OF_OVERLAY_LIST)))
 
 ifeq ($(CONFIG_OF_UPSTREAM_BUILD_VENDOR),y)
-- 
2.43.0

