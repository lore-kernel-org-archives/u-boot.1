Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E46606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T1DIkJrX;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=U8XAaK2C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9419680FAE;
	Wed, 23 Dec 2026 13:44:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ao80NFXVpL9Z; Wed, 23 Dec 2026 13:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0FB880FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033443;
	b=B8MBpWCJU1WyLW+CdRc+dY2wqQhHKglPnjcUn2UW0BjRsmsVzdx2+/cqZ5FrFYdElVkC
	 cZ2RkTT/T0q+qBGV3iMtD5l6ZSkV7BfmSpY+nyTD6ie5hKc6/CeAhtEw3cA7Ca+Esvi7s
	 OHIDLUVniz4rn9IZXTUNEs4snhul3P+8Vj9qLbnNseRxgDeoEoF3v6qQ+B0J85W5BRzA/
	 nvyo43VY/QeiSW1nemrOrm2ikhxW/rHTLWQRrJFXgUiFfj4UkZSQHjB0rk57s4IC4R7Io
	 qdFLhZlCinSm/u7VyDi5eWtBdpF6a4cDOr+OMP/DxeyYFT/00UxR9TCQY4OHhbp+6iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dyBbmmMBP12+ZE9zjoYiFz+77P2xxb7CfFgHIOFYeag=;
	b=dlenZ0t0w72MkZIg8OmHtFxipjyB7Bby3VaBsGDdQHF3R2IHYRNeH/SP3kgcqeAUwGzk
	 hWb3M5mgY3aHl7iBnLmw+cMXnN8DVILweII44bZy64kKqbRtJB78dlRmNcH/z4xUyt2UG
	 0u6MPr3nlPT8FXxjH2v1iDc9pbPcVhXdPK22D/j/VPu4AgeE/pfnzXMydBWu2+mNEVHkU
	 CM3Pe8F4grb8eec2rMdLRECBSeJXLKuDdcC5TOGanLUfmsvMy5I5cbcNKdFnFmkI+hEGi
	 1fzICB8j0sMOLLkh7gPYzKhwBhTzoLMVsJkk6XRJeuHEElcgyy7qgP+gCkIpwCk6YhQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033443;
	bh=dyBbmmMBP12+ZE9zjoYiFz+77P2xxb7CfFgHIOFYeag=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T1DIkJrXHfk2aOANarMDqDItyuIPRnJu8I3CY0J97Rn/1tINBCaZl1hs6n6ThANZJ
	 iYdmGCUfxjBV7B5EGZe8TqvVrMR45CM0E7g4zy2LfIAwX91J3mcv/U0znHziYUvBqO
	 jxyavZh/TXL4GB097Mhgm3vGgPVTPAN70uMzH4wrNsQD0QKtOfehqUB1XMXSbKPbqa
	 6QFubmpTw5gnEgHxMVrCZ2bDFi1BgUz1VsAnERAvTDFxSk5tlwulm8CY0hyT9th4e3
	 +DQF5HavhVlGLQZGkAuMjqYGVZUzKlnphaWnRAhzpH04eWH7mFV9iv3S4fg8zHTBLS
	 KBjxqELMsHGyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0FB880FA4;
	Wed, 23 Dec 2026 13:44:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E066105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:36:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 235EB4064F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:36:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JAolJAs13P1S for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:36:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21C334062D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=U8XAaK2C
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 21C334062D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:36:32 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f23caebb97so1138817b3a.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798025792; x=1798630592;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dyBbmmMBP12+ZE9zjoYiFz+77P2xxb7CfFgHIOFYeag=;
 b=U8XAaK2CWXhJb3icheFpdDegb0EQwRO4yOOY6syXnZeQYem3PRQdHGJK4OcCjf0ORY
 VBmOUEv4q00aqJjSyP8uR+ceFFAOPunMH0J6f6krcEY+M07QlFLGLpB4lKA3+5OZJij/
 NVaxyRg2fxMRiuUquG3PhtrwnHA29jFMTz6rJe5ggtHp760k48DAh7TttEC05kPiDCXQ
 50q09bONWhmmVtnqqHx/vaSPPQ770pmisuSMq++bassD+ouuBhkDX2qjHkJoh8pOOtaj
 HcSMQjUvll/PDFCw3XVBbROsycmp8P3PvIxsxMqcHFIN+KPb43vwnGpYbeL2Bm7ZcyP9
 OZig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798025792; x=1798630592;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dyBbmmMBP12+ZE9zjoYiFz+77P2xxb7CfFgHIOFYeag=;
 b=XO4WyCtaM2bNQEZGHSXPNUc81jb4zpSG/3BQpn4CpyZXmVrTKIhssQSCgggYQ+FABh
 42/ob6kf9FsdUYYeRyGaNaOyIzsGxmZ9Tw8eOgNvHbwUk5Mdq8XjwXLq8wOheS0yvZ7V
 kqa+qCqZuLDoU3TtI5hGVh0MGL/1csSe3XmDRiTSPXIyoZ7wqNSJ/15d7WSkn3QWDkq/
 4UWfxJUJxZl7YjlyUDyVilZA/DK/75wQdv0Tx70a2pMhAnAJMX8/wlAEMfS8BuaoTbsg
 xAE41hf2IAD7sS8IFMALHBCg73Ssl4HFXts7xQSPH/U97aGxsUHXQSbxPPXnE89Iwya2
 8BLw==
X-Forwarded-Encrypted: i=1;
 AL+hErHUM9D5Qt4IjDMTnX4bsd5/UsY1PGdCMPLSc0LXt2NRL4FViq4jPR1tu3FnFDycCQA88gdMr6A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uENLWb1YGQ4n1SQSMLZPUk4Yc4wfCL08nrQL+LXEHnuq22FO3Zx
 6b5PLaRiX5sHGY8ht5hU2Qb8gvU1URBCfczrXNVF4asHaVK/3gd1inCqm7FY9OAmMcCZST7Gyjx
 2qHk=
X-Gm-Gg: AZFdTZdeshTRmkNiUBH5XVXAexcdyfNjIhreuUTOTxqMQMXpYmsdXEPuzM3LsqIJXr/
 tCCWaQX/wF/3HXnm2K3TxvBBf5pRictPN66Raa/MnXVGrbodFJZSmPvDSEtX8EqL+cwOjwumTZb
 1NpcVwFR2Dliz22rvm48tg2fXDHtd0tS+XeWv2QSK0rmXipfW6Y5cOCML/zDEdTi80OYDg/aExj
 Ai813Tx3dSsHraaFcZK+jNnD5CSuEl2isYmwCIShmGZl2TGvER7pnEeewjAsXhv6aGacIS/UXWO
 CLCKMDBggq/KbEVGHqr8Bkvh1e7tEIVeO1fXA+DSK30GNEydYwGtIwR5bPBO/Cx4V9LBy//yHx7
 dfBWYlnnf5mzQ8vSdYOAzgK+WaiO/sSuwqjhCPIVfxLRvXfrOsMLr/pCqpwxWWpgoPtrgeBtg/i
 uotF1a4g6LX8LI12B4B0j2vXHW7OMFSISSdUK+8e1uKu2q43gsPivRHdq4LQfTLuPWDybkTe7el
 BAxLvP98cMu0fFS7y3AZI+sfOuQJFCZY4d8mleG4VeOnogvWy37ns6A3JCbv0mS8XWJQLW1XGCO
 mXFSD0aUyLQObAc29KvPxa9A8a26AsAd718jVVzYZVOUsGK7FU74qjJ5E4H2XY6WePA9PFFbeq3
 gmAFLo3tVXiA0iZMGxeUIetBXPQyH2qqNkb4ugaj9KA==
X-Received: by 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3bbbaf8e1c3mr5026510a91.7.1798025791821; 
 Wed, 23 Dec 2026 03:36:31 -0800 (PST)
Received: from [10.56.65.48] ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm9050411a91.8.2026.12.23.03.36.30
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:36:31 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] net: dwc_eth_xgmac: Fix 100 ms timeout units
Date: Wed, 23 Dec 2026 18:25:47 +0700
Message-ID: <20261223112547.2638034-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a DE25-Nano, booting Linux via EFI from SD appeared to hang after
GRUB selected the kernel. Tracing xgmac_stop() during ExitBootServices()
showed a 100-second wait for the RX queue to drain.

XGMAC_TIMEOUT_100MS is set to 100000, but all four users take
milliseconds. The MDIO busy check passes it to wait_for_bit_le32()
and the TX and RX queue drain loops and TX completion loop compare
it against get_timer().

Set the timeout to 100 so these waits are bounded at the intended
100 ms.

Fixes: 48022fb4a51a ("net: Add drivers for Sysnopsys Ethernet 10G device")
Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/dwc_eth_xgmac.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dwc_eth_xgmac.h b/drivers/net/dwc_eth_xgmac.h
index 90c2e22..4d8524d 100644
--- a/drivers/net/dwc_eth_xgmac.h
+++ b/drivers/net/dwc_eth_xgmac.h
@@ -47,7 +47,7 @@ struct xgmac_mac_regs {
 	u32 address0_low;			/* 0x304 */
 };
 
-#define XGMAC_TIMEOUT_100MS			100000
+#define XGMAC_TIMEOUT_100MS			100
 #define XGMAC_MAC_CONF_SS_SHIFT			29
 #define XGMAC_MAC_CONF_SS_10G_XGMII		0
 #define XGMAC_MAC_CONF_SS_2_5G_GMII		2
-- 
2.56.1

