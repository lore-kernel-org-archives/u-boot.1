Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B03D606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uhbye5Qf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jTqAPlbc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E40480B36;
	Tue, 29 Dec 2026 20:12:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id klrXdYeWT1LG; Tue, 29 Dec 2026 20:12:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5B26180A86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575155;
	b=l6qwI+bsbTKsKmX8BAWEaTEMyNpHG7b60D2F1FKAoyGSxrIwaopcRYYfHQiOjsvq1PpJ
	 7QAf0asjV8vPao+Mk4ixrvUhOubEkT04PABsNleUU8c7N0F1Wwad6w26zDVFIrvskmn1/
	 EY/gty7xCAGTuBC/LZfsDzkqdMWoag2TRikswOxtMmfBHdlpV0GB8IeEKKZkszkvrJ13L
	 MUVkYs7gFHFt9RNXuZcVZ9JhqzKVxLIZtXyDpOFiOjEBLg/X9QYiFawc3mVqNpqInO/7S
	 TxdBjDHb/8ZOTVjiRRr8t868YLcYL8ysgMCZ/hLNXO10GbYvGivK7+8Aq14pFRVKWXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
	b=fuym08EUha75rZQziVZ706WPM4D91nZQhyXiMDmNzjh7OMA+8ObWu9OOURduldVzbwm1
	 fkck8SnuA47tlmsR3NrbPrhgIbTs8kt/lSwbVag5TDVoqKYudWAyHjGXNommTznfOPGZy
	 JUbDee+YFGNGyEs0JSk+f/3jxoD0i07MUu60HoFWr/EiyjMVSzTvNbJ33FIAZ/5jVxvrv
	 sexM5u2DjxZAolYCMzpZK5V6Kj6YBw4BPXPxDHBghMYlKDWErvX04iwG8ubFTTUszbzV5
	 WvK90Wv/i43dY0dnAzbNBdw0ehskSsyge9J8YB/KUq6pgSzLGREyPe+i5/b3TAgR26g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575155;
	bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uhbye5QfLGhs20ZFdXYHzr0NkPGiy0P8j2U9ae3/x2NnUvQLvfUHr10PBNQ91EPNK
	 4/7cYTcO8pbCng10Pb2+j8cw9CJ7GOKOHmsbG/nRnLxsT1rj/zAO4M00CTJK29wu9f
	 HObJ3XZ00Nzf0Xi2YfK+wdwaqi8dgxYnUiwC8cDBlWMwU+CkhdwsJkNNbSiWBA8NAw
	 S/MjjsC5tWuiTMgmS0tw27arWM2sE7IhcD+2Hrp9mlhvvdhIM7886RHvsJ+gAA5GjE
	 laPIgbGpCu0/dznRsyqFVJM91jzfVD2bPMCwZt4QHFQ5FGT+Pb3rIdoQfJf3Qs8XHy
	 ks34BQn+dAPdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B26180A86;
	Tue, 29 Dec 2026 20:12:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE35D3E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 93F1D4048A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3zndKdv0Yi9I for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 29D48404DC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=jTqAPlbc
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 29D48404DC
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:27 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so1487283f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575146; x=1799179946;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
 b=jTqAPlbce4jsC3Ij6LVHcfFsMiPblUdm3XaB5NvkQTlbOG35e8uFhtDmEyk+N2kUhU
 9GPtb11mWb9iobRqJN4d9FqLUVhwYxwdOJwhoLHwMLCRClsN92Dd2Mod4bWJjTMLyOve
 6967eaMa7UprFRGe2rv4ohEAmYsbE/5Wtad+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575146; x=1799179946;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7lMzTtI6wXUPMkTg/SAat0ADhfH5iXYRKzVc+QavQbc=;
 b=IsfVRAJdJmKvp61ErH8e5++znrQYiMcygKIgpOMvPg+QliaJYRFIZdsOcAoyRgPsaE
 ZHB05T+3sD3ZjYQ7OXSWsRt7KYyVHXehxdxl+zYHPG5qZh5+WYLigfh8NOW+Wy/XXdsB
 VwNpN+w8nIKYxuChGg7YzitkAV29k3DmKU/Wm8drnwNXdlYx6nfzWPxuaI0djgE3zUDa
 CJCxsQdfwVTADtQdi2I+YkdYZdvOc0NWOTNqS2KTNec1KU1/yNXEigvCaojARE1uFdcA
 6jLl4agbcZmulykSi4fo+FLF1+SYkNypXJC8FoSUnD0dh60BmQPDi3MaEdQzscPWBsHV
 ZpxQ==
X-Gm-Message-State: AB4q+uF6gZ7+wLcsJWIXByGKvJkPD8bYrWQ7W+JqeO7tQ7dum6KYZRQC
 nTN2L26gY3Jj8wBIpxoDwFkhTHGCzxK76OEBh3OhnAiTpumHUdG47xpJM0WlA/jGOnTU1FMovV0
 yRflYVGI=
X-Gm-Gg: AZFdTZcQjysF20MD8vtl/3FPoKiadbm9ujO/9fJUIRnrNfTFdMesfgnSVdS/30Oop6l
 eNBtdP4yYFxL5hEnTQdMuI2XILT/2PujmYlD6Np0nrD49DH0uL2nRWCiohzdcvqTkZFeUVNjcoE
 3KigUQWHRZRJmxef8rmokozln8ec34nsbWz2qL6G/NLXEovNcgr7qdEcuSGxEIGCncfLBHM0fpZ
 ko6k0K0aNVQwpXB8OwYxuZYCNyLcZeUl6qynMTUMkO3cSI2IBxM8VJU1GLpELL2lYWY7qCMTjjX
 zI2/6v6VimpKTmHDrJZ4LlBck/oJdhF3vjFy0gatmhImMCmsWYued4otWOQN3Iq785pXdkuRCfs
 QVwSt7CgEFeGQgw+IB+P7mbB4CWsEh2MPxeUgyq76SFa4PJK26xZd5JuqOxL1/U70uei/YWrOex
 FcctnqNxMpa18ElYEb4V/mM69zx3JAxfB3tOuoG9uCcc5s/N1tAj5CluizEYyk2o73TvwnPIt/f
 q0noUdX/rJgio/SwXOOcCpc06Rk8NgUUoAc34vQ2/i+SICN4wx7TlNE6ZiY6zvLuU6uR3cHdwta
 nSqvozYXFrTnQXaPFdzn4Ac7u9lD6x2m+MUnlnYVtXZDZ/B/YEnt63H5f8iDex/C8EGZ3ddypvR
 ZEYT3f7tNxhmZqe5a4h7iJjknCMSygoNTdN9M4oCGjw7xkWPg7LnxHWxh0qiAVChoMMYwffbOcK
 5TXAtdZyIWcamgpUURp5D5DEeCYdyYn9zg7OrzM7LfnfKs
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr369639855e9.29.1798575146117; 
 Tue, 29 Dec 2026 12:12:26 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm543121735e9.2.2026.12.29.12.12.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:12:25 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Liu Ying <victor.liu@nxp.com>, Vinod Koul <vkoul@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 2/3] phy: dphy: Correct lpx parameter and its
 derivatives(ta_{get, go, sure})
Date: Tue, 29 Dec 2026 21:12:15 +0100
Message-ID: <20261229201219.465980-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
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

