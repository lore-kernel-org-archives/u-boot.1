Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D701606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZvgXCqTe;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sGFn2UkN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D5A6410ED;
	Wed, 16 Dec 2026 11:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eBbBpsCDUR0r; Wed, 16 Dec 2026 11:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E61EB410E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420810;
	b=fwbq04dXthsM6jwfJI8eW+Vz3MlbkfvqL+FODrgLcdEF/sFnwGJgVvSvLFRVKH6XKdyC
	 iNJHigvofHY3DEvPZUBay9nNJCrQ1r/7o29W0psT2P1clUJzZt7a6dWiUOzV6eM1WXpra
	 4S3ZDjjlwOws19kwaOOyefEf2DX8ZhvjGHu6JyyVfVoyRspaF9FIaIKzyFL15LLzYITaX
	 ybpK4L43/mskcN0ABDs3J/eGJvkMV2FSEGByNj5EZlbq2KEB8YQ3V20q1efH4aiMRlVoP
	 rS4TY26sMwpm8v+tloGKtWIeK3VXTosIbRDDc7dqeKWDzKyj7QKRmYCbwRa6t/JR97w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LbjcFKAznweHRgGgX0VjTtglsPL9ZT3eoDgSNrxm1C8=;
	b=nQNFwLeUGXOXOxYmx8fgNoGmKtxloKW59VI9VkADqEot696l+r/wiCapEhWxz1fQ6gv5
	 S9kJGBYWBh6Q9sL+mrzhj+d+k+9huIoPiI1/ap8hfCf2UbQKtKn2M8crfPrf/ruK5R4Am
	 md5DuV/s2nF2OTdKPBLM3APX7jMgUti+PD+1+BEgFG1NjFs9j0fUnW23KVW7/iN6hbIwK
	 OHUTVmWgcyj/DXI3+HW72qRUIQw4I8JhR7Co30/bqLV+RKq4YQEKNFRnR0df1ExplIldA
	 QrxRbzOf5AOMGoGaSLiOGhF2K1y2zEfssRP04TVKofLA6RzLvv7JmADQvLN7n+Ad8tA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420810;
	bh=LbjcFKAznweHRgGgX0VjTtglsPL9ZT3eoDgSNrxm1C8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZvgXCqTeWb4EhBfKnxMnGALQN5V76clqEMwMKxSXLjUcdy4En5KBfHmN+ifpDaasM
	 tMflU/sz1MB+1w22d2u5k9F21yOqR+gf0uFd91Cwsk04Ur4ljRGSugArrDOZaB5JHc
	 iuDB/rnd47FrDHOz8GDfzLsYJNgUCvfJPDo92xeC9yZkzQAQYN93ItR9nEbXSCtPQ+
	 T5ZUju/dUWzHbWzf7qwlq3HTtZA7QZ6LFGOgfM8yhWO2MqD/Qd9Dq1bEYPGangab6m
	 ohfZwuMQfl2YQaHJ6ifUj1yMPL8Ko0U/O0wS3hVqmc6E0JwXLnXHRpEc9TDuZMIpbh
	 gy3RtNEeMTmOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E61EB410E0;
	Wed, 16 Dec 2026 11:33:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ED6CD4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3452406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V45mV3eI6OxP for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD0DD406E8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=sGFn2UkN
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD0DD406E8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:14 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c566239dd09so18931466b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415212; x=1798020012;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LbjcFKAznweHRgGgX0VjTtglsPL9ZT3eoDgSNrxm1C8=;
 b=sGFn2UkNtZdrOLEvz2fkAtb82dTinpitZwBC50sVoglwSumbqYRP5/6DryOly84Wqf
 yJjn1aaDuQAO1Vv05mgXk68yqde7g6KMvC0bYFX3I5vZdFqpDytT4k4srIPDKGEDsW30
 6/o9CgGtActEtBkjiVto0l8eS5t0IZiEQz6EAbSc4CmUAg7BFKFOsIg3EKR5WLpTPP/G
 +tBz6s/3ppxFt2CqVpfpcVmrkjxZMfSiTjWvfBMuDztauIM1REJP39SSQhoVRjgJoNMT
 Hmq62XcAEEW0SCwV9BiUPAdcxvFkEg8UpDriOUXFkIqoXv2CzoZamgdHUvLpt8ZakxfS
 S0aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415212; x=1798020012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LbjcFKAznweHRgGgX0VjTtglsPL9ZT3eoDgSNrxm1C8=;
 b=BUrGFDSddPEv8CLxzZ7MUmxxWKrCDRq+drxnKMggED3V9uB9VNJQ30OiOk/K40Vbf/
 yaawa5mdhrMrY+v46ATUDrciuAnkuTT2c/FYFrAZ3nWMCpMH8xk4SvzKf9tFf3JIQKQ+
 EUpWa8UkyU6hVUm4gIFkf43phHMm+EZBuYsYginx2Rsa+gfvqmaYJxiT3yWm5NqMj0mr
 1088gF02EGXq5UlDnYmp4X+p+PEdgus8hT05s8s5NYHOTxzVdqkLaZzdTGcE0CQ6QpBc
 JfD4TGRR/5oVmXRkIqvofHT867OJv8iLdVQlbthQBm8I/zOOqdBYe2GpgREuSsQKvDof
 p+hg==
X-Gm-Message-State: AB4q+uFGw5Tn4wJVyTeiKlQH366XyfbQv0tzChGjRG6RmslfZ75C4eRA
 Cd2eg1YGJOYtRURKwNnQQ8M1IFOC67u7hvyIuZjiVa0/C/eofwobAYcZiHHn20Q6GRMkM2lap4O
 fhsoE
X-Gm-Gg: AZFdTZcu5fE23vGm5Y5GEjbjZNQTIGyFKAmhvvKSXSI5tEVUQos+6qo+rU8vOfBdmW5
 5Ue2GJdZBvX6Re1cJrFLEVFzLwiO5r4wErZzV2FJ5uLf7VY2NBIHOTHsON8aQr5h5hjNOVbXZ1C
 8w7pjLPSfVNL34BiaboF/eqLk5Yewt/eCdbWDJiB8JJO2Ud39atHXvwFkHkCo/ottPbG7q+1PDO
 0XGYb/dt4GGXBOivOlJ7X8ayTxp1AZmoelyHLFi+X6K5ayUMlyyIibq6H1FDSxIspqn0lQv47rv
 QrdOJ2o/WpkNARODMjEuMX0/zZu1q4BDM1iaFrKY8OLSBPfyHQA/PKS0BoU1FnF3iIYqbUEg+2n
 b3MhYBYoRqzVx2y/aXlSBLRbEj6x+pCYrZgzZQw7K8u8yFcK6nK9ShXTmKzFuFDepshQ/xMh10F
 eAfsyRVNgwEUn7dnD3x6MjvcByPVaJ3MTNAtnxe5/bCsV+XRQcXqJM4FqR87yPGg01O4zj23hkc
 Y+6QIOr55KlendSTKzhv//WXyZrYUXRD4C43SwnzXgo0Fo4V5sBys9P1NGkSeTYtCpY7RDjcFgz
 RZajc9seVdZoCgyYrlZuTrPMl9f4rfdd+4HrcAntkxBZEWTcWtQiTqSIRo+GbvUJSCEcF2RRR7Y
 mWOrWMt9N/UnHT3ewhj6b4ZTJOsaoTRw=
X-Received: by 2002:a17:906:3e1a:b0:c55:9192:ebc9 with SMTP id
 a640c23a62f3a-c566e638db7mr179398166b.3.1797415212382; 
 Wed, 16 Dec 2026 02:00:12 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:12 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 04/33] phy: cadence: use reset_control_assert() from
 reset.h
Date: Wed, 16 Dec 2026 10:59:30 +0100
Message-ID: <20261216095959.2079218-5-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

reset.h now has reset_control_assert() and reset_control_deassert().
They return 0 for a NULL reset and call reset_assert() and
reset_deassert() otherwise.

The sierra driver had its own copy of that in cdns_reset_assert() and
cdns_reset_deassert(), and torrent mapped the names to reset_assert()
and reset_deassert() with a define. Drop both and use the helpers from
reset.h.

The only change in behaviour is in torrent: a NULL phy_rst now returns
0 instead of a NULL dereference.

Suggested-by: Marek Vasut <marek.vasut@mailbox.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/phy/cadence/phy-cadence-sierra.c  | 18 ------------------
 drivers/phy/cadence/phy-cadence-torrent.c |  2 --
 2 files changed, 20 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
index 9f8a6d8d43d0..d8b2e040c50d 100644
--- a/drivers/phy/cadence/phy-cadence-sierra.c
+++ b/drivers/phy/cadence/phy-cadence-sierra.c
@@ -258,8 +258,6 @@ struct cdns_sierra_pll_mux {
 	struct regmap_field     *termen_field;
 };
 
-#define reset_control_assert(rst) cdns_reset_assert(rst)
-#define reset_control_deassert(rst) cdns_reset_deassert(rst)
 #define reset_control reset_ctl
 
 enum cdns_sierra_phy_type {
@@ -336,22 +334,6 @@ struct cdns_sierra_phy {
 	unsigned int already_configured;
 };
 
-static inline int cdns_reset_assert(struct reset_control *rst)
-{
-	if (rst)
-		return reset_assert(rst);
-	else
-		return 0;
-}
-
-static inline int cdns_reset_deassert(struct reset_control *rst)
-{
-	if (rst)
-		return reset_deassert(rst);
-	else
-		return 0;
-}
-
 static int cdns_sierra_link_init(struct phy *gphy)
 {
 	struct cdns_sierra_inst *ins = dev_get_priv(gphy->dev);
diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index c903fcdb3317..b9f61cbeaace 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -215,8 +215,6 @@ static const struct reg_field phy_pma_cmn_ctrl_2 =
 static const struct reg_field phy_pma_pll_raw_ctrl =
 					REG_FIELD(PHY_PMA_PLL_RAW_CTRL, 0, 1);
 
-#define reset_control_assert reset_assert
-#define reset_control_deassert reset_deassert
 #define reset_control reset_ctl
 #define reset_control_put reset_free
 
-- 
2.53.0

