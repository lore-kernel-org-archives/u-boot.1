Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A8B606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sMyqW3xo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIwSYnG7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EA5F6065C;
	Sat,  5 Dec 2026 15:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0z5fkHEQx8BE; Sat,  5 Dec 2026 15:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB13B60689
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486334;
	b=q25O66UR6JQcRoYVliBKgEuOWgheUDre/SUTLuRDpiMD3tIcXY/bOcnJTB5w+tBvTCf+
	 tO09JtZL9KoGKYrk6W/V+5FMSQn+7cE6JGv+YDtRLDJRUNVsBdTrfzAV/wsIQqsMYirw5
	 JAEiP1xC66RPld+dNvlnaEvE5aWx5uGA3b5FiEZkjTA935hUNxlQHVi4OtDiP1kDdC7L/
	 nCK4+KooB3AUtNLl5csgCfh4EMt2fDQV8pHHaAg0Du9rG/lnOOdYNl7KqXoPMX67q+5xm
	 1Oa/19LmSD9MRb8/NwM81ADpNAmTmZo28JQlGQRSoGc2RfZqEY0mquLRni0QvfUsFsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2dmr68bP6x9zaXvU5wp9rq7+vHRDA3JxMj1mh4atDOc=;
	b=cInI/OltgHujp2Gc6X6ME76DPiIYfB2W5GkPCBVrQn+pT83cBr3MFBefi5ZaD5fnmIC/
	 BN5RJAzMb9IMXkE+O0dFrbWaLy4d6UVIafC3qjQ7SrAQT6fnyJk+x9mEO3wv+gtBamdbV
	 uhUtxL2NrtsHbQP8m1/h9041MUHOifLVjK3REBDfabp2B1Rpc3hHE5AxzltEt6Lrol/Z0
	 VZxd3njLD78BuM4kkp2BAdLzO8MomClFTwRjfainyuuJ0O/G0Al2fM3onxRRgXQD78jmO
	 aKC0EEQR+/QKL/ZS4GucWFcCMNdiDmsgt0My2dyZJuakex/CtIsySHGSWjMrdTiGLkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486334;
	bh=2dmr68bP6x9zaXvU5wp9rq7+vHRDA3JxMj1mh4atDOc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sMyqW3xoH2lOtYWe8JjJi6xta3EC5whd3mt8ZM3Ns+v3UBrpnaVZtbwxFAEydCfnW
	 yoe43iTASy5aGT2P0baha2QLO3aPN5B7adlY7bJ5U4zxnKS4Sj09WJkqpKTohOBCyS
	 x6yxh9nwE03pJzWNB8Ou9cXE+vkEkjjunKNNLtNGnO9bLBUfddqvw5r79U+MWeHC3J
	 foroYwPRSPaRip1IH1Gcmn7HneICMvGy6qZ45kySYU4jxVGzPyJWD3bJB6Kn0/8SGb
	 WQnMCefFivQz4iuoH1OBcD4YNaBlOgUOXvFn/G/tK/MxRJbiR8zjfAQmx+oAhyTO6j
	 ep7BRpPo/+poQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB13B60689;
	Sat,  5 Dec 2026 15:58:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 55C0736A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4799740099
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QR9HvvMU40s8 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3E1F640081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VIwSYnG7
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E1F640081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:53 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so1141642f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465752; x=1797070552;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2dmr68bP6x9zaXvU5wp9rq7+vHRDA3JxMj1mh4atDOc=;
 b=VIwSYnG7SohTF0oVoeTZmjxn+Xu857PECgEndIZ2LYFGCRBf0eYuwOlp4VneXIJe9f
 LOZJRysBsX3Sbe/rC3jfV0pdbzwXlxMXB3OL4FnSM/Cfw+ua9bWzjZY9m1kvpy+cCowu
 JpOqRGYbQd8k8QZLYSi91AaJs5Dec4Wt1i2aSScpGC7lzBk507gHsSRZ9nRwQ2AWv7OM
 RM9Q8BLmwx7L+pjiseoxvoxKZBOsqXGSbI2/jS992/zA8K1Yai8/l4iyLiTc+AnYR8+2
 5/BmKl1iEf1ATcefoYItXSd9xOWxlKoIsoXIvQpTwn5No4zT/j6ursH3ruJmeAl9t32a
 ihUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465752; x=1797070552;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2dmr68bP6x9zaXvU5wp9rq7+vHRDA3JxMj1mh4atDOc=;
 b=ZvpZVm7c35zQ4YSIOYil0aVsrGE1vKAifnLv0DjLvtyADXgwvCSPQTrNz3rsfRM7jq
 9pzVHrp8RdYeuEKTuFnyaZSPafjTzAr2lWUB6ArzYANdYj1ovDqaQyP785LIS6epfguG
 S7g6I3x8A7ZDKi7xt49bfEti0010c8bLmoyYBBshq7G7hrcni62L+G5P6a3pIEzD+FGm
 MQ9++2H+LQz5daxTJsAGa5qxTMlJY5srrzkMC0oZMi2gmPRkv4kehCiLaPAlTyBet/Tg
 epMlqzyATi85tInVlhynPWZ1nWLcqs4nYDBlqhiVmbR87QK9BquZosyo1RGcE9Z+Ditw
 D6NQ==
X-Gm-Message-State: AB4q+uHCNJXOkfzYqzlCPPjdIcuHNjfMoSKevuXkMXedUHw7BdwaZMRC
 EvTfEofnkCuLZancFucGOowYZ1ah9N6YNimI7aHeuqqWsa61HqoPklBd
X-Gm-Gg: AZFdTZeBVm58+B6aHemFFEpACJDZ5xqqkXOpIXrGjY6CIZrOVXFZxZYLneIyftgWIm5
 5qMQb0H8DIrr8SI70wDaoNg1Npc2TNjgwPxhM+WVY/G/yjsmBrCzmHgpacHWJYI7plE0R8pJ65f
 BhSG1W34rPiHfr4bcquOxdZEHen04+8M3cSvzv3gcFl93vXZDp+pTmeIMWYhcvpUlQ1zY4eFxs2
 7o9FD8o2/m5XGLRNFsSXGMTGTGPSzagCl6Hy4ody1CCfGuDLFnnYzjl5bXfC1dqi0H7OQoCH4Vv
 Ut5x/dVOJsCQUcNgyb5TA8DvR4A4+cYv994I6vGaHygatc/QNwypjCwUntGvMCMpmX1fE+pMjYQ
 +BBJH9WVWxONvOl2P1UOLbg9JYs+p9Sjkjr6JWpj7HuXrUrvtnpTffzfbc9Gf48M88YJjwvjW1o
 q6FgeDp8sMCpSJipFv7+A/6k0ptBtO5AFxVqMBXVtHwxa5kEqoWl0nqz/8x6ZR3PhapvwYnEsow
 hhx7CF7qLtw/CkkEznnb6Dkgjp00Uo6GWsWTvNy2H7guUTMGKFehtXN3E2Of2OiPR3dhog3p5qz
 SEL0OjRZyrf9TPVXXghm0w9P0l4HDnNvhKGogg==
X-Received: by 2002:a5d:5583:0:b0:4aa:9a7c:71ea with SMTP id
 ffacd0b85a97d-4d1ec16a978mr6290078f8f.57.1796465751525; 
 Sat, 05 Dec 2026 02:15:51 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:51 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:46 +0000
Subject: [PATCH 11/11] arm: dts: sun5i-r8-chip: Keep the BBT on flash
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-11-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=2498;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=COPzR04ls++0PSEwXHDIGUuYxtSuLEiAAD4fFdWOxag=;
 b=zDnMVubFt57alCxohjyVPNwMa3An6y3gqysUJoNVWPzayUIYuEdmy2bWZ6WX3ieqAkhPA5hBG
 gDEItz2LHM7Di9vGpmx1r3Ij6Lv+I6FB7gOYYvOuigddKtAKMOXnDfM
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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

Add "nand-on-flash-bbt" to the CHIP's NAND, as in the Linux device
tree. Without it every NAND probe rebuilds the bad block table by
reading the bad block marker page of all 2048 eraseblocks, and U-Boot
and Linux each keep their own idea of which blocks are bad.

With it both use the table in the last blocks of the chip. The sunxi
driver stores it without OOB markers. The NAND core reserves those
blocks and reports them as bad, so the UBI partition that runs to the
end of the chip keeps its layout and sees four more bad blocks.

When no table is found the NAND core writes one during probe, which is
why the patch that enabled the controller left this out: the first
probe erases those blocks. Linux writes the same table when its device
tree has the property; whichever boots first creates it.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on the 8 GiB Hynix part with a table written by Linux 7.3.6:
U-Boot finds it, attaches the UBI read-only (12 bad PEBs, as in Linux)
and boots. The previous U-Boot, which scanned instead, refused that UBI
after the reformat: two of the reserved blocks still held headers of
the old UBI ("bad image sequence number"), so a table on flash has to
be enabled on both sides at once.
---
 arch/arm/dts/sun5i-r8-chip-u-boot.dtsi | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi b/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
index 1ac4fd44e46..408fac59faf 100644
--- a/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
+++ b/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
@@ -13,9 +13,11 @@
  * on the Hynix part (56 bits in U-Boot, 40 in Linux), while the Linux sunxi
  * driver computes the same maximum, so both see the same layout.
  *
- * No "nand-on-flash-bbt" for now: when no table is found, the NAND core
- * writes one to the last blocks during probe. Add it back only after a
- * full raw backup of the NAND exists.
+ * "nand-on-flash-bbt", as in the Linux DT: the bad block table lives in the
+ * last blocks of the chip instead of being rebuilt by reading every block at
+ * each probe. When no table is found, the NAND core writes one there during
+ * probe, so those blocks must not hold anything else (they show up as bad
+ * blocks to UBI).
  */
 
 #include "sunxi-u-boot.dtsi"
@@ -30,5 +32,6 @@
 		allwinner,rb = <0>;
 		nand-ecc-mode = "hw";
 		nand-ecc-maximize;
+		nand-on-flash-bbt;
 	};
 };

-- 
2.56.1

