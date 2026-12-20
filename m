Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E95606A325
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 13:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R5kEdSo0;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=KM/1494K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 274BE40A61;
	Sun, 20 Dec 2026 13:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5gOX8I641PhR; Sun, 20 Dec 2026 13:40:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CFF440982
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797774041;
	b=hCZLDBiQoPpsVgnBRGICXMot4bgWyHW4TZLUVC4xujmomIIIMdYLqIiOiMs0K4zqwzuY
	 IRmF9tEqPzjTk62TJiP/553Dn4kOnodw6sA1lyBkndfYhdzRrZ5Iw9zabNYcBIqZ9wcBU
	 A04rkWZ3rpCqOxJhIjtcgEOw92UjEapb1SCm7ObN42O/zcE2Bi9YZcHp8wVB0H7bp+enU
	 NfawVpd+thEiFs8T4n9zqkKBHb8uPomwniaFKboDo0eWmL70031nIu/YpS4IT5f3JpHCN
	 oAvUWt7XQ4PTZrbYHyB1+yHbyeWW8tjlYR6acJxedq1Unbn++aXw/Lv3fzO9dfJIBtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797774041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-OQ-MSGID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=OKcSBsmtC1GLvwpeHJ3Gzhua0F9SzaTgGsZi+owVVzI=;
	b=Pje1WZhrDVXjeoe6aBbv0kss2vQGPdWaIjfNu9HOh90dfK00zEVULVnuZh339A0DC8VO
	 2Dry3WUZkrzetfq0/BkK7qJxdndwp/E9SpKBO2BUBF0cJ5FnYdhQbFYlCmma4XxT35xny
	 d7gOmaT/5Z9NiUl3owwgiwX9eXEbVZAKGWfDel6UGayV6Jece15L7OlwnV50L3qUd3yxi
	 Pst68exwhFBnKhZDzC8zYr3vZo8LO3efzYGnsE4GMZklvw88Vs9MKGLnZcfExKaZ/VZyP
	 CttwVUemzLW5th6ZrHGB5UsI329tS73PGEfglkf8Pe2ksJKksNExo7D37eTK8wD+npw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="KM/1494K";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797774041;
	bh=OKcSBsmtC1GLvwpeHJ3Gzhua0F9SzaTgGsZi+owVVzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R5kEdSo0U7Oe//WePTgqf5I0CIagTvo264rKqKH00FkiFNk8OKxXHADz0+cQHk9UI
	 gU4hjaEakLIcRgt8MrONcrLSPvel2BpBi95Cf+gKWMma1HQVnOFh+9snWYRWfH8uAI
	 rORMsF88BeWTSP8fffpyPkCYiZ3ZoGUFV374ND3mqnpn+YcuK78lRGKrLeLsZdE5R6
	 g1PEWnQUlvxGonllbLyWZW/wrxf/Sd1wtuneNjuyMz8PFyJ10fD505eN/S167Nb8iU
	 pqtHxwydtjX0397pKdl4s3/mxDCvMYxbpTaamj6rpMMkP5Lx8pDfOm7JQdUqt4p+tN
	 7FsGViRP7NCKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CFF440982;
	Sun, 20 Dec 2026 13:40:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FE8C9DF
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9482340A0F
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TL6ZYXgRjJZa for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 13:40:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 398D340904
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=203.205.221.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=203.205.221.236;
 helo=out203-205-221-236.mail.qq.com; envelope-from=fragrantorchid@foxmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256
 header.s=s201512 header.b=KM/1494K
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com
 [203.205.221.236])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 398D340904
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1797774033;
 bh=OKcSBsmtC1GLvwpeHJ3Gzhua0F9SzaTgGsZi+owVVzI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=KM/1494K+J6LQy5Cnlr8Xm8JDQn7UygRjuZRSBJIuU5lBX6KUk9HTbPNd/TQNqIG5
 ham8AOCnPfKq75BzVoYu5rSgs2RDK6aUrqFkz/qyXv3Gz41mUCJoRN7c1g4Q54fAbf
 O7DU0F+z0R2S7ZEBkjd/2j9cMu93RSQSydFLcSqA=
Received: from [127.0.0.1] ([223.73.111.24])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id A1DA505C; Sun, 20 Dec 2026 21:40:29 +0800
X-QQ-mid: xmsmtpt1797774031ta805r37b
Message-ID: <tencent_9676F73B31D4345CE0796D9A27714307A207@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfrC1NVhHwrx8w+qxLCPW437ESSOv9S0IWAl/BB7DQ+boqV2EtFn
 vsrrPmACU+4ppiSTNFl+ZtHOrtz/gIXhXThu5E/6vWbDTxVSeoIrkDkxHgFY/yuHGxFA8P5hr2MI
 Vw75bhNZ/VO4rZgHJhO6eWskqJDmQAPEDTns2yBRfjnfT3RKGhuqjE1VuRC5uMAi1P2svkaorZ+0
 p6g1x+JPhCBmwAwLlIbtZqzT7A+gpF8R03QsLxV5h66TKkZH7vEGZDSofzG1/+lxnhFeC/iFjlvy
 QqGVzEyDtwowlSJIrWgUgWLk75YpbFRfd4gcEYelyG0FrommJew+BthUYrYQIRbh3FScQWtE125a
 bIMP8WfEJcPB1GcKaoTMZB4nhvrCGXn5+YloQekS1dIs85Qk3qsNqxVW3XwCw9pAMaKB+J0JNmVt
 17PTSDDlmCmaZt4vGZIeWrODOAW67/3U86CEfkgWHcf82a3O7PIxdfLPmaMU8Ycgnt2DnajveAAz
 TuU1QHEj8N45MrGLQvAeDivdxPNH1WSaxDCExwxYuxx7t0tdgg67mCglaizzu+9cLY6kN8zmf76/
 q0/WNKPKZyr1pgQ7pz63ph+ECxEzx4z21AF2CT9JQAeV480BZg4Z6vCFqpQVmwnz449U7ygJ2OVq
 9HvuSNdO4XSPCNv2VYI8KHsWp+yHWXf2ENxdgYIyKNB2AncI2FBID/VJJkPSnS5Chjs4/5IcBbhN
 mdLhQ0aRdW/z6qGs/mvdKsJI7vjgdizquTirYd4zxeYnzGfSsr5QlnojltGdBE13enUITx0Fyym4
 5qk6vPF/46DhcG9AbJQ98SE58jp2Kv7hBYIHck9rHhqy8xt2CxX6ZzBki+wYWQfELEtJoXH+6EwR
 sCwkadct5fQETnunlycDrsmnVg1Ceag0o075GpHhdwlQmSUUwasOeLAFF9N7H2JKfjNasDFfxdK4
 iWZeLIQgjjmhQLq+tCN/9RLRuD8bY4+ICP/TdG+msuU2EIVf+M3gEIxr9+87EQCf2YGnlLNcJ9wz
 jAn1Ogqj89m0BlAWGQcaVkR07aWJo5UWC1la4NXwjk13zO+AsF4ljigkQzUAvYmQbKytLXWl0f6y
 u4bSuMsuRqV8j6sv6Vqpgf04r+R5rPLBqXTvAL
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Xuechao Han <fragrantorchid@foxmail.com>
Date: Sun, 20 Dec 2026 21:37:42 +0800
Subject: [PATCH v4 2/2] mmc: dw_mmc: support the cd-gpios card detect pin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261220-lckfb-tspi-3m-v4-2-f134bac7d9cd@foxmail.com>
References: <tencent_13A31C56DA09EED050A7703DE7F76918C409@qq.com>
In-Reply-To: <tencent_13A31C56DA09EED050A7703DE7F76918C409@qq.com>
To: u-boot@lists.u-boot-project.org
Cc: Kever Yang <kever.yang@rock-chips.com>,
 Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Simon Glass <sjg@chromium.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.14.2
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rockchip boards route SD card detection to a GPIO rather than to the
SDMMC controller's native CD input, so that the controller can be
clock-gated while no card is inserted.  The board device trees mux the
detect pin as a plain GPIO and describe it with a cd-gpios property, but
the DesignWare driver never looked at it, so U-Boot always assumed that
a card was present.

Add an optional get_cd() callback to struct dwmci_host, implement it in
the Rockchip glue by requesting cd-gpios in probe(), and report the GPIO
state to the MMC core.  When no callback is provided the hook returns
-ENOSYS, which the core treats as "card present", so existing users are
unaffected.  Failing to get the GPIO is not fatal either: SPL device
trees only contain GPIO controllers marked bootph-pre-ram, and in that
case the driver keeps reporting the card as present, as before.

This is not required for booting: without it U-Boot simply assumes that
a card is present and the SD card still works, so the change only makes
card detection follow the device tree, avoids probing an empty slot
until it times out, and keeps the behaviour consistent with the
operating system.

Signed-off-by: Xuechao Han <fragrantorchid@foxmail.com>
---
 drivers/mmc/dw_mmc.c          | 12 ++++++++++++
 drivers/mmc/rockchip_dw_mmc.c | 38 ++++++++++++++++++++++++++++++++++++++
 include/dwmmc.h               | 12 ++++++++++++
 3 files changed, 62 insertions(+)

diff --git a/drivers/mmc/dw_mmc.c b/drivers/mmc/dw_mmc.c
index c2424d7875ca504dad1698f1d4ecca343d7cc77e..732a60c8f43739f5026fbb41ec70ff1f9fe188e0 100644
--- a/drivers/mmc/dw_mmc.c
+++ b/drivers/mmc/dw_mmc.c
@@ -740,9 +740,21 @@ int dwmci_probe(struct udevice *dev)
 	return dwmci_init(mmc);
 }
 
+static int dwmci_get_cd(struct udevice *dev)
+{
+	struct mmc *mmc = mmc_get_mmc_dev(dev);
+	struct dwmci_host *host = mmc->priv;
+
+	if (!host->get_cd)
+		return -ENOSYS;
+
+	return host->get_cd(host);
+}
+
 const struct dm_mmc_ops dm_dwmci_ops = {
 	.send_cmd	= dwmci_send_cmd,
 	.set_ios	= dwmci_set_ios,
+	.get_cd		= dwmci_get_cd,
 };
 
 #else
diff --git a/drivers/mmc/rockchip_dw_mmc.c b/drivers/mmc/rockchip_dw_mmc.c
index 7a72abaa38a14a454cb27095fae40aa877b8050a..d19f78f8fc05016949c462785296a87ac6f360ba 100644
--- a/drivers/mmc/rockchip_dw_mmc.c
+++ b/drivers/mmc/rockchip_dw_mmc.c
@@ -29,6 +29,7 @@ struct rockchip_mmc_plat {
 struct rockchip_dwmmc_priv {
 	struct clk clk;
 	struct dwmci_host host;
+	struct gpio_desc cd_gpio;
 	int fifo_depth;
 	bool fifo_mode;
 	u32 minmax[2];
@@ -57,6 +58,32 @@ static uint rockchip_dwmmc_get_mmc_clk(struct dwmci_host *host, uint freq)
 	return freq;
 }
 
+/*
+ * Rockchip boards route card detection to a GPIO rather than to the
+ * controller's native CD input, so that the controller can be clock-gated
+ * while no card is inserted.  The controller cannot see insertion through its
+ * native input in that state, but the GPIO can.
+ *
+ * The pinmux for the detect pin is part of the controller's 'pinctrl-0', which
+ * the driver model applies before probe(), so no pinctrl handling is needed
+ * here.  The active-low wiring is expressed by the GPIO flags in the device
+ * tree and handled by the GPIO uclass.
+ */
+static int rockchip_dwmmc_get_cd(struct dwmci_host *host)
+{
+#if CONFIG_IS_ENABLED(DM_GPIO)
+	struct udevice *dev = host->priv;
+	struct rockchip_dwmmc_priv *priv = dev_get_priv(dev);
+
+	if (dm_gpio_is_valid(&priv->cd_gpio))
+		return dm_gpio_get_value(&priv->cd_gpio);
+#endif
+
+	/* No card-detect GPIO: keep assuming that a card is present */
+	debug("%s: no cd-gpios, assuming card present\n", __func__);
+	return 1;
+}
+
 static int rockchip_dwmmc_of_to_plat(struct udevice *dev)
 {
 	struct rockchip_dwmmc_priv *priv = dev_get_priv(dev);
@@ -69,6 +96,7 @@ static int rockchip_dwmmc_of_to_plat(struct udevice *dev)
 	host->ioaddr = dev_read_addr_ptr(dev);
 	host->buswidth = dev_read_u32_default(dev, "bus-width", 4);
 	host->get_mmc_clk = rockchip_dwmmc_get_mmc_clk;
+	host->get_cd = rockchip_dwmmc_get_cd;
 	host->priv = dev;
 
 	/* use non-removeable as sdcard and emmc as judgement */
@@ -139,6 +167,16 @@ static int rockchip_dwmmc_probe(struct udevice *dev)
 	host->fifo_depth = priv->fifo_depth;
 	host->fifo_mode = priv->fifo_mode;
 
+#if CONFIG_IS_ENABLED(DM_GPIO) && CONFIG_IS_ENABLED(OF_REAL)
+	/*
+	 * Card detection is a GPIO on most Rockchip boards.  Failure to get it
+	 * is not fatal: SPL device trees only contain GPIO controllers marked
+	 * bootph-pre-ram, and in that case get_cd() falls back to reporting the
+	 * card as present, as before.
+	 */
+	gpio_request_by_name(dev, "cd-gpios", 0, &priv->cd_gpio, GPIOD_IS_IN);
+#endif
+
 #if CONFIG_IS_ENABLED(MMC_PWRSEQ)
 	/* Enable power if needed */
 	ret = mmc_pwrseq_get_power(dev, &plat->cfg);
diff --git a/include/dwmmc.h b/include/dwmmc.h
index 7e1a664651816872c87024208fc78cbe9ae7b1dc..37354dea7de387fd72da9890222469be7028f3ed 100644
--- a/include/dwmmc.h
+++ b/include/dwmmc.h
@@ -226,6 +226,18 @@ struct dwmci_host {
 	 */
 	unsigned int (*get_mmc_clk)(struct dwmci_host *host, uint freq);
 
+	/**
+	 * @get_cd: (Optional) Platform function to check for card presence
+	 *
+	 * @host:	DWMMC host
+	 *
+	 * This is used by platforms which route card detection to a GPIO
+	 * rather than to the controller's native CD input.
+	 *
+	 * Return: 1 if a card is present, 0 if not, -ve on error
+	 */
+	int (*get_cd)(struct dwmci_host *host);
+
 #ifndef CONFIG_BLK
 	struct mmc_config cfg;
 #endif

-- 
2.47.3

