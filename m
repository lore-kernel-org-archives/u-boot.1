Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B3606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TaPbPeSr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=SbegnMCo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0080340665;
	Mon,  7 Dec 2026 16:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ke-da7MLiwiy; Mon,  7 Dec 2026 16:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8419D40707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662490;
	b=GT48kzrk7D966/JpN+3+IlTnxrWhuZ0BCgNzW8HdqSzoXbtHzDQybfe5TZSUeuhLU++I
	 LGld5teFGMZE5DzHeEBEdFyFMsobFzBvCNcfK9Hnn9Tcqaek2mi/zTlTEMiVeTp+gND3f
	 Z29UIWasqzu0MvJ5EVQrbSInvHqbic6lzryi60pZT4rEkMpmnFbHLvy1TWhZnaO8vQuQv
	 eep1lv3hB0pZdQ87A2iVoTnXGOn/jnYjIq5dg+5gDmeA+VdAF49xzc9TFuYKd3W7/ZOU3
	 Bq7VLwXWYyhh/yUdKjAdnF3NP/ff1ASbvxdW8EGROzIXhtL5qufGadiRJPZ/7ck8/DA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
	b=WDJlGNAxNO19Ejgwz4jdj9HqMq0MfEh8j2IrvTrOhE2dsWhcJt19AOdTcmo8RRo41UM7
	 jZ0wC5Koyr7M0STRBGwRc05FNdlpPt/e0piSQKZBEDWCCQQVE10r0cVVRFmsBwAtEqOA4
	 UwPzBCGgzOkBfxt6/McfzqY5UIMsqYaS3Gu4teeD9NUtjFSLPVu844ouiqRbK2ylZnjSH
	 Mqf+Sv2rvYM9BFjDNSxAUbHpYFQU27YnvRi51OwfOBGN7XAo0G4SY2UXLCOdTv1c22fxy
	 ktxP8oKakniqJUsPQnG9u6UegJH0jveh/JQTdcnjGBySgjF4MzOEpt+9OBnINJqV9Wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662490;
	bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TaPbPeSrWjsAdFZpmW3eDQ5enZRWju2qsoZGFbeiUjplU85EIsCBEFCf7rVAwRlLI
	 gHDFqD+988EZ/MiIxj/f9ofZBPKqkSniMnV9JUjEkbiaKU4IhwKMMajEbmyEjx2mvw
	 KxNwE/VMMyic3sFP1A7eUJ6d24lftNWGe0wLRxggapqM6+MGnqW11ZZgrNTVYawrzl
	 jpi7CSTIdEzV7I1LNoyXtiOMmwNNfnNONLRPdbuIlzUU8luxYF8Ca94HVCoiEGv0A8
	 xlxiW3qUxGFCwohXaFeCmeGrIKyAzUKFsNFCbtvOHXacNta5x0w/y77QI+iz1LtSA0
	 ZTpp+bEhYfJmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8419D40707;
	Mon,  7 Dec 2026 16:54:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2A5C2A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 886F8400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hv5i8zGDw3A6 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 62AA740085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=SbegnMCo
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62AA740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:44 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so31316755e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662483; x=1797267283;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
 b=SbegnMCo9ulm1IM6f4uV93ETqe82ME2VFjmvoxJAR1tGdf8PqPFnQ8BtXgjqeQVQOM
 1cLlv0rOpkvTK5GTSWejz6SCVWhYc4wZeXJK3SIhgmCWnDLVjszsZ+nvEGnJiHirwU/m
 XnaAhNXNhjg149xTd+Xae0JR0mJBFKvmU3rVI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662483; x=1797267283;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
 b=zJqMdArh0njuVcFjL1akrgDMZP8LEClCjCrbBKQDyysNisAZnajgTwM7Sgjkp5d2w4
 JQq2838gVOLhirYwKb2OndVhe2PzOxFVoMe96LS9Mtiv6jlnhy3OscMyz+iE9WryyI4f
 kfoqwDz0VzV+ufqMZVAisX8yPkiTteAEIEtt/giVue5fJkVm8GwE8RaL3teP7iDMuKh8
 MudoowYfxyTd8fUTCI1WrWC2GKzF6ZvA9yoOprNHNpHyxFNeNP1mdRZQjN9BShq1kQ5l
 yrEQiSQYfjfXfRVTWBcSKcsr2CV1nsKumewDoygm0T1iP6xE0/YTOYSCGmQqMrywXnz5
 JvfQ==
X-Gm-Message-State: APuU4Z/h6zETjtMOJgT15wBIIkmAFmfNBJ2Xzp8rAx6DWdku782re01m
 hVJx6AS3ZGMexnEWP3b3pVuonlEaU8t8KPgzb4tM+lhCPARjtxhsPugm1faH0lghXfsiBHaMOg6
 qw2wa
X-Gm-Gg: AZFdTZdrmvp2cbJfzoUZFS8KtIo72BldFUxNPOCrBr9Kov0xEzgtlMhpRKsG9skiIxp
 aPRiwRTcZgAf8gAJljy7VnOS6npedV2EMurQ+nzIpzkIEM8JRKgczbc1fi+15CBJCxpLkw9yz5j
 JmJudwA6HZIJ5SuRPHX0Ha+fiUzG2jb0hJ9PISKSh7tseDhAVsE1kFg+RriBfRojM253qhaYqXy
 82palibbsB2GrxVlGmUwpBw/aZo/NJS2+bm8a9uzMNnrLs/6Y8atBwGZgewczp2SLHxOI4RO41z
 VTx+fkJzV05OWhlEaT6+qldvlL++ZKywRKCBTF5zl1dD58c2EnMYB97W/Tg5Vq3HGef4+N6madj
 qucIU36VCOfHk0m/XPjITnGjRjplb8kddeICvq4gmvJ/y2Rv0yiRehF6CBZu6gv/PFxt7Khb7jx
 b4j1D2FwaKfwdvTT+eYzc47Cus5CbtXg41uvIMMEjsa6jHYNdQr5XDvUp61L+H/X4k4WWbGAMJz
 bleFypLgmY6kL7tKDJuxTKYTMvuyKNBpgiWRcrG+OKYdYxTXa8YiCLwrcikdEEb3Kw9L6pECUeg
 wkumJA76Au7ysyxTA64+ei6gLCW12gH4BTtmP8kHvOcOt3ww9+6kyYDQuXsNu/epuSf7UTi4R1G
 rnwtxy/hUmqFm0LZe2+FZ8ANkYFQdqFoormS6AcGUGUpwk8mhikAFVTysJbb58xbeibd0WaMdLh
 1SR7ANztW9/yU/YpyI4K1NkaZzuA==
X-Received: by 2002:a05:600c:1391:b0:4a2:a9:ed87 with SMTP id
 5b1f17b1804b1-4bbeb8b9ce7mr241591625e9.19.1796662483204; 
 Mon, 07 Dec 2026 08:54:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm939625e9.15.2026.12.07.08.54.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Liu Ying <victor.liu@nxp.com>, Vinod Koul <vkoul@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 2/3] phy: dphy: Correct lpx parameter and its
 derivatives(ta_{get, go, sure})
Date: Mon,  7 Dec 2026 17:54:31 +0100
Message-ID: <20261207165435.1402468-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Upstream linux commit 3153fa38e38af5.

According to the comment of the function phy_mipi_dphy_get_default_config(),
it uses minimum D-PHY timings based on MIPI D-PHY specification.  They are
derived from the valid ranges specified in Section 6.9, Table 14, Page 41
of the D-PHY specification (v1.2).  The table 14 explicitly mentions that
the minimum T-LPX parameter is 50 nanoseconds and the minimum TA-SURE
parameter is T-LPX nanoseconds.  Likewise, the kernel doc of the 'lpx' and
'ta_sure' members of struct phy_configure_opts_mipi_dphy mentions that
the minimum values are 50000 picoseconds and @lpx picoseconds respectively.
Also, the function phy_mipi_dphy_config_validate() checks if cfg->lpx is
less than 50000 picoseconds and if cfg->ta_sure is less than cfg->lpx,
which hints the same minimum values.

Without this patch, the function phy_mipi_dphy_get_default_config()
wrongly sets cfg->lpx to 60000 picoseconds and cfg->ta_sure to 2 * cfg->lpx.
So, let's correct them to 50000 picoseconds and cfg->lpx respectively.

Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EVK.
Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
as I don't have the hardwares.

Signed-off-by: Liu Ying <victor.liu@nxp.com>
Link: https://lore.kernel.org/r/20220216071257.1647703-1-victor.liu@nxp.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/phy/phy-core-mipi-dphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
index 727c2b040520..79cab9125002 100644
--- a/drivers/phy/phy-core-mipi-dphy.c
+++ b/drivers/phy/phy-core-mipi-dphy.c
@@ -64,10 +64,10 @@ static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
 	cfg->hs_trail = max(4 * 8 * ui, 60000 + 4 * 4 * ui);
 
 	cfg->init = 100;
-	cfg->lpx = 60000;
+	cfg->lpx = 50000;
 	cfg->ta_get = 5 * cfg->lpx;
 	cfg->ta_go = 4 * cfg->lpx;
-	cfg->ta_sure = 2 * cfg->lpx;
+	cfg->ta_sure = cfg->lpx;
 	cfg->wakeup = 1000;
 
 	cfg->hs_clk_rate = hs_clk_rate;
-- 
2.43.0

