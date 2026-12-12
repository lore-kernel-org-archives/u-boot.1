Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE39E606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dfmL4ENE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpc2Qfl5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96EC581F5E;
	Sat, 12 Dec 2026 07:02:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VK3DsHFAZaJ6; Sat, 12 Dec 2026 07:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8AF7E81F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058976;
	b=ZbFTST66r3SNuMhdg38+hmIHVA06SYBUHOC/tBCpgSdHZ12FBKwHRyScRgX6z3SN5HCt
	 RvRIPJ1fLhkFxh4QPhxxB1qN+ieR3HzWkIDvRf08MuiUF9t51LenKOWGWRTL1gDR/hDnJ
	 3Q7Lkl0B56zuP+piuPqt2qvYeFIWiUIQmRik+PDx9VbxqvBjXu4rShNTFckr57sx0j5B8
	 n0/NPpdYiKxoiFCPDJ0HmB89mXFCSY2vBKCZCXCb8scqzR8h2toE7xm5Xj+9SIa9+1Fw5
	 x1YQXIK+HiJBWs62n18uiCNXLuuskuGdhye6RJ+wo47Kytq7xPPu2wHRAMJ3jFUfx9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=8IidNuPv4iDtqPlNgX0nkKphQtq71DbjIJ+anxbemjM=;
	b=XolYW0c0ZekmvUKpd2+WhjYIYkt8FoBPDdKvpd9CceBK/oOhfjMINCYuPdV55IVgXrZs
	 18VCHYOVaG66mobGvHS433qEmbpYIELbRyiZH47+7/zIR6Ba3Sm4qYT8BaSxmcsQa4XwI
	 LULEkzE7mJRPkHPhHo9fafqhSP1o+e13JldxnjjogWdCQ+eRvXkN9f4hkCeWETrBZtnjv
	 88ujFZGK3Ly63F3ZMQXmh8VsfGXSCrAuSxmXIbU4wJXWfF0YRb7gCgZW0b9Q2gIZqV67s
	 3YRwEy7KP1PvejsSwZgpN/6LUwz8+eLopYVB5zWHVmZoeBQDxdY1Obtqh6h+6XI0Bkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpc2Qfl5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058976;
	bh=8IidNuPv4iDtqPlNgX0nkKphQtq71DbjIJ+anxbemjM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dfmL4ENEAQkRIdOqrZCnSuh2W4OUj7n83FXDyLiempONnCYXGLWCEmESJ1wCiWQJi
	 FXtUMWenFmpjl6jgn9BTyue5jCjZU1RuNLJ73k/moI0p3XJ122QFCsz9xxO9L3SO7Y
	 hZWnCtHvAE4aXdvvkheYJpIFhyQxeeHRSsm1BCmVzQkgkXaMq4+CtJLJWPQZHgUgcs
	 /0kMcGvwYlSJq+ls159+Kmq/gA5rsSvNJQOhCFoYeELTE4LDwESI1Xf7DiXrvjT7+I
	 VOZjmOXDjMcLdq/3PYwkNKVtsa8P8+PNmQR2Kk3vZQHDqRwnjZQrRLkHZJU10uJmv2
	 YImm1dScTLrtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8AF7E81F7D;
	Sat, 12 Dec 2026 07:02:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20E5E36A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 11D8A81E77
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v2yIYl9ULwri for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B68381E80
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Dpc2Qfl5
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B68381E80
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 05B376127C;
 Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1D66F1F01567;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046512;
 bh=8IidNuPv4iDtqPlNgX0nkKphQtq71DbjIJ+anxbemjM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Dpc2Qfl5sm7rxQ48ZgxWNQe/T70d1N3JUca6gPEvBcm6onix8w/pi6Nemp1cSHtgA
 0fNAEBd4aNI2Olove3HCs0xvKxlk4jInhgb4xYHuhahJbWr/6AI6y8+WDoztHhUnIv
 jfJdd4lxBp+3By87pLxwc3kxTBNsaOxH3B05rZ21sIey85ppK+0X/xUcZf4capL+mI
 b7VQP5rmTlEjXcPeUoEmGowhDdAQH/AJcyTNQDe2Ynt8lA0EeU3IltsfGAlK8fmUgQ
 dK2J2JPdxu3dO7+Im6UjOxINKOoOJuWxSDj8WPPbOSdVbUdq1fS84A47dtxEtW8lk4
 QSKF6QdaQtQDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9A12E52C3B;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:11 -0800
Subject: [PATCH 05/10] video: rockchip: dw_mipi_dsi: Implement
 get_display_timing video_bridge op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-5-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=1615;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=hXMTMCIaIiYVuc78WTWNH8acdNxKz2hceMUzkcEr1U8=;
 b=A2rY7N2Lr62xhBd3K7OSPUGBZnY8iBMwqfsxXu5yGYMTW4J+lB6paOw625kutmL/oY3DCvT9j
 tTfntdRiv52CYehzSZ27WR+r0yTWreoAkdgi/494E/M+MiHXKjEEk4T
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

Return the timings of the attached panel, so that a display controller
such as rk_vop can read them through the video bridge interface. Like
set_backlight, it relies on attach() having found the panel.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
index b1fbfb1d689..32fc5617b0b 100644
--- a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
+++ b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
@@ -779,6 +779,20 @@ static int dw_mipi_dsi_rockchip_set_bl(struct udevice *dev, int percent)
 	return 0;
 }
 
+static int dw_mipi_dsi_rockchip_get_display_timing(struct udevice *dev,
+						   struct display_timing *timing)
+{
+	struct dw_rockchip_dsi_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	ret = panel_get_display_timing(priv->panel, timing);
+	if (ret)
+		ret = ofnode_decode_display_timing(dev_ofnode(priv->panel),
+						   0, timing);
+
+	return ret;
+}
+
 static void dw_mipi_dsi_rockchip_config(struct dw_rockchip_dsi_priv *dsi)
 {
 	if (dsi->cdata->lanecfg1_grf_reg)
@@ -909,6 +923,7 @@ static int dw_mipi_dsi_rockchip_probe(struct udevice *dev)
 struct video_bridge_ops dw_mipi_dsi_rockchip_ops = {
 	.attach = dw_mipi_dsi_rockchip_attach,
 	.set_backlight = dw_mipi_dsi_rockchip_set_bl,
+	.get_display_timing = dw_mipi_dsi_rockchip_get_display_timing,
 };
 
 static const struct rockchip_dw_dsi_chip_data rk3399_chip_data[] = {

-- 
2.56.1


