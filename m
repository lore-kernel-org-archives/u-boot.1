Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D325606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 01:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qjqXC/Rr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0KL4fwK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1BD060726;
	Thu, 31 Dec 2026 01:56:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BS76eVdrdFA1; Thu, 31 Dec 2026 01:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 381C86071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798682201;
	b=LJgXbuchIX2Ix1is9CefTeT6MJZskA/4R2f1YlCVvtLxmopX5767xv3OGyOQHtMte4ej
	 mY37Y0fmnV0l0gsi3SVi0cBOue6PkzGibz+7WmZHUBqlDk1XYhFeUHnC5vHjf3/6kem8r
	 py4RSGsEP9LtwvZGcbdv9OD3z/c25qosY0wQIlsjKyxmCCmfVyWFSLxQiP6LRYGyGXs6B
	 ThWxeLNdGbE7vIdLficwyyyJ1LMW3cCm8zdm2zqGG9TzYn/3forLu+2Xwq0s2GLuTf6wP
	 FCl37Jtt1+p0SCSF/y35QLQcqzXMKaqRz4L95+1zimVm/Mwi3uj4T7pEvihRBG+kgZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798682201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yYRtIUBBh3v7KtP3aKWq5mhBZ53qwqmd7RlUW8TdR6w=;
	b=sm/OjYRVgc4Jx3bW5Ml/fUz7LppPh7L/+KcMTrI+Jnr0kk9Nj8mYBJpLl9d4lZoi4GPQ
	 r49rzXc8FKOdk+NEQEMAuEwY+bVKvEDo8Kc3wJ4/Id8hfyLWZJLvQR5pPAkIZLGiXV79h
	 v/mDPeTfWPqisCcegXLhLUhMy57ksDNKBLhJi8Zsaxlz9ZEfH7AwxL9Pi1+m5DUP5ZTdQ
	 J3Kg8rOfxjZy8mZPFFI9sWQLe93F/Eo3NwMHSbpwQI44+OShMQFS3RbhR+MHbfP1fYpmM
	 raxtNtyMO0Il3A/2XW0PPCynj87YTT/+yHf1IMuesygGNJ5bnwuTZP/HrAJtrBpIbnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798682201;
	bh=yYRtIUBBh3v7KtP3aKWq5mhBZ53qwqmd7RlUW8TdR6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qjqXC/RrrVoA9B3+ZDqJN9owOsFPJTaR4CQ4a8566+QFIpPwyts1GJS5jA2Q1Je8B
	 KwEuM9zEFVFoXvYfgZOjvYzo/12/96BPQVdTko/W3sEdLCxFMgvt0Qj7DfXqSgO65V
	 jSh4CDyWJ0tXMqSDG20yiE7QoUlRqN/UkTNVdfS1VXsdVkjWy4De7TIbyrvYfagM2e
	 1DKv8TTmAXOBz3xXWjtpRKUw+Smra5vARO3N6K+uW82DbUOZXYnsk4Rn3Jda9R2rnG
	 ZPQagREEP0B1KnA/x9kR1mAgc+5p6OBL40tkXUT7p8MKf07RU0BZo92rUmR+DfI6gb
	 oBNSJELqaQ5jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 381C86071E;
	Thu, 31 Dec 2026 01:56:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C4A4B1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A67954007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WcQhLCmpdni for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 01:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C20DF4005B
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=G0KL4fwK
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C20DF4005B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A396B4455F;
 Thu, 31 Dec 2026 01:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F821F000DA;
 Thu, 31 Dec 2026 01:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798682197;
 bh=yYRtIUBBh3v7KtP3aKWq5mhBZ53qwqmd7RlUW8TdR6w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=G0KL4fwKwJ5Pt5OfOcH2D+w6DuSzPmn1XJDwpNUp5sv7tu4iMsSXulicmQ2vhWUwb
 VMLWioDGYsRStHIOmO4soXaCQzA1OfJwJy8JzhunCP8Iq13rAZ3qenDZamwxJj0SVn
 CBriDK3BHufidukgGg69r+YtQqqTTCPz35T094DDqH7Rq+MkMWF5pzbawlWUj2GZ/n
 ueOdAiEjmmA34XbvyPghCVZSVe9j31ongVUfjxojDUOWurqLq5/8ADFkt1pmueJFNA
 214zzuaNlRx9kY2DTdaoqF2MoJpKT+GQkA53iGHbTtFcU64L5ZdacLjsycG1mWzdwv
 XLYiuEGrVcLgg==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 31 Dec 2026 01:56:20 +0000
Subject: [PATCH v4 2/2] mmc: spacemit_sdhci: Select pinctrl state based on
 signal voltage
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-05-spacemit-sdhci-voltage-pinctrl-v4-2-c34aa16b7d32@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2724; i=dlan@kernel.org;
 h=from:subject:message-id; bh=7hy0HjV/1FeWYC7NhEQ8edWl0JMteQ2yviUqsyRo3Qc=;
 b=owEB6QIW/ZANAwAKAaBK4fX0em49AcsmYgBrNbZLLKe8L4Fd4RQowvn1310/E5Rmu4undgRx0
 dsMHikpWwqJAq8EAAEKAJkWIQS2ZyP/G9hnsy5YevSgSuH19HpuPQUCazW2SxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI2NjcyM0ZGMUJEODY3QjMyRTU4N0FGNEEwNEFFMUY1RjQ3QTZFM0
 QACgkQoErh9fR6bj21HRAArAuMQCxIZJzRN2sn4H0TkN59WdJZUVu5bV4Zp7Pqh/Mb0Q86Yew/s
 WwrHVd07ZXodMzhvBKAUcA6Yv9fYLQbjc0ek6irKsaKh/NL7ujVD6KkDxLfi4tTmtmln8GmzMfh
 SQT0J1zXlB0I282HSsU84lV9GLw2NzXv2B/yzSzqNr91gfujsepWS0S0oifBX6JJDIUkzzfzxf/
 wI5KczZUaUuLyyCtGIs571ghz7mlvwKxjMPEiHro32SJtW0ogdbQclI+ilE5TA/YZHjJ8KsFB+x
 /1g86+5a4lZKeWomJgJj1vl9yky7IxdHTRYXjdFhrsm5bGFOuvLQDyONN+qKMIIi+Q8rD0KiZU+
 K2buvQ6MEQReH+nASaDg/6KkRx9TGZZ+LqBIHiMh/Vz18FL6Oeq1/njwCWKwxTHmDgtaH99zMsI
 KH9ZC+fk6BdwhpJ5DtcV9rANQQPIJeOtJZg9PsEz7WpRi8tmA1zzXni5DGIBz87o8xrX7M9cDvd
 DLS1jm7iz4Z1FtiqclAp89oL+X1V1APP3CLaAOhJdemVujyGXCnXbgF7+HiEC8c4hQ4iDYFj5vo
 fFEncl56PwSH2HetPrXyoSqJYG+1aQWOfJZGWk7grYWj2hqdiV8Ta58A2ijXAWrK2AXB4JCW5/+
 y8iFYyyIjAoEv77vabeh88dtiz5DSY=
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

The default and UHS pinctrl states describe the electrical
configuration of the SD interface for 3.3V and 1.8V operation,
respectively.

Selecting the pinctrl state based on the timing mode may apply
an incorrect pin configuration during voltage switching and
does not account for UHS DDR50 mode.

Introduce a helper to select the appropriate pinctrl state based
on the requested signal voltage immediately after configuring
the controller voltage.

Use the phase-specific PINCTRL configuration and report errors
when pinctrl state selection fails.

Signed-off-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/spacemit_sdhci.c | 46 +++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
index 612e331e31f..bc86a9f7473 100644
--- a/drivers/mmc/spacemit_sdhci.c
+++ b/drivers/mmc/spacemit_sdhci.c
@@ -335,12 +335,43 @@ static int spacemit_sdhci_wait_dat0(struct udevice *dev, int state,
 	return 0;
 }
 
+static void spacemit_sdhci_set_pinctrl_state(struct sdhci_host *host)
+{
+	struct mmc *mmc = host->mmc;
+	struct udevice *dev = mmc->dev;
+	const char *state;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(PINCTRL))
+		return;
+
+	switch (mmc->signal_voltage) {
+	case MMC_SIGNAL_VOLTAGE_330:
+		state = "default";
+		break;
+	case MMC_SIGNAL_VOLTAGE_180:
+		state = "uhs";
+		break;
+	default:
+		return;
+	}
+
+	ret = pinctrl_select_state(dev, state);
+	if (ret && ret != -ENOSYS)
+		log_err("%s: failed to select pinctrl state '%s': %d\n",
+			dev->name, state, ret);
+	else
+		log_debug("%s: selected pinctrl state '%s'\n",
+			  dev->name, state);
+}
+
 static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
 {
 	struct mmc *mmc = host->mmc;
 	u32 reg;
 
 	spacemit_sdhci_set_voltage(host);
+	spacemit_sdhci_set_pinctrl_state(host);
 
 	if (spacemit_sdhci_is_voltage_switch_cmd(host))
 		spacemit_sdhci_set_clk_gate(host, 0);
@@ -362,21 +393,6 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
 	}
 	sdhci_writel(host, reg, SPACEMIT_SDHC_TX_CFG_REG);
 
-	/* Set pinctrl state based on selected timing mode */
-	if (IS_ENABLED(CONFIG_PINCTRL)) {
-		switch (mmc->selected_mode) {
-		case UHS_SDR12:
-		case UHS_SDR25:
-		case UHS_SDR50:
-		case UHS_SDR104:
-			pinctrl_select_state(mmc->dev, "uhs");
-			break;
-		default:
-			pinctrl_select_state(mmc->dev, "default");
-			break;
-		}
-	}
-
 	if (mmc->selected_mode == MMC_HS_200 ||
 	    mmc->selected_mode == MMC_HS_400 ||
 	    mmc->selected_mode == MMC_HS_400_ES) {

-- 
2.56.1

