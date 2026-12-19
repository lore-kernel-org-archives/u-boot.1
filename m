Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD1606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y44O5vNj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ws4PUUVU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28E38410A5;
	Sat, 19 Dec 2026 07:24:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7sr84N4fdwI6; Sat, 19 Dec 2026 07:24:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D93B0410E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665068;
	b=cE+Gc7iIuddVz1W5UOuN0VDS2DDXshsSOVZQ67t7p3lIkX1xo6gzaRllh1KG5A789+BG
	 qVwG6LWn7+kUo40eDZS/lUeKEpIp87YqnEqj61/qKwAbgTGKHJLe0opuKkMfYOlljbYii
	 ib4Ih60v+gydqZMqYO2DMH9fd7tUQ/FTouLgNsj6z8YEtSTEssmyNpdYU5QuVt1NKAzBS
	 vCLTESaba7Jml0wlh+r7SkCHK4LKv0EM9nSLLhdNvQXOh9Ho+hCSOGrXGohad5o67GAjJ
	 27ok9wrnoFHyLzX943mudSmre8tvgfRMKH+pU6nxTVO3BIqvOfGAP1xKwU8nImxdTyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ROpc7FSRD3lMvEbLhBdpZx1jdadjm3MzeDkkBWyn0LY=;
	b=L+764LCSRbonpJ7qNrO2WYtF641MVqVhRINv/mMh2Tj4ipFu9P8OTh5oy2/z1C+8cIg8
	 rfkoEqKsPe6VnacKv91p3SkEPB9AdPOaW8HshFkZ+ogrQVDL9aYVIUCzr01U4EQPk80dI
	 Vjltr4DJ/x4aLFIIkucfx0u2kxp5uaSvvBBpCSPnG16MvPUK0Kgg/xJdf2PeG6QIh76m2
	 nDw+81+OFuPBAdrFcERaBZ/owGoCI42SThXYPZssD7LAMswJsCVy0C1OIfLRiGgDLGcmM
	 snuZbumvT5y8gjHe5HS2gw3hz0j1mD+F0dmKhfB+REimC/Zdkjt0nBlUb88OLCCCB6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665068;
	bh=ROpc7FSRD3lMvEbLhBdpZx1jdadjm3MzeDkkBWyn0LY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=y44O5vNjouPTj2hLXClUpBjUyOS74WGDAUd2cG+KFkw4E9N3R8FGwmTHAeSBBSfEM
	 0n7C/QqzU+YbVCr4GvMnwEk4kw/zr/TEOl9ncPuWfVXXglRDdQQW1Gs6J8d4TlAcQu
	 jPKUIsSaj0qsVI6D4Gwl/iXyYvN0+H7ANslWTVTQLqHY+LS4deTagE5flOljW2Wy4o
	 dWC2xXlZ6L/vgV0nV1/HApF7bfoRTsCAw8I40ZFQfMCpW5tukyVgGEoYpJyU2coNtl
	 5pJZ25uV/WHph2lOxdlVzS1IQhah7KC3I5euGsnKGy+F46khTOQcv47FW06afG/Ie/
	 y4cPnDA/lus+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D93B0410E1;
	Sat, 19 Dec 2026 07:24:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD9119DF
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:24:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB2F2826D5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Nzk8p7oloSq for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 01:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4EBC82668
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Ws4PUUVU
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com
 [IPv6:2607:f8b0:4864:20::62f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D4EBC82668
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:24:49 +0000 (UTC)
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso17917875ad.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797643489; x=1798248289;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ROpc7FSRD3lMvEbLhBdpZx1jdadjm3MzeDkkBWyn0LY=;
 b=Ws4PUUVU9gdQhJh325CPDPJLQPp+NDOvzLCO+3NJWyB60hk57K8LoKCnOZLoA9w3ob
 nR+rR66lw7vF4MwTwSnb1v07QSaK6iaPM0gu5PTLc1ZeeR0MXKCKvFNuC7v99VXdFVMJ
 YLJWquGaAv+mLwiuMRgqniunt8PJJGdRevVvlapFQUkXXQIgW2LqySfTkmLs9gWj89Ee
 aDBB6pB4WsUr/mGWN+OF4zdvj4h6YlfK7pK4eBOJmNQv+O51SgUs8rIQ3tZNwrT3nwCF
 YZSz5GES/x9sSFkm6UfiouezP3T73TX3LhXxjD4+k1BXtL7xwcl/2onmI01QZrkK3YZ1
 Zltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643489; x=1798248289;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ROpc7FSRD3lMvEbLhBdpZx1jdadjm3MzeDkkBWyn0LY=;
 b=shC1AmX+n6tLgmRZLymLBxkc4dfOPQmOzvyMJVcVIbE4vP5Sc5jxcOgO0JdVT/5MWf
 5yLhk9GL2pyuAM6AAjucyqP6PqzydK6oe9EX8GoAnscyhTRkLvsJQcmWfYQSmwAVxbvJ
 f6hEk7g9SrnIltAgXAqBsdbBVdREcKSqjwRX8jw0zQ2REx8dDAKqs1g2VoQRZw/0Sa+X
 4tY9Z6jBnLa74TXEra2vxbLeMRHNOOoNFwJEcfPVR7YLtxZ2xtNQX2LQ9vlsV5hILq1i
 8WZX3gReO8I1Kifi8/znb6qAy6W4IPjhWdrnk+TNChdbOsmGuoyDhHGJI+lyD1JD01+p
 0E3A==
X-Forwarded-Encrypted: i=1;
 AL+hErHQVtbdS5FqJtyEIXEr2xMoL4P57UxvtfwEIwuPhTRN6AdCSxpadJ0ydEnYw1gG5pc/2vqap3w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGs9HLuB6LG3EMZ5zvjAiN6LWJLefbcDxffIufNqFgqTxxAl73t
 HaiNMUBzCHJjKdDM6WFxwZzdSxeOeKZFESULVziuTN6yE6aAIiv8PRORZBTBmoARp4I=
X-Gm-Gg: AZFdTZc8OQcoLgRq966uvdPFw5hbvJFm+XdbytTzu/zPFHkTYcCFTTtNZgBlaAHAX29
 f6gQi5Pp9dhKn9m4wdwhbw65oFlkot5BwntAKCGvc7E0vxUexCiGPGXIn5+b3oQrUVf9Tyj3C5z
 VyQzlWC854Jiv9vP7N9uezuye0cEQ/y5hffkPSZfIHorjsjYI3bpphnoMnyhR2gMHrmbEzYLOE9
 BJRCpnhFrN6m864vi88W/eOJqZdSDGhy4m8OkIApA1weZG9DvPyBnRW0kZDvYaaaOz/2JYnhSRN
 aQxa22/1FO/lh0X6Xx8x3izJFsuJjPgMKfDg/9xRM5t0XwFOqup73J4m94t14QvAcisVsnaeVJE
 0TQXxed1IB3JlSwuaGaygRCqX8KpNssyNkqVw+dkcnJErD81OEllGqMyDQNUX9BsmgqhKv82raU
 OR2nwc/aT6kQaR6OFFCDAVUQNk3OccpGZlsWWBnKj36MVTKuMorkUSRt15mLbAxDB8KCPUh2oN7
 7LnCxRqMJ5gFo4spPgTNyBWVzRRiAG14nc/yj8QVJyzrBiQY0pwqI5LC/6PFsS0sEOWwZIYP3bC
 nMv8wduvnXUdqrZNDfPNYw/KRjtEFWuJaHv8XMyg9rp/5Xn0F2MXzO+3EgvM6Wonb3LvjbYGpKQ
 3Tg==
X-Received: by 2002:a17:903:458f:b0:2f5:1b84:b241 with SMTP id
 d9443c01a7336-2f58d2149ebmr2102455ad.56.1797643488705; 
 Fri, 18 Dec 2026 17:24:48 -0800 (PST)
Received: from morise.home ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a4fef5bsm1584095ad.31.2026.12.18.17.24.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:24:48 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Aswath Govindraju <a-govindraju@ti.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, u-boot@lists.u-boot-project.org
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v2] mmc: core: disable UHS for forced non-UHS speed modes
Date: Sat, 19 Dec 2026 09:24:26 +0800
Message-ID: <20261219-mmc-uhs-user-speed-v2-1-a199c0d27298@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-mmc-uhs-user-speed-ffa253466a7a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797643336; l=4122;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=9JOQhuOruxaeqA6UMHBDbhUbenzL+OEw5DoICCfJlHs=;
 b=ZQbaYLf7L4CfVzBtzvFQzDXvEayLPMlqitMl2bzdyAMQJwXvgdIjsfqSYaTW5/BlpLe0AgL0y
 kxQrbcCzNFQAcCKZsTcYhLgQJM9b+mtdqe7ttXSqodhZ4GyxLEtWJaR
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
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

UHS negotiation must follow the modes allowed for the current
initialization rather than the controller's static capabilities.

When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
mmc->host_caps to the user-selected speed mode. However,
mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whether
to enable UHS, so it may issue CMD11 and switch the card and host to 1.8V
even when the user selected a non-UHS mode.

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
This patch fixes UHS initialization when a non-UHS speed mode is forced
through CONFIG_MMC_SPEED_MODE_SET.

When a non-UHS mode is selected, mmc_start_init() filters
mmc->host_caps accordingly, but mmc_get_op_cond() still uses
mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
result, CMD11 can be issued and the card switched to 1.8V even though
the requested mode expects 3.3V signaling.

This issue was observed while debugging UHS mode selection on a Banana
Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
made the mode selection fail. The fix disables UHS negotiation only when
user_speed_mode explicitly selects a non-UHS mode, preserving the
existing behavior for boards that call mmc_get_op_cond() directly
without mmc_start_init().

Changes in v2:
- Move host_caps initialization and user_speed_mode filtering into
  mmc_get_op_cond() and use supports_uhs(mmc->host_caps),
  suggested by Tannmay.
- Link to v1: https://patch.msgid.link/20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com
---
 drivers/mmc/mmc.c | 54 +++++++++++++++++++++++++++++-------------------------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
index f9110c365fb..2fb477b31b1 100644
--- a/drivers/mmc/mmc.c
+++ b/drivers/mmc/mmc.c
@@ -2970,12 +2970,40 @@ static int mmc_power_cycle(struct mmc *mmc)
 
 int mmc_get_op_cond(struct mmc *mmc, bool quiet)
 {
-	bool uhs_en = supports_uhs(mmc->cfg->host_caps);
+	bool uhs_en;
 	int err;
 
 	if (mmc->has_init)
 		return 0;
 
+	/*
+	 * all hosts are capable of 1 bit bus-width and able to use the legacy
+	 * timings.
+	 */
+	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
+			 MMC_MODE_1BIT;
+
+	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
+		if (mmc->user_speed_mode != MMC_MODES_END) {
+			int i;
+
+			/* set host caps */
+			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
+				/* Remove all existing speed capabilities */
+				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
+					mmc->host_caps &= ~MMC_CAP(i);
+				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
+						   | MMC_CAP(MMC_LEGACY) |
+						   MMC_MODE_1BIT);
+			} else {
+				log_err("bus_mode requested is not supported\n");
+				return -EINVAL;
+			}
+		}
+	}
+
+	uhs_en = supports_uhs(mmc->host_caps);
+
 	err = mmc_power_init(mmc);
 	if (err)
 		return err;
@@ -3062,30 +3090,6 @@ int mmc_start_init(struct mmc *mmc)
 	bool no_card;
 	int err = 0;
 
-	/*
-	 * all hosts are capable of 1 bit bus-width and able to use the legacy
-	 * timings.
-	 */
-	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
-			 MMC_MODE_1BIT;
-
-	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
-		if (mmc->user_speed_mode != MMC_MODES_END) {
-			int i;
-			/* set host caps */
-			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
-				/* Remove all existing speed capabilities */
-				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
-					mmc->host_caps &= ~MMC_CAP(i);
-				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
-						   | MMC_CAP(MMC_LEGACY) |
-						   MMC_MODE_1BIT);
-			} else {
-				log_err("bus_mode requested is not supported\n");
-				return -EINVAL;
-			}
-		}
-	}
 #if CONFIG_IS_ENABLED(DM_MMC)
 	mmc_deferred_probe(mmc);
 #endif

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261217-mmc-uhs-user-speed-ffa253466a7a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

