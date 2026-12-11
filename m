Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958EC606A680
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KtuWamqp;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=qHY8Oq9d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 851B940B64;
	Fri, 11 Dec 2026 13:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rCUZl1rWDsIy; Fri, 11 Dec 2026 13:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCD1840B6C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996272;
	b=cDsLKSyvpP+U1ZMQqWIS+2fTSHDFVApa9xgjyGlL5vsKuQsjyeOUyQdpHZ3JpcBYQS+a
	 3EA9uLcARlOyw7Kfw+pCmBS4AbWe7XKkpBsHf7Jeg3evOfWDaKuH5ARzkTmiR3wgSNryv
	 6Ldd/Vpt/CAzjnpXf8IFzT/7aG7UFhavmYSbMODh6smWbdsdtFsbSUvV+LIukPVjNhLjD
	 eRtPj5OGT2f1tvZh8D2VWuSUhEC7xf8P9C1FnrAGRXxg7sJ/Qd5VRrFGL0nxloNO3vj/r
	 azGNtDA/1iHdi9nJNieDrHCh57+NkigVT/f5SeiJZAEy6h3yh/fBM4cLmvL2fTNs6tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D+tjV9KG9Os9acIUqhQrDZInHi9i2okAKksZjLILLcE=;
	b=YcUZGa5/mxYw1joB/Xd5rwKEc4PDX6+aykMjRcZeEFcNcumA1O6+CGwbHkEmeck92HEK
	 wXpkBKZXxu56pyzEA62Clt7VWS0f7SnpUagIsVp8+3KWhtRhHDDnCEmOn+aQ+EsUFgjD4
	 1zYlnu0OCQK2HYD1+d8cZjPPkNpSexOaHF2w4ZAgc1pa+AmPGqvfwBo043opb05QcbbsU
	 11AeHKgf+W87jRUfmGFCfckMJC7HuVEq6vejB5za5VxdJa8aRbQf9V9khzKSyMZ0s8nVJ
	 +eUN3n3z9cPu/53EnUAN0nboQvXToL/ACmbgdE7/otvD97lvt/h3nAqmSWkHG8xZqjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=qHY8Oq9d;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996272;
	bh=D+tjV9KG9Os9acIUqhQrDZInHi9i2okAKksZjLILLcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KtuWamqpWKO4ufS1keUf+QUnoSHHdaf10uQswyE9RtJsT8zgdVJI1YYavN86iZc66
	 ydq1114TkwH0Z7Qr57eAxgvlhdAyVjRWCMo4n7h7fTqZrxx00mTP0eP6wk7+rjT5Wb
	 0jTedV59t3DkzCVRuwdwT2F4djQ5ngfRcRLNfB8Kbampmb3bWVMShQ0lG4A7fmbd+J
	 41PQRluybNFGlAVQMrStO7OQ92DVB40/4xO7FuF7zHE9rm7AsbmHsMWR3jGS/BRYND
	 IqHNyiU/Buj7XgXlF2zmi9VAEU1pM736jGX+aC4z/9Csf9XxWnpj1+RWdaknJsAJyZ
	 4ScETQT//qewQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCD1840B6C;
	Fri, 11 Dec 2026 13:37:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E65872FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CA3B340A97
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id isd-60VAOKeW for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C964E40A99
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=qHY8Oq9d
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C964E40A99
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:47 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so8232305e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996265; x=1797601065;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+tjV9KG9Os9acIUqhQrDZInHi9i2okAKksZjLILLcE=;
 b=qHY8Oq9d6BjEJyIQF/NQwphdTPWzn6Kgy71SszbBwp+VXRfp23wMfgnEEmuaDknqUp
 yJevA0Oeimu3BcKI16CX3k0vzDK2EPp7WmxVyGuoX8pqdI9ThAb504EynvCz3qP/WBJQ
 QFUbSeRwaId6eo+7rMnez4pi/BMdVBruZtRzMrLIgUH9JTfwiQ2gaD54stbySB82ACrA
 iP3xsWgOo2Ax62gvoDsCZNaeJSqM7JlfEaOniUFXEGC8ZL3QeTDIV9uSlauaM00xFb0N
 +GSs6PlR8U8gih5G4bH7zaofL+9gIp+9Y87wweVAC8l5buKD+LfUPqYVxHLwRwDRSRDe
 bBEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996265; x=1797601065;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D+tjV9KG9Os9acIUqhQrDZInHi9i2okAKksZjLILLcE=;
 b=2djS6+b/4XzAOrrXuup1nSLlFyozN7wmSQv6PYbWajdDfHbP7Ng5rl2ngpRyuf6HqC
 l4hMwd6ine4MeOfgrzDa5QfQL+IxHDI53zT8nbSrTnndaYh+u0G3Rea/z1REqD6KtnFT
 Jl6TsBcOAoH+U5m5qDfr5tuEusNXBoG8PuBytYGqeTaDt0fXzr3iaOWnVuf94ejN8Ixj
 FSBa/rQOkutV1CBbGsAyo8KgyVh/cezDbC3LUPYKG+hzxJjpRjJBvQyJxIA7yJ+XzgiH
 +lwXfXwTncKf8x4azxtvYTc1v2HSOfxpZvINu1uReTvRU5yLwWKM53r7yy0+WsWVu5CO
 w/5g==
X-Forwarded-Encrypted: i=1;
 AL+hErEi3FZpue+OrzxXQ7f0l1ebydYoQwWlVHTx9mqFj+OjzVt1IkkfXkD3wqOvDFbNudpQAhdDTJ0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/6SMbcmL/3E4e3yrlCJJn/fO0nPI2kpzSXHTo2SDx84o6b4q9F
 Qb5HMxlRAm0zwgSyeC8HjW8c0hQ5TrIW0LgM7tI8WEVnL+9fy1K09fUINTTB5XqIRxs=
X-Gm-Gg: AZFdTZekhIoZA7ivoecB11VbdKXyn92ORHmXLHx63ZJU+0kcnBG34T4NuvwEW/7WPlq
 TKzmTNLDVtA3fARzz4xB+junsruuC3uSxS+uNbhpIuuLUKWRmyC+h2d8Qo0pxsxTRO/ROmjFs5R
 1Lo6NYpHnNNauhzUuQV92fxjS2CW8sixZI31n6+Ve3LQJ6XxBxmkcbwyvESHlGDqNFCzczf/zWR
 3aCaQxMw/TNEIRihribZtAO+V8muqXSn532XuJCjqVVDY8m0k2abzxFM8D2aSpAilQwEVQWWZam
 PzhHJnnjduvS8hUgbtDqVKthOYo3Sq5T+qxyHesmDkeLbOHZCvGIDi6xKVTTVttfHyLX8iHJm7i
 d4U9+emMsRtQqbFrSOpgA1syFJF93fmx8Mqb6nAuReFS2Vi5/MBRmbnaB3UrhNR7iO+D/3SHisi
 1ifQMtsHa5bk7qARAIr48/AvbojDJz1aZk5fXzX4XsHP2k/LP3okOEqVhbbrpluEussyX/7zktm
 RVExxNF1xQAp0YehH66Vc9hguqel4CZ3kwHisxhay1rNly1rqOAIk0gqbP/PY/D9+Tq22ut1f8k
 K6V6v608VF082d6IAGWIzbETRpZOFZ4OoM0PAC0GSnoryD+IrMQezJp1Nqc66zr/IIEp1MW8xwt
 NUBIJN8CnrhAptXENF3VFj+339HdLh+WcLUUazJNhNMC9a7yJi4M2NrXjPCjR8LHueY5E+/eJP6
 XyMApXsa3SuljAeIz0u0Ik36s=
X-Received: by 2002:a05:600c:c0db:b0:4bc:155d:bf55 with SMTP id
 5b1f17b1804b1-4bc27a473e9mr41588985e9.26.1796996265603; 
 Fri, 11 Dec 2026 05:37:45 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:45 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 04/15] clk: add Microchip LAN966x and LAN969x support
Date: Fri, 11 Dec 2026 14:36:22 +0100
Message-ID: <20261211133730.975206-5-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Import clock driver for Microchip LAN966x and LAN969x SoC-s from the vendor
U-Boot as it is based on the upstream Linux driver.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/clk/Makefile                |   2 +-
 drivers/clk/microchip/Kconfig       |   7 +
 drivers/clk/microchip/Makefile      |   3 +-
 drivers/clk/microchip/clk-lan966x.c | 198 ++++++++++++++++++++++++++++
 4 files changed, 208 insertions(+), 2 deletions(-)
 create mode 100644 drivers/clk/microchip/clk-lan966x.c

diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 4b241a9240a..7aeee7582d8 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -39,7 +39,7 @@ obj-$(CONFIG_CLK_EXYNOS) += exynos/
 obj-$(CONFIG_CLK_HSDK) += clk-hsdk-cgu.o
 obj-$(CONFIG_CLK_K210) += clk_k210.o
 obj-$(CONFIG_CLK_MPC83XX) += mpc83xx_clk.o
-obj-$(CONFIG_CLK_MPFS) += microchip/
+obj-y += microchip/
 obj-$(CONFIG_CLK_MVEBU) += mvebu/
 obj-$(CONFIG_CLK_OCTEON) += clk_octeon.o
 obj-$(CONFIG_CLK_OWL) += owl/
diff --git a/drivers/clk/microchip/Kconfig b/drivers/clk/microchip/Kconfig
index 6ac7c9c5654..0323bb3ad04 100644
--- a/drivers/clk/microchip/Kconfig
+++ b/drivers/clk/microchip/Kconfig
@@ -1,3 +1,10 @@
+config CLK_LAN966X
+	bool "Microchip LAN966X and LAN969X clock support"
+	depends on ARCH_MICROCHIPSW
+	depends on CLK
+	help
+	  Clock driver for Microchip LAN969X platforms.
+
 config CLK_MPFS
 	bool "Clock support for Microchip PolarFire SoC"
 	depends on CLK && CLK_CCF
diff --git a/drivers/clk/microchip/Makefile b/drivers/clk/microchip/Makefile
index 329b2c0c93f..bce4cbebd69 100644
--- a/drivers/clk/microchip/Makefile
+++ b/drivers/clk/microchip/Makefile
@@ -1 +1,2 @@
-obj-y += mpfs_clk.o mpfs_clk_cfg.o mpfs_clk_periph.o mpfs_clk_msspll.o
+obj-$(CONFIG_CLK_LAN966X) += clk-lan966x.o
+obj-$(CONFIG_CLK_MPFS) += += mpfs_clk.o mpfs_clk_cfg.o mpfs_clk_periph.o mpfs_clk_msspll.o
diff --git a/drivers/clk/microchip/clk-lan966x.c b/drivers/clk/microchip/clk-lan966x.c
new file mode 100644
index 00000000000..1d704af006c
--- /dev/null
+++ b/drivers/clk/microchip/clk-lan966x.c
@@ -0,0 +1,198 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <asm/io.h>
+#include <clk-uclass.h>
+#include <div64.h>
+#include <dm.h>
+#include <regmap.h>
+#include <syscon.h>
+#include <linux/bitfield.h>
+
+#define GCK_ENA         BIT(0)
+#define GCK_SRC_SEL     GENMASK(9, 8)
+#define GCK_PRESCALER   GENMASK(23, 16)
+
+struct lan966x_soc_clk_gate_desc {
+	const char *name;
+	int bit_idx;
+};
+
+static const struct lan966x_soc_clk_gate_desc lan966x_clk_gate_desc[] = {
+	{ "uhphs", 11 },
+	{ "udphs", 10 },
+	{ "mcramc", 9 },
+	{ "hmatrix", 8 },
+	{ }
+};
+
+static const struct lan966x_soc_clk_gate_desc lan969x_clk_gate_desc[] = {
+	{ "usb_drd", 10 },
+	{ "mcramc", 9 },
+	{ "hmatrix", 8 },
+	{ }
+};
+
+struct lan966x_clk {
+	void *base;
+	void *gate;
+	int clk_cnt;
+	int clk_gate_cnt;
+	const struct lan966x_soc_clk_gate_desc *clk_gate_desc;
+	ulong parent_rate;
+};
+
+struct lan966x_driver_data {
+	int clk_cnt;
+	int clk_gate_cnt;
+	const struct lan966x_soc_clk_gate_desc *clk_gate_desc;
+	ulong parent_rate;
+};
+
+static struct lan966x_driver_data lan966x_data = {
+	.clk_cnt = 14,
+	.clk_gate_cnt = 4,
+	.clk_gate_desc = lan966x_clk_gate_desc,
+	.parent_rate = 600000000,
+};
+
+static struct lan966x_driver_data lan969x_data = {
+	.clk_cnt = 12,
+	.clk_gate_cnt = 3,
+	.clk_gate_desc = lan969x_clk_gate_desc,
+	.parent_rate = 1000000000,
+};
+
+static void* lan966x_clk_ctlreg(struct lan966x_clk *gck, u8 id)
+{
+	return gck->base + (id * sizeof(u32));
+}
+
+static ulong lan966x_clk_set_rate(struct clk *clk, ulong rate)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+	unsigned long parent_rate = gck->parent_rate;
+	u32 div;
+
+	if (clk->id >= gck->clk_cnt)
+		return -ENODEV;
+
+	if (rate == 0)
+		return -EINVAL;
+
+	/* Calc divisor */
+	div = DIV_ROUND_CLOSEST(parent_rate, rate);
+
+	/* Set src, prescaler */
+	clrsetbits_le32(lan966x_clk_ctlreg(gck, clk->id),
+			GCK_SRC_SEL | GCK_PRESCALER,
+			/* Select CPU_CLK as source always */
+			FIELD_PREP(GCK_SRC_SEL, 0x0) |
+			/* Divisor - 1 */
+			FIELD_PREP(GCK_PRESCALER, (div - 1)));
+
+	return 0;
+}
+
+static ulong lan966x_clk_get_rate(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+	unsigned long parent_rate = gck->parent_rate;
+	u32 div, val;
+
+	if (clk->id >= gck->clk_cnt)
+		return -ENODEV;
+
+	val = readl(lan966x_clk_ctlreg(gck, clk->id));
+
+	div = 1 + FIELD_GET(GCK_PRESCALER, val);
+
+	return parent_rate / div;
+}
+
+static int lan966x_clk_enable(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+
+	if (clk->id >= gck->clk_cnt) {
+		/* If there are no gate clock then this is not allowed */
+		if (gck->gate == NULL)
+			return -ENODEV;
+
+		if (clk->id >= gck->clk_cnt + gck->clk_gate_cnt)
+			return -ENODEV;
+
+		setbits_le32(gck->gate,
+			     BIT(gck->clk_gate_desc[clk->id - gck->clk_cnt].bit_idx));
+
+		return 0;
+	}
+
+	setbits_le32(lan966x_clk_ctlreg(gck, clk->id), GCK_ENA);
+
+	return 0;
+}
+
+static int lan966x_clk_disable(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+
+	if (clk->id >= gck->clk_cnt) {
+		/* If there are no gate clock then this is not allowed */
+		if (gck->gate == NULL)
+			return -ENODEV;
+
+		if (clk->id >= gck->clk_cnt + gck->clk_gate_cnt)
+			return -ENODEV;
+
+		clrbits_le32(gck->gate, BIT(gck->clk_gate_desc[clk->id - gck->clk_cnt].bit_idx));
+
+		return 0;
+	}
+
+	clrbits_le32(lan966x_clk_ctlreg(gck, clk->id), GCK_ENA);
+
+	return 0;
+}
+
+static int lan966x_clk_probe(struct udevice *dev)
+{
+	struct lan966x_clk *priv = dev_get_priv(dev);
+	struct lan966x_driver_data *data;
+
+	priv->base = dev_remap_addr(dev);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	priv->gate = dev_remap_addr_index(dev, 1);
+
+	/* Get clock count for target device */
+	data = (struct lan966x_driver_data*)dev_get_driver_data(dev);
+	priv->clk_cnt = data->clk_cnt;
+	priv->clk_gate_cnt = data->clk_gate_cnt;
+	priv->clk_gate_desc = data->clk_gate_desc;
+	priv->parent_rate = data->parent_rate;
+
+	return 0;
+}
+
+static struct clk_ops lan966x_clk_ops = {
+	.disable	= lan966x_clk_disable,
+	.enable		= lan966x_clk_enable,
+	.get_rate	= lan966x_clk_get_rate,
+	.set_rate	= lan966x_clk_set_rate,
+};
+
+static const struct udevice_id lan966x_clk_ids[] = {
+	{ .compatible = "microchip,lan966x-gck", .data = (unsigned long)&lan966x_data },
+	{ .compatible = "microchip,lan9691-gck", .data = (unsigned long)&lan969x_data },
+	{ }
+};
+
+U_BOOT_DRIVER(lan966x_clk) = {
+	.name		= "lan966x_clk",
+	.id		= UCLASS_CLK,
+	.of_match	= lan966x_clk_ids,
+	.priv_auto	= sizeof(struct lan966x_clk),
+	.ops		= &lan966x_clk_ops,
+	.probe		= lan966x_clk_probe,
+};
-- 
2.56.1

