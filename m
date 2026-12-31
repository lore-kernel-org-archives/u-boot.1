Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D821A606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 01:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BILX4xlQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eo+06ww+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3480D60702;
	Thu, 31 Dec 2026 01:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S98UiCdhd3mi; Thu, 31 Dec 2026 01:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 63065606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798682198;
	b=a4oK/TDrwOEAtTkF37NTpMQ6ZUJCCcshyjhEfLEdhNcRXJVVKJVr65/2mxXPKiaNnIF0
	 Fv0PdAyVS+f2w//Jj7mRLUlqrTEuJAdafSvXn3Jc8FsXqij3e/2zOla6+8IHw2phESu84
	 Sajafo/JszJ3Hwdxg0c8s/0/3ya1OUto/XCrHXTQPHN4V+OdFuPJGLq7WUn+0WACuV6sM
	 1IvLe+6NYf1tbY1ES2O+9ru7k2pAewwTmGZUFCM4nXX+uGvznc+b7GUwaAchYa6Nm35PR
	 Hmr8GO7vKplCyV2HChog7UG6ppc6zNGF8efHXVpPN7BvtrzTNEtw79bWKlWtRoIgZcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798682198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=m+XXuHzMC4rhL1eCFYbzORa2WOmBOUp8cpA6x1zqhF0=;
	b=RgWGJ6qOh0YmAokEfqeXVm1KSLVdaM1yQOIZEaV2FgNT5YyxMsx1BTFC/YMCkrw6/Lb2
	 HJCVmPUe2bvslMsHuCefFFcd13vbCTsqh1oTJQ3t1gw282akcRnLBIqTVMdhQ8B6BCYfS
	 91ZQv5NWzIzenQ4gzs5NLuGZXFIFgb2Y0HA8GGrvsq586MXfDd/KlfwwdjI+KuEv6KwtO
	 rA0b22euk/UmhXeiucSCMsHk5WiF4gddtsEyf+SzW9aXprLPIoaooFwDrHpW1XHPigQwQ
	 /AR3XaZkarQYy9ZKhZ+IPKuRu627Ox3jyvt/U37pBwgC9NduMKaaPyyMuAroWwGWrIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798682198;
	bh=m+XXuHzMC4rhL1eCFYbzORa2WOmBOUp8cpA6x1zqhF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BILX4xlQgTWO5eAQ5vOaK9LxSsvRyz5dQhjSMSfp7OD6nyeuoPZf1/SECkZKKOS+0
	 czJlCc+Z6CiMWSsbbc0ZZ7xaLkltchcAiFjOVQWtL7aKaGTn2fH4jSItfd1lk2PoIc
	 DP410z9Sjaf2kDcXyBcJN7zZ+GywQfHZsGoBL0igRnNAeKfn5sn0zrIErQZ+z9fRwu
	 nDlJtzrPJDrzA00rWLez6IZBg2Ysjc3n6WoBvoyN0d2911byW7MFWHvK4+9ubhGXJX
	 Iufrj8BzqoTEICvBWsYf4j6Yh8n1QGv+5KM4+qLVPFULb7kHuj1cfzxwTBzcVH5Fcx
	 XVTq4SNFpBB2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63065606F3;
	Thu, 31 Dec 2026 01:56:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 187203D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 058BC80B3D
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUH6vqIN3OsE for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 01:56:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 368C58085A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eo+06ww+
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 368C58085A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65AA241286;
 Thu, 31 Dec 2026 01:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A7C1F000DA;
 Thu, 31 Dec 2026 01:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798682194;
 bh=m+XXuHzMC4rhL1eCFYbzORa2WOmBOUp8cpA6x1zqhF0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=eo+06ww+h1YYHRr24izIuO1aytvMAzYBw04ChYdTruCEHk7sbEQ2s3ZIlOBaf71x4
 CAyk3Pl0oSsGJrWTse5EgaXXIyZEBgIHGvw769FwOOTMb0f3LEXVvqAHp3Z2SDXoPk
 TvtWPaWCW4sOh0W4yyLTTcW9waXlFx+EKAjl0L204ao7NPpxSDWECyO+F6hk6NUxR+
 NjnrgOdX9hfe+0B/i+Af/PZ+bMVqGsOUNUTFgR3CiaOMrnDnUgb8O+MtXU65smDmsy
 2H4mWYnBI2oYAQAMXGp1JX9TntBS/Px3OWpBhqhLBh9MbImUuzKKaQlSt4jPzhr5zD
 TFzwPdjnV33TQ==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 31 Dec 2026 01:56:19 +0000
Subject: [PATCH v4 1/2] mmc: spacemit_sdhci: Improve voltage switching
 diagnostics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-05-spacemit-sdhci-voltage-pinctrl-v4-1-c34aa16b7d32@kernel.org>
References: <20261231-05-spacemit-sdhci-voltage-pinctrl-v4-0-c34aa16b7d32@kernel.org>
In-Reply-To: <20261231-05-spacemit-sdhci-voltage-pinctrl-v4-0-c34aa16b7d32@kernel.org>
To: u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, E Shattow <e@freeshell.de>, 
 Guillaume La Roque <glaroque@baylibre.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3318; i=dlan@kernel.org;
 h=from:subject:message-id; bh=sTSzgtcKxjf1YQ5mKf8JHtlvDdyG0UUnhd5t+2mpky8=;
 b=owEB6QIW/ZANAwAKAaBK4fX0em49AcsmYgBrNbZKJTc6SMW5CRL1yIVzd9mXN7b3ogiGnttST
 IYGWJu6UO+JAq8EAAEKAJkWIQS2ZyP/G9hnsy5YevSgSuH19HpuPQUCazW2ShsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI2NjcyM0ZGMUJEODY3QjMyRTU4N0FGNEEwNEFFMUY1RjQ3QTZFM0
 QACgkQoErh9fR6bj3xWg//YFX/0ahLl2plpGM9MUh9B09K6LFA2gPreReM2hOH7OyzBsSi2FO0B
 hP+EyKJiRAS0NEi+5oOgWZj4+WGMOf5HfXgDKjqmTQvviiH8ZseUS5YJ8ZezpCtQanky98Hx9J0
 iTF2mF92sYMg4xvjUhPE3KGoW5QW6CcMhUspQraTkxAdh5+nPEdvDuyrRMg/rtu830UxNQMMk4c
 bX5t0IRzg7idbZ2Jb2BJcbHdGQRHBI4P1hXwogw43tZXPTO/4WYGD+JJNvkE6R0BDHCp6cpS7dM
 RSb+Nzbz9FimZS1XouPRHpe54tsLBeRYjM6jczdkT2lS9FA0EM9GoHZoo9dcZRvUDRAmlALjORJ
 DUKqWO0njPo/6++BQp61eyygSSedt7LO8IC5FhEhVdLWARWpqQGz30BbaeVxbI73skomPYiM/Q6
 TM/8t6gkI6qkPqxXg1ZmvshbHBqq8dcXz47WWYT4+fES2JUNUwiPFDoMZMB5zU4bbzRQW72DxnU
 Mf4u6HHca0ofYVbutOdWZ86FspzUdOLqae3ov1JnZ3KB5ByDj0nNN+wD3q3Djc3ziImomXihLPQ
 yr3B1aqo6DWqGWSNjKbNYNDAGZ6E1C0vEgW41JxC90yObLHTAO8E81k5YhQcAZJ79LXjGiQkn/V
 Cbpu/DRPj99yus3bzmluACbPf0ES3w=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anand Moon <linux.amoon@gmail.com>

Improve error reporting when setting or enabling the VQMMC
regulator fails.

Refactor voltage handling to determine the target signal voltage
before updating the regulator, and report failures when the
SDHCI voltage-switch bit does not reflect the requested state.

Keep the SDHCI host-control voltage-bit handling specific to SD
devices, while allowing the VQMMC regulator to be configured
for other MMC device types.

Signed-off-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/spacemit_sdhci.c | 73 +++++++++++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 31 deletions(-)

diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
index 35f6c0a7cd7..612e331e31f 100644
--- a/drivers/mmc/spacemit_sdhci.c
+++ b/drivers/mmc/spacemit_sdhci.c
@@ -226,11 +226,18 @@ static int spacemit_sdhci_set_vqmmc_voltage(struct mmc *mmc, int voltage)
 		return 0;
 
 	ret = regulator_set_value(mmc->vqmmc_supply, voltage);
-	if (ret)
+	if (ret) {
+		log_err("%s: failed to set VQMMC to %d uV: %d\n",
+			mmc->dev->name, voltage, ret);
 		return ret;
+	}
+
 	ret = regulator_set_enable_if_allowed(mmc->vqmmc_supply, true);
-	if (ret)
+	if (ret) {
+		log_err("%s: failed to enable VQMMC: %d\n",
+			mmc->dev->name, ret);
 		return ret;
+	}
 #endif
 	return 0;
 }
@@ -239,44 +246,48 @@ static void spacemit_sdhci_set_voltage(struct sdhci_host *host)
 {
 	if (IS_ENABLED(CONFIG_MMC_IO_VOLTAGE)) {
 		struct mmc *mmc = host->mmc;
+		bool to_180, ok;
+		int voltage_uv, ret;
 		u32 ctrl;
 
-		ctrl = sdhci_readw(host, SDHCI_HOST_CONTROL2);
-
 		switch (mmc->signal_voltage) {
 		case MMC_SIGNAL_VOLTAGE_330:
-		case MMC_SIGNAL_VOLTAGE_180: {
-			bool to_180 = mmc->signal_voltage ==
-				      MMC_SIGNAL_VOLTAGE_180;
-			bool ok;
-			int voltage_mv = to_180 ? 1800000 : 3300000;
-
-			if (spacemit_sdhci_set_vqmmc_voltage(mmc, voltage_mv))
-				return;
-			if (!IS_SD(mmc))
-				return;
-			if (to_180)
-				ctrl |= SDHCI_CTRL_VDD_180;
-			else
-				ctrl &= ~SDHCI_CTRL_VDD_180;
-			sdhci_writew(host, ctrl, SDHCI_HOST_CONTROL2);
-
-			mdelay(5);
-
-			ctrl = sdhci_readw(host, SDHCI_HOST_CONTROL2);
-			ok = !!(ctrl & SDHCI_CTRL_VDD_180) == to_180;
-			if (ok)
-				return;
-
-			log_err("%d.%dV regulator output not stable\n",
-				voltage_mv / 1000000,
-				(voltage_mv / 100000) % 10);
+			to_180 = false;
+			voltage_uv = 3300000;
+			break;
+		case MMC_SIGNAL_VOLTAGE_180:
+			to_180 = true;
+			voltage_uv = 1800000;
 			break;
-		}
 		default:
 			/* No signal voltage switch required */
 			return;
 		}
+
+		ret = spacemit_sdhci_set_vqmmc_voltage(mmc, voltage_uv);
+		if (ret)
+			return;
+
+		/* No voltage switch for Non-SD devices */
+		if (!IS_SD(mmc))
+			return;
+
+		ctrl = sdhci_readw(host, SDHCI_HOST_CONTROL2);
+
+		if (to_180)
+			ctrl |= SDHCI_CTRL_VDD_180;
+		else
+			ctrl &= ~SDHCI_CTRL_VDD_180;
+
+		sdhci_writew(host, ctrl, SDHCI_HOST_CONTROL2);
+		mdelay(5);
+
+		ctrl = sdhci_readw(host, SDHCI_HOST_CONTROL2);
+		ok = !!(ctrl & SDHCI_CTRL_VDD_180) == to_180;
+		if (!ok) {
+			log_err("%s: SDHCI voltage bit did not switch to %d uV\n",
+				mmc->dev->name, voltage_uv);
+		}
 	}
 }
 

-- 
2.56.1

