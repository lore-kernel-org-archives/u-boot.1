Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5529D606A327
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KSwdEZS8;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GF1cwkj+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52A6D40919;
	Wed,  2 Dec 2026 10:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c_cMoU3GgoXn; Wed,  2 Dec 2026 10:27:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5977D40933
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207259;
	b=eSY3BJeHn39WN1RYU4JHa467/JhY6k3qRXbLsSdl3vZbdyWfB1tME6a+HhvpwNC6jZ3D
	 ZtqL1V+DiM1z0MAzj7uOv/ivdKWof3FbF/quXgZ6H6NgTv9Blbyc+fd9qFQF69RSLV3yB
	 sMXdN2n7p6OtUmvVaVWDH6LgkGIsvNorl8/d+xLHJHHsN1YJddqk50pL4FQJLX+7GQboT
	 Y+WmE5gVCYkr5Qk2LhEg/gVBhoPfleiP78QYcDLPlDJAcDWQv1UZ/kDRaVSbFoLSCa6Xm
	 kTxfW0ayBSEEj0cGQ3WHSMB6Vx0Zedp1Txt50FoTgworfUtjp0pUyzo+BRWSsvjOJFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
	b=nqrFIvDGsjbHM4Dj0knxZJRRzy9K4zm8FSrUkqIJ7ZqA6LR1hebX9MqitDwdPw7ha6bM
	 vxEYrgvkUlr56bbz7rzwlVgjXH8EfaoDjP+W19MwsObo4peWK9HrE7OrMatA8ae6qdMa1
	 0+8CnlrTo2eBlGkvu930mOmB6TnSWgQXJLRqqe5e35BAe4uSOScs6EmajxHyUKhNKJ5fh
	 UBoXuXzX9jXADGru1howixUj49HsSR/awomFRKC9Q5kkjDCelkSKqYeBdR57yvb++AcFw
	 3EK/Vz+qiFoY8YFJrFuLGRpd680VbQOE9jl1gOX+FxqkE6IQovl7In+VG12zlqIK0CA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207259;
	bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KSwdEZS8BmBrTxtcSccsss9CamujGToWgKtIIzhPrnFSvLTvd9OnuGE2chc3VkID/
	 xGojn4mzR8YpQl+LVbvE/Y0sfkpYUnxb9/RS5ad7L2vMqldO/I+SuNxAkxg84PDn1J
	 JFiC8RJz79n0TqavY9M1jmCJqKWjjj7eyzL3npGnf0vBHpTH9+HlNwQsLUX4Q5t8h7
	 jIel5MbcJCx2Kn/SOrCLoG2X3ZzjAM8MGXRlLIN/Q7yBuhSHperKnnYxs7Xs4whgvd
	 LSR6Rvzu1bYF80MQuT/3NHhn/XTkLKBbw7UJz21msXqVrRi2AfhHWrlgYQx0sGkvXQ
	 Lv38J6uz8CbDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5977D40933;
	Wed,  2 Dec 2026 10:27:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A46349C7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9630C80E63
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JYZcyKvuuqDr for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DD5D80E67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=GF1cwkj+
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6DD5D80E67
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so119851245e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207253; x=1796812053;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
 b=GF1cwkj+s0EKP5aK6JLGFWFNiCnAXX82z7xnagok8Aofrkp5OAr9GxzE5+JWBeUcG4
 LzV/HyNPb2r7gYl+DBze2guVytkPlHVnFyIHlBt13LsxDsFQDPuJpPu9VblIEh7hpSnR
 sbOIU5GWRdYWRUFRmhzfjdQrlZi7jnjHuQzfA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207253; x=1796812053;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
 b=0cdaUf8cv30KqpeWIHO+GbpC8TZD7VOJLg8y4dLUM6zEhdtB+x6KF2BqphsOIs49zQ
 rPhr8ln6hJQ4r0e8/rwZs1SsPJ8tQUhZtn6nnyihPizJQGB8F7bn7oy9m6RFecQ5YNtr
 vsrmwmI3onXCPHcGlqyaFzLfLWsGH1H4R3bmy27cPziJcnRfH+I2d9UT1+FU718lo+RX
 xtaYlSES0lf0sqVFpn0oRZzqYgLHfPRa7S5nIjOYGqyvTeg3V1VexV+DebrE7S4hxXzR
 YMNqiZd78uLb1WnjYGVSZpxCcyS33Y0E9P13/iTQGa8yZdgoI5af2tAJ7hDqH0w5n5+W
 9T8A==
X-Gm-Message-State: APuU4Z+eOgoKMcAsEQRDd47wpoQHkhchhHASaoPVU+y+aFsJod8clrHX
 NSyWcDsADFH40awhS9C34R3CjUcxLvtXeBaQNOUVpSpSQO951m8FKHmVIPz/aIPv5NkT5nGhA5J
 ExGkZ
X-Gm-Gg: AZFdTZf6hY3Dr3XkGzvLa3Lk5p2DgplLp0ElGFLfcfVKXSPVr9qEvp1oWPsIbo8+Ec/
 SRIkBJrrOgdnXeZ7nraWJRa7J2ZQNhqiEf7+6s0YbfzGg/UXcCj3aWs1MXOblB4kslEhI5m1wFI
 0PkmHPzQVkBEvxpGbIwCEtfxEREBMb+DTRdqY/0DVL8k4NllC+TIFqlScrprlG3LCX1zpubbUtW
 S3GcezoAq1U7UNtb4/5iSNfbdMEwr3Iv7wFVVpXi9xjT9IBhhpyc369hxNDv6nFmcaO/ThNyIDz
 F+8Gn5zDMc40JqSA+GW4l10V2pFEjT8lRtXqidENnzZs03/mJB9Wlame1eOaYF7ab1TTRsaotug
 Jv5HlJDNaGHzvZDzONRCTzghekaYQ1+1nKIKvTUTua6/82EEyxBbKbxTwE762xmF8SFkOptlT7+
 jS97GjLyVXf4z2sEoBGUu6sUzQx3agpkCWZDFfV80QwSRsh2sXFkjQoN7biIVy5C7s90N6PGpOT
 Oy2Ddlrq+HU6a6aUwlwZgIMPkcg0nyzGdCbODHQ8Gv8GVVz94WSDVCg9ql2nQ+rbGl2tlbqg/A6
 LFTN5u3LtNPudA14NS8zwtu+3hoPm1Ayv4noEZzcbJgYZJgEufIkszRPBqHNPpHXVhSFtfweH3m
 EjNqaDrMWi7JtzM/JpLV8
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bb889428eamr810798055e9.34.1796207252906; 
 Wed, 02 Dec 2026 02:27:32 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:32 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 05/26] clk: imx8mn: add video clocks support
Date: Wed,  2 Dec 2026 11:26:16 +0100
Message-ID: <20261202102716.572884-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

Add clocks support for the video subsystem.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/clk/imx/clk-imx8mn.c | 80 ++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
index 56d44192e35e..229760ce931e 100644
--- a/drivers/clk/imx/clk-imx8mn.c
+++ b/drivers/clk/imx/clk-imx8mn.c
@@ -17,6 +17,7 @@
 static u32 share_count_nand;
 
 static const char * const pll_ref_sels[] = { "osc_24m", "dummy", "dummy", "dummy", };
+static const char * const video_pll_bypass_sels[] = {"video_pll", "video_pll_ref_sel", };
 static const char * const dram_pll_bypass_sels[] = {"dram_pll", "dram_pll_ref_sel", };
 static const char * const arm_pll_bypass_sels[] = {"arm_pll", "arm_pll_ref_sel", };
 static const char * const sys_pll1_bypass_sels[] = {"sys_pll1", "sys_pll1_ref_sel", };
@@ -47,6 +48,39 @@ static const char * const imx8mn_enet_axi_sels[] = {"osc_24m", "sys_pll1_266m",
 						    "video_pll_out", "sys_pll3_out", };
 
 #ifndef CONFIG_XPL_BUILD
+static const char * const imx8mn_disp_axi_sels[] = {"osc_24m", "sys_pll2_1000m",
+						    "sys_pll1_800m", "sys_pll3_out", "sys_pll1_40m",
+						    "audio_pll2_out", "clk_ext1", "clk_ext4", };
+
+static const char * const imx8mn_disp_apb_sels[] = {"osc_24m", "sys_pll2_125m",
+						    "sys_pll1_800m", "sys_pll3_out", "sys_pll1_40m",
+						    "audio_pll2_out", "clk_ext1", "clk_ext3", };
+
+static const char * const imx8mn_disp_pixel_sels[] = {"osc_24m", "video_pll_out",
+						      "audio_pll2_out", "audio_pll1_out",
+						      "sys_pll1_800m", "sys_pll2_1000m",
+						      "sys_pll3_out", "clk_ext4", };
+
+static const char * const imx8mn_dsi_core_sels[] = {"osc_24m", "sys_pll1_266m",
+						    "sys_pll2_250m", "sys_pll1_800m",
+						    "sys_pll2_1000m", "sys_pll3_out",
+						    "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_dsi_phy_sels[] = {"osc_24m", "sys_pll2_125m",
+						   "sys_pll2_100m", "sys_pll1_800m",
+						   "sys_pll2_1000m", "clk_ext2",
+						   "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_dsi_dbi_sels[] = {"osc_24m", "sys_pll1_266m",
+						   "sys_pll2_100m", "sys_pll1_800m",
+						   "sys_pll2_1000m", "sys_pll3_out",
+						   "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_camera_pixel_sels[] = {"osc_24m", "sys_pll1_266m",
+							"sys_pll2_250m", "sys_pll1_800m",
+							"sys_pll2_1000m", "sys_pll3_out",
+							"audio_pll2_out", "video_pll_out", };
+
 static const char * const imx8mn_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
 						    "sys_pll2_100m", "sys_pll1_160m", "audio_pll1_out",
 						    "video_pll_out", "clk_ext4", };
@@ -168,6 +202,10 @@ static const char * const imx8mn_usb_phy_sels[] = {"osc_24m", "sys_pll1_100m", "
 						   "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
 						   "clk_ext3", "audio_pll2_out", };
 
+#ifndef CONFIG_XPL_BUILD
+static unsigned int share_count_disp;
+#endif
+
 static int imx8mn_clk_probe(struct udevice *dev)
 {
 	struct clk osc_24m_clk;
@@ -191,6 +229,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3_REF_SEL,
 	       imx_clk_mux(dev, "sys_pll3_ref_sel", base + 0x114, 0, 2,
 			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
+	clk_dm(IMX8MN_VIDEO_PLL_REF_SEL,
+	       imx_clk_mux(dev, "video_pll_ref_sel", base + 0x28, 0, 2,
+			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
 
 	clk_dm(IMX8MN_DRAM_PLL,
 	       imx_clk_pll14xx("dram_pll", "dram_pll_ref_sel",
@@ -207,6 +248,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3,
 	       imx_clk_pll14xx("sys_pll3", "sys_pll3_ref_sel",
 			       base + 0x114, &imx_1416x_pll));
+	clk_dm(IMX8MN_VIDEO_PLL1,
+	       imx_clk_pll14xx("video_pll", "video_pll_ref_sel",
+			       base + 0x28, &imx_1443x_pll));
 
 	/* PLL bypass out */
 	clk_dm(IMX8MN_DRAM_PLL_BYPASS,
@@ -219,6 +263,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 				 arm_pll_bypass_sels,
 				 ARRAY_SIZE(arm_pll_bypass_sels),
 				 CLK_SET_RATE_PARENT));
+	clk_dm(IMX8MN_VIDEO_PLL_BYPASS,
+	       imx_clk_mux_flags(dev, "video_pll_bypass", base + 0x28, 16, 1,
+				 video_pll_bypass_sels,
+				 ARRAY_SIZE(video_pll_bypass_sels),
+				 CLK_SET_RATE_PARENT));
 	clk_dm(IMX8MN_SYS_PLL1_BYPASS,
 	       imx_clk_mux_flags(dev, "sys_pll1_bypass", base + 0x94, 4, 1,
 				 sys_pll1_bypass_sels,
@@ -239,6 +288,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_DRAM_PLL_OUT,
 	       imx_clk_gate(dev, "dram_pll_out", "dram_pll_bypass",
 			    base + 0x50, 13));
+	clk_dm(IMX8MN_VIDEO_PLL_OUT,
+	       imx_clk_gate(dev, "video_pll_out", "video_pll_bypass",
+			    base + 0x28, 13));
 	clk_dm(IMX8MN_ARM_PLL_OUT,
 	       imx_clk_gate(dev, "arm_pll_out", "arm_pll_bypass",
 			    base + 0x84, 11));
@@ -413,6 +465,34 @@ static int imx8mn_clk_probe(struct udevice *dev)
 
 	/* clks not needed in SPL stage */
 #ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_CLK_DISP_AXI,
+	       imx8m_clk_composite(dev, "disp_axi", imx8mn_disp_axi_sels, base + 0x8a00));
+	clk_dm(IMX8MN_CLK_DISP_APB,
+	       imx8m_clk_composite(dev, "disp_apb", imx8mn_disp_apb_sels, base + 0x8a80));
+	clk_dm(IMX8MN_CLK_DISP_PIXEL,
+	       __imx8m_clk_composite(dev, "disp_pixel", imx8mn_disp_pixel_sels, base + 0xa500,
+				     CLK_SET_RATE_PARENT));
+	clk_dm(IMX8MN_CLK_DSI_CORE,
+	       imx8m_clk_composite(dev, "dsi_core", imx8mn_dsi_core_sels, base + 0xbb00));
+	clk_dm(IMX8MN_CLK_DSI_PHY_REF,
+	       imx8m_clk_composite(dev, "dsi_phy_ref", imx8mn_dsi_phy_sels, base + 0xbb80));
+	clk_dm(IMX8MN_CLK_DSI_DBI,
+	       imx8m_clk_composite(dev, "dsi_dbi", imx8mn_dsi_dbi_sels, base + 0xbc00));
+	clk_dm(IMX8MN_CLK_CAMERA_PIXEL,
+	       imx8m_clk_composite(dev, "camera_pixel", imx8mn_camera_pixel_sels, base + 0xbd00));
+
+	clk_dm(IMX8MN_CLK_DISP_AXI_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_axi_root_clk", "disp_axi", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_DISP_APB_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_apb_root_clk", "disp_apb", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_CAMERA_PIXEL_ROOT,
+	       imx_clk_gate2_shared2(dev, "camera_pixel_clk", "camera_pixel", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_DISP_PIXEL_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_pixel_clk", "disp_pixel", base + 0x45d0, 0,
+				     &share_count_disp));
 	clk_dm(IMX8MN_CLK_ENET_REF,
 	       imx8m_clk_composite(dev, "enet_ref", imx8mn_enet_ref_sels,
 	       base + 0xa980));
-- 
2.43.0

