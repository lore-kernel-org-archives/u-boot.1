Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4FE606A329
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 22:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GSz5+EtI;
	dkim=pass (2048-bit key) header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=ZLtfTlJK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8A1660665;
	Sun, 29 Nov 2026 22:15:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZrmdPIyGKsta; Sun, 29 Nov 2026 22:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D75C6069D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795990536;
	b=Nc4geXElowXdKAuBaaDmP+6TuaQWwpnruc5YKeF605JZzv0738kHaHFs/Fcv/NQ0rgf2
	 /t3WVuW91hhCI1r6F46DLUPwbEurSWY1M8zhfnJLJasJEEv9jTBY+lXQlI+OWrJKES0ha
	 IU3zmWkwjuIrXyUCMenOMQPROj6XZWaoiWXZRvRIuz1wehDxP/noqqwnhJXuVJyBsD12Y
	 Ko6z1soJ4JWXC3UQ73/Ws9Y8qHtz7UXCEd6uQzLe4SnlySAngqkZsAzV49Ts0wSDX+6sq
	 6xlF7yMNBEj+EvUQw13gV5gqEc46FfutFEeQRaqPQfXt4hpH3/p83QKEqepDUhk0UHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795990536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=12xbr8tcBsJE4ThLoext4HKq5Bm9IzytVDwZDJYA+JE=;
	b=MfRs/g4+etWfqgvo0oRIwz2nQAeSOn55dJZ8WvfhsLzTziPNSd/ySGjN3+CfLmys6NRE
	 /jV0M7cSd930WGfb4sxg3EO2rHl640TfRPmmtUWG3oEqTr4njtEl/+UEoF7jgTfTOic2e
	 y6PWJ4aSt63AUwHeraTga25xIzO8EWwup6hVy4HZIyfOH4LwolskxlpiyA7mwOAuXf0mu
	 mXgaBaqQknYaX2yJSAs5ipffuxZ0w94MyiNDTd4Hk0EmPpryS88gL27Lw5CtYg/jujlTP
	 yY4tjMe7iTYADY7CvGNVoLOmcwnad3DucUGrtRZc24brFM9GHz7ZvgJypbbLg9cHIkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=lex.la;
	dkim=pass header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=ZLtfTlJK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795990536;
	bh=12xbr8tcBsJE4ThLoext4HKq5Bm9IzytVDwZDJYA+JE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GSz5+EtIvCxm5+RKgyYw3rUu2J6QCg7j4jNkd1Zdl+XUX7q+Z4xMDddzcfKm0L1gw
	 HD3ucC8Lioqu7Do2Sa7D7Wdk+3q/fndyOrW53uZv8vZ4BToTnnYuP0dvmvvRtjc8lm
	 53ubkWW/A5cHJyTP2I2+0CJeBogpagocviZj980UxP+248hUMCdIAzdjKtOAVWiWma
	 3fxDeujdCNz4khNRc/i/Mm3pBZ6ciAHQNDPYBcnR7E1kZyNco+rPzRuJqqYSbYZ6tC
	 Zhi5VdgTc/Waqf59g0R3+hX1Ja4L6uL/regl18gHRx99hIw9m7K5CuvCIo9VpbOAOW
	 NaeImh/D2Xhfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D75C6069D;
	Sun, 29 Nov 2026 22:15:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 68DACD1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5AE5360604
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id et24W1gvNOsM for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 763FA60607
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=f@lex.la; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=lex.la
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=lex.la header.i=@lex.la header.a=rsa-sha256
 header.s=google header.b=ZLtfTlJK
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 763FA60607
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:28 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so4757300a12.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 14:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lex.la; s=google; t=1795990527; x=1796595327; darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=12xbr8tcBsJE4ThLoext4HKq5Bm9IzytVDwZDJYA+JE=;
 b=ZLtfTlJKMaLhHPpKZDiagSTugdZtc2BOZCFCGP5eso50EjjngW7iTRnKKiG+dUZMPI
 2wZpbxnfeCP5rlyLDw1IcJlihIFCM5jjfUf6P5DspdSk1YxBLh2PEvNlhzN1ca2FTrME
 trTGVkRZ47OF87oQLmDB+SJ6Gk3SAsMTEkGLwkOZuVfM6DKl/H6Vrn0iNRwPmpJr6akH
 pN1ZDIb6Qe5WCpAmXIVB7V/vv9Alng1eAbJ8qba+a0wsHN9CBGfsoXzVtab/vyku+qiq
 onkxm1cQoOWNWDty8IEh7qoKmEtAQcTNqniKz5dN5xMb/9b9N0NmWG1TqBvsVbUqoIQf
 hW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795990527; x=1796595327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=12xbr8tcBsJE4ThLoext4HKq5Bm9IzytVDwZDJYA+JE=;
 b=eb4xJFMlHsEjdHIWloFc3KmGtMG+SHu3B7MFAAhR3dsFYmmkr8J3/zU0yOF6wolkCH
 W2GqvNK17QRRixzMuRtakVvaoZTsl6G6k2BJyTF1Wv8Xgnqk4iZXAdg3d4ejA3sYxaJs
 iAlWMDkbPjiA/rcYGvwtm4uGGFRMPqGmIuXC5ttHbkZ8T6eYHrK2Kk2M89yv935y2BQq
 TeNod7FcE7w7Qn7N3rOO1/ScsDWcid1R/nAvNdHzNiHrkK239NQYnQwYzByShwLk3deS
 EXvno0XEffgGagkHgDH5JcxkwhK+DqzTXcLTh6kMfQq0ihbQY0VUdPrtQ4yt2Quq1HO/
 6unw==
X-Gm-Message-State: APuU4Z+peqdmypVh6o/yYF7dJudx+gAFEXw9ZW7oVpTf5fvJP6+Bxv9X
 jcgxO8RZ+bCD16CmWRi8xwC6E46PPlfEChuZXZKBGWZWcsWYY0KgUXncymsCcT7F+mGFQKoQOhA
 Npl3Wezvn9w==
X-Gm-Gg: AZFdTZfA/Vie1AzAsRPV/ASmeCmCjGmPD4slUN8mAlor4ocN8omNSdvrWHIfuyrrsqT
 pNSbzoBozjaTlUo0w2lw3MijFq3c9UCvx/P7U9GeAnQcod9B2R4IHBU1xn6hUyIwjxo0B3NIkrf
 IP67QUlKont/jmL3zuN1iy7ZT33gleoeEk4FjWdVa2MoFZpVy17bN9DaMhEfW1IgZyOLQpLc6/3
 3C/Y3EenCqQJy/S1xFDRwHdSI1aBDsUnexxF5SpmmW69VEzoLCBNom9I9tbv2HluO8CD/HVanlx
 Z3+vcgv6ZPjMHnThHWOf0CPl21bfAjckX43sP2i95lnipq0vM9JUNhh8NHoe+cNrnK8HNqT+A/1
 8GyfY9kBNQ+xEuJr8e0n2UXMlZouzRoZYvGmwC1D/RvHNG4SYEiAshAx14azQ8e21B6I+Zx9vhj
 Boac1ErIog46rJZBiH/QNGkkcJ1ichBHxGqRxiR6t+NPgEJiCWqygS2zIt75FyGfqZwM7I6EgyX
 lO+tzUXpsnQNM1t+mfvTnfi0VpPI0GHbP9wX+ViPEYZDDAG02vNk+n1Gf/F5Z8Ux9XA9gkX2o5V
 Jypj5fOjfQ==
X-Received: by 2002:a05:6402:e97:b0:6bb:82a:eb8 with SMTP id
 4fb4d7f45d1cf-6bb082a1035mr11854196a12.8.1795990527076; 
 Sun, 29 Nov 2026 14:15:27 -0800 (PST)
Received: from remote-01 ([84.17.55.134]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e77d8sm13175283a12.14.2026.11.29.14.15.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 14:15:26 -0800 (PST)
From: Aleksei Sviridkin <f@lex.la>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Tommy Shih <tommy.shih@airoha.com>,
 Kevin-KW Huang <kevin-kw.huang@airoha.com>,
 Lucien Jheng <lucienzx159@gmail.com>, Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH 2/3] net: phy: phy_get_ofnode: handle a PHY without a udevice
Date: Mon, 30 Nov 2026 01:15:18 +0300
Message-ID: <20261129221519.80487-3-f@lex.la>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129221519.80487-1-f@lex.la>
References: <20261129221519.80487-1-f@lex.la>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A phy_device that phy_find_by_mask() creates and no MAC connects has
no udevice. If it has no node either, phy_get_ofnode() passes the NULL
dev to dev_ofnode(), which dereferences it. Return a null ofnode
instead. The property readers assert on an invalid node, so callers
still have to check it; the EN8811H driver does.

Found on a Keenetic KN-1012 (MT7981, Airoha EN8811H): mdio probe
configures the PHY on the legacy mtk_eth MDIO bus, and the U-Boot
device tree has no PHY node, so the EN8811H driver takes this path on
every boot. On sandbox, the new test without this change crashes with
SIGSEGV.

Assisted-by: LLM
Signed-off-by: Aleksei Sviridkin <f@lex.la>
---
 include/phy.h  |  4 +++-
 test/dm/mdio.c | 12 ++++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/include/phy.h b/include/phy.h
index ae9fd1652c..f455f45e07 100644
--- a/include/phy.h
+++ b/include/phy.h
@@ -273,8 +273,10 @@ static inline ofnode phy_get_ofnode(struct phy_device *phydev)
 {
 	if (ofnode_valid(phydev->node))
 		return phydev->node;
-	else
+	if (phydev->dev)
 		return dev_ofnode(phydev->dev);
+
+	return ofnode_null();
 }
 
 /**
diff --git a/test/dm/mdio.c b/test/dm/mdio.c
index 6760c98898..b9d007ebb9 100644
--- a/test/dm/mdio.c
+++ b/test/dm/mdio.c
@@ -54,3 +54,15 @@ static int dm_test_mdio(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_mdio, UTF_SCAN_FDT);
+
+static int dm_test_mdio_phy_ofnode_no_dev(struct unit_test_state *uts)
+{
+	struct phy_device phydev = {
+		.node = ofnode_null(),
+	};
+
+	ut_assert(!ofnode_valid(phy_get_ofnode(&phydev)));
+
+	return 0;
+}
+DM_TEST(dm_test_mdio_phy_ofnode_no_dev, 0);
-- 
2.53.0

