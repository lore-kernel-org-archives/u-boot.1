Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA27E606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 00:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0ylcxrFF;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ts1I02Lr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FF2380F89;
	Sun,  6 Dec 2026 00:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tn_ANRm4iUZo; Sun,  6 Dec 2026 00:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB020810CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796518201;
	b=hCc9lFAYVQwwk5hIR3YurO4kCnJxocS27Yg3sHYKppAgfjdtaNRA92T+39xral7mtonp
	 OAPznbKImm55V9LyrMGqxVxMOKJwQRxmjyVWPt3te+J//omHj+17pGmqYi8nHu7Y24aSu
	 Nw5e+Jl+LZDrBxIur0k/KbPRGxy4B6iVXBfJQbGr9imFmVjp6gtBJ138tTETVwHZvawJ+
	 jQpINF8d9Po9H3XjH1iIcPSJ7StI9lsfJ6VxEyjFtYMMW4bmChm8NGIdPdq335YlmuamP
	 3M1Q0sSDzP2GqKc42wHkapfh46oanf/tDcwOVQ9VgKJBdI8l6x3kX+eunY0j+TyjzOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796518201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mkHXyu1ToUsmZfomO8o6xTw3wUTOgeb1+Nb3tLXhcmM=;
	b=CdcO1VW5Z3QX1zNKVB1wQA8xAPi/w3x7wPHJXxpbPBRN8nDjrbuClPEYssVk4zxX5rI3
	 pq/pl9FQNYqLtQRW+aJL/owoZVm5r6tR45IkwgYITbm2xj3wKYQjZ+/VWZ+TV4IrMDwEy
	 HioN3e2Uq4jYX+53lmMrum7aoWaouV7ZYueD5xwQZNJdtkT9erq5z1Q8l94nC2+ipPLsF
	 Hj8d/PQee51xFfyLdxv9blRdgiBmZ/2fHYhD3WbpBCr1JmvytIU6SxO6I5EG6JC6jOUCN
	 eAGvB7b4LR7KF7JBA6dgb7Zq0ISVSYL9ujIdTwOxl5PAcnByAR7vWnp+jE5Ahh5LbEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796518201;
	bh=mkHXyu1ToUsmZfomO8o6xTw3wUTOgeb1+Nb3tLXhcmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0ylcxrFFkXLwyLEm/WimG55X5E3l7D7E1wDFISsxKWt1AZi43GBkOnIjFs1CuTdiw
	 ZF7nLAgMBkvTP9vFs8lVsk0VMZJcPW4AYK7bC8fic8Gm3pRjke/LQLdJuSCz4XkOPf
	 mZV9JcC9UILsV940u6NbvsMac5uzkjjEN8/4rE5IU7kZzpW2aUJT22RYpXJ6GyLFBX
	 e6IMqeFPCQ6WYxA1mfemHRDp4BxWJTt1VSuVFzivnuHskmyfHxRgcz8r9lMu5wmbGK
	 wzmVOQaDBr4Vao55coJXPeQ7jZvY7acP4oX2eNpaBGC8ToyPGvz6QGBL9nB4X2tZPd
	 36mWKTBcWfYGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB020810CC;
	Sun,  6 Dec 2026 00:50:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 525652C7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 44A204059A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eDoB4kgU3FQO for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 00:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C0A940541
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::12"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=ts1I02Lr
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C0A940541
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:49:57 +0000 (UTC)
Received: from localhost.localdomain (unknown [82.65.104.223])
 (Authenticated sender: vjardin@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPSA id 4182A13F86E;
 Sun,  6 Dec 2026 01:49:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796518195;
 bh=5y++AG0CX5yWL0gKYKdNUbmDf46377VqbzBgw+9hOLs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ts1I02LrX2ynX7jxlz5Xzzgd5SSI4kO7hki1o5mdW2qzXxGfD7BQ5AD1WGwqFcnlm
 Vkq9ZCF4YfVnwoeXOVRhe9oN589YO9WQWIHOoXU0faEm/yZJ7g7Mrh6cAvsbVHmAir
 r4NubSIDewnlGm0J2tgK23kI9OTlsjeM+9Gjz7yxyHRkYH9dqas3ji95SMiadO2FQg
 kWqKtFl0MEeWI3Czxz61DCCTv5TA6JF+ju/z2wItgQwOs+bLtrbx04wjkZA5Ea4rnF
 sBxY5NbN4g/grjONKh7dJtGzWUYT7hlQCBqEYzDNOPYiSe/IBB/Nl2qb6+0ubUVdyQ
 MsC78YAchmIhQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Simon Glass <sjg@chromium.org>, Denis Mukhin <dmukhin@ford.com>,
 Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, E Shattow <e@freeshell.de>,
 Vincent Jardin <vjardin@free.fr>
Subject: [PATCH v4 3/4] scripts: Makefile.lib: add check of -u-boot.dtsi in
 the device tree source
Date: Sun,  6 Dec 2026 01:48:18 +0100
Message-ID: <20261206004826.2156344-4-vjardin@free.fr>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The U-Boot extensions of a device tree, <name>-u-boot.dtsi, are looked up
only in arch/$(ARCH)/dts.

Let's try <name>-u-boot.dtsi in the directory of the .dts first, then the
usual candidates of arch/$(ARCH)/dts.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---

(no changes since v1)

 doc/develop/devicetree/control.rst | 4 ++--
 scripts/Makefile.lib               | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/develop/devicetree/control.rst b/doc/develop/devicetree/control.rst
index 7d6117d5c4b..5c1b46b94ab 100644
--- a/doc/develop/devicetree/control.rst
+++ b/doc/develop/devicetree/control.rst
@@ -203,8 +203,8 @@ constraints are even more extreme and the devicetree is shrunk to remove
 unwanted nodes, or even turned into C code to avoid access overhead.
 
 U-Boot automatically looks for and includes a file with updates to the standard
-devicetree for your board, searching for them in `arch/<arch>/dts/` in this
-order::
+devicetree for your board, searching first for `<orig_filename>-u-boot.dtsi`
+in the devicetree source, then in `arch/<arch>/dts/` in this order::
 
    <orig_filename>-u-boot.dtsi
    <CONFIG_SYS_SOC>-u-boot.dtsi
diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
index 7cdfacd3ae5..e3b49148b7c 100644
--- a/scripts/Makefile.lib
+++ b/scripts/Makefile.lib
@@ -223,13 +223,15 @@ ld_flags       = $(KBUILD_LDFLAGS) $(ldflags-y) $(LDFLAGS_$(@F))
 # Try these files in order to find the U-Boot-specific .dtsi include file
 u_boot_dtsi_loc = $(srctree)/arch/$(ARCH)/dts/
 
-u_boot_dtsi_options = $(strip $(wildcard $(u_boot_dtsi_loc)$(basename $(notdir $<))-u-boot.dtsi) \
+u_boot_dtsi_options = $(strip $(wildcard $(dir $<)$(basename $(notdir $<))-u-boot.dtsi) \
+	$(wildcard $(u_boot_dtsi_loc)$(basename $(notdir $<))-u-boot.dtsi) \
 	$(wildcard $(u_boot_dtsi_loc)$(subst $\",,$(CONFIG_SYS_SOC))-u-boot.dtsi) \
 	$(wildcard $(u_boot_dtsi_loc)$(subst $\",,$(CONFIG_SYS_CPU))-u-boot.dtsi) \
 	$(wildcard $(u_boot_dtsi_loc)$(subst $\",,$(CONFIG_SYS_VENDOR))-u-boot.dtsi) \
 	$(wildcard $(u_boot_dtsi_loc)u-boot.dtsi))
 
 u_boot_dtsi_options_raw = $(warning Automatic .dtsi inclusion: options: \
+	$(dir $<)$(basename $(notdir $<))-u-boot.dtsi \
 	$(u_boot_dtsi_loc)$(basename $(notdir $<))-u-boot.dtsi \
 	$(u_boot_dtsi_loc)$(subst $\",,$(CONFIG_SYS_SOC))-u-boot.dtsi \
 	$(u_boot_dtsi_loc)$(subst $\",,$(CONFIG_SYS_CPU))-u-boot.dtsi \
-- 
2.43.0

