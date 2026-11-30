Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596FE606A680
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KyngzvCD;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=s99d56Cq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F1C56069D;
	Mon, 30 Nov 2026 10:16:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ttah2oBm4ZrN; Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65076606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033780;
	b=JCbDRi+hBoHBYc8/HiCAu9X1TJGGG5O1PnowPj3WyrcyLtEGN8q3pMthD4bFD44v0gYZ
	 2rWGNhiYkeHQ1Y8i7yE5yq7eiWnoFoIMQSI7kzU1EkdkEiHjD6Kf6ans4RBEJbmf/X9H/
	 HGEOyGxe7ctL1E88fwaM4pD9Sgj4h0zGUYsz7T3RbLDBshaPyJNKhNXPP1DQOhKeFIrYQ
	 HgaWW8/VJ95Wuo5p4+moZmnmxBTzS+yzAOFSoTbwNIrjWFD7+oGXSIxtGjcKzB14oCgg3
	 HJQ5SqBsq8Wp9Bv5zTAAeLVX8HSqqhXjp9Uh7V2pDA0AyAeQeJ2MHf73zdc/8XwEjTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0XBsj3pS+TVCUIHo0rvvk4TK/clHWsMZTDLaIMOgFjE=;
	b=GUXBnqmVmxcJAMMFWhbckuZEoXYIYmxig7dFpcjvprVH0v4MrZbgY6feUOR2gBSKiwbd
	 Uuiq2baiFEDDm2e7FqmNX2VAGbag5wxEt391pfxmNFjGVvTSgHfLhBoCNj4cd5nD7Loi6
	 VfvItq9OGpWy0PhLk/QKU2nDUbwO2ObyXaEJPAGu/X30xy9V0EY366AVCeYwdtLqz9Y0B
	 sAVMs7afKtaogcLdrLbbJwtJrl2xOwwM6yZiZM7VawMgqegRjqOQzY3y0vLmDIt75fCww
	 AhlqsjQyrFFlJt0VgE/beHwpYjz43De5RqHo7gHZX0qQodDLUoFT1NQozwOheGindiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033780;
	bh=0XBsj3pS+TVCUIHo0rvvk4TK/clHWsMZTDLaIMOgFjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KyngzvCD+G5u35PtBN0boNHnqLO0DbbVDGhKA2UgFrFL3tY+quUJUI93onWkZK4dm
	 gPorCISebpcnITQbZzKYkectSOIE5NqHNMKpdJkJF6Fp1UVkSkGRzbbgODRz6SJjpa
	 bwIfYY4UT5pisqdoiBboXuJI65c9B+4wi6nVVP6bBrbW91KHpYt0oepzLlEr+Gb7k7
	 95UfnynG647MGU2ghm+KfP4XG7niHW0uU82OI01YtKqXOjjl+oVoAMFqQE3PkiFhUd
	 hBbHn1ldF2G1lYnc8J1PkRGUx3gb68qHfOoFrFizhws2GeNnYwlfj+YvlsgMiMkPu2
	 Pj/TyB0SlvXLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65076606A3;
	Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 93BD349D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7AC3340072
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bC_-P62t111W for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F40F40064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=s99d56Cq
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F40F40064
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:18 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so3792257b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796033777; x=1796638577;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0XBsj3pS+TVCUIHo0rvvk4TK/clHWsMZTDLaIMOgFjE=;
 b=s99d56CqApGvwXtzTVbdwJ+OpiDyYG1RgHiZ7Y+kq7ui9E/sgMVlRRLe8EBfhMcyLF
 ZgTR9TuXm8VDh2M9/sGrWGSFNmgVgVvMIrYES3PaszMXIc2sB0MPYy2rjmy9gO9hylTm
 IPFV4ZYTP5x7xg4e+H9WFhDqcNKH1jBmzCUp89iTU4rxxDxP1zyKVpUDDE4mtdmD/awT
 XV6doi83VhxbMiqqcPRj5/+ISbNfZpaxPHlbkEGuXrh+qsLUoUbk8caBn7cASe1jNYPF
 bRhIX8NzW3uWvcx7QOmvr1Dzo5rIsm2mNhtJHQQ6UI1h9KRUhzbZXMkI3BGFS4rT0hHK
 ilHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033777; x=1796638577;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0XBsj3pS+TVCUIHo0rvvk4TK/clHWsMZTDLaIMOgFjE=;
 b=fXArJma8251cXSuRQfjxYczhzB1Nw9pqFBk8sJvphUwA4FIBuIuaqltCJnQTBssWO0
 vXgCd3K0NNRCwG7pZzLpl/pQp3gbY6V79u82hdjb4hSl4+8PCL8p77esHloktmZcsujO
 GRwwerhNA9jiffUQomT+dTO+4TBxKIiHhsRZ8b9coCa0HQKj0W2Mc5lsD00cAerR3S05
 ugsCp+wkMY8uHwzMERAJsFPJ4LZA8i5WJ8DXjDtuac3laPik93lHxF5SpJWYme0SX1kQ
 fvXPOD6IlvmXKWfzXu9Agzi4zeYrZIY1YMHYY7OvBQHzlq5m8LQ+2sAZFJLV2BJM4DJE
 +7sA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTbMNH+/ipTEkre/0Gsb9cAJTv3/Rggp2HpBnQ8X7dmhbmG+bnrbT9HbL2VVClDa6K/ml8z3s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/tulzt2O9YBxEUACKsoZ9DGyTrEXFRbHWN5ggBa8C4T951Fe+z
 WDLPIo5pFtI6WARntYXEKaUpgMMzqu3himj2HF0HFfLtf0lwmkkSThlWbr3gxDb4aOc=
X-Gm-Gg: AZFdTZeeeWMbNzcLs0TqjF3sMEKojoCgLynlYQikQZ0lOk37KqS91Ew+JPCkiE0kzRU
 p9kVZEneBd/P/w4M+p5tKxHdQkGIYxnGNnx0L9H7wjrF/uoWkEi+cY6yleK08bOC8Uq23RRPfUp
 AVTBa7oNUFrLTr/WZ8VpOECLrUknaPAiJNGVO2oVZa2J4vwPyeXjaqxCI6nWauM6dw4HAlJwx5S
 2ZJrmuiDVJCpR9486xUuR7F3XDyC/bX+Llt5PerMKH1fnHtNc2pkejQbhdXCQelR1nSiwlWTwqC
 6KVuj+IRX3gO+ewARFyzx6kahI5VYBNEFAD0pwJ0r6/MPP709ZkuXG7XIMpVuOOmjtYiJ9ZgNeI
 eC2kaUFq9Jm/vaPMJ//+O0ANAgYeSSXmGlUybeC+SZRO6zVEPP+EN8Ybjr/gtb7Wwndzp53DdQx
 hioMzM2xllQcPavGKLrJ26TN+GFixAqu3wl+Fxnq9joFzMZFQdHEXYQvwQWMbh1T3wCUAUXBbe6
 JDwO/3wdmRpLGiPTOsAcQX2gciACE2ICq59AUHb4ave/Ahi8KHTUyQEOcN450BtBNHeD1+Qx7Cv
 8NeqgsY4HjXX+WgHPPWxB+rvOxc=
X-Received: by 2002:a05:6300:6a06:b0:40c:8e8b:142b with SMTP id
 adf61e73a8af0-40c8e8b1e63mr6453041637.51.1796033777428; 
 Mon, 30 Nov 2026 02:16:17 -0800 (PST)
Received: from [192.168.1.227] ([2a09:bac1:36e0:1a10::2a7:a0])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17511282b3a.52.2026.11.30.02.16.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:16:17 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Mon, 30 Nov 2026 15:45:28 +0530
Subject: [PATCH 1/3] clk: imx8mp: add MEDIA_MIPI_PHY1_REF clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-imx8mp-mipi-dsi-pd-v1-1-5f4fe604564f@mechasystems.com>
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
In-Reply-To: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Advait Dhamorikar <advaitd@mechasystems.com>
X-Mailer: b4 0.14.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the composite clock and its shared CCGR gate, matching the
Linux clk-imx8mp driver.

Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/clk/imx/clk-imx8mp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/imx/clk-imx8mp.c b/drivers/clk/imx/clk-imx8mp.c
index 3d8ed21d3b9..8d3c3de7d21 100644
--- a/drivers/clk/imx/clk-imx8mp.c
+++ b/drivers/clk/imx/clk-imx8mp.c
@@ -207,6 +207,11 @@ static const char * const imx8mp_media_ldb_sels[] = {"osc_24m", "sys_pll2_333m",
 						     "sys_pll1_800m", "sys_pll2_1000m",
 						     "clk_ext2", "audio_pll2_out",
 						     "video_pll1_out", };
+
+static const char * const imx8mp_media_mipi_phy1_ref_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m",
+						     "sys_pll1_800m", "sys_pll2_1000m",
+						     "clk_ext2", "audio_pll2_out",
+						     "video_pll1_out", };
 #endif
 
 static const char * const imx8mp_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
@@ -372,6 +377,7 @@ static int imx8mp_clk_probe(struct udevice *dev)
 #if CONFIG_IS_ENABLED(VIDEO)
 	clk_dm(IMX8MP_CLK_MEDIA_DISP1_PIX, imx8m_clk_composite(dev, "media_disp1_pix", imx8mp_media_disp_pix_sels, base + 0xbe00));
 	clk_dm(IMX8MP_CLK_MEDIA_LDB, imx8m_clk_composite(dev, "media_ldb", imx8mp_media_ldb_sels, base + 0xbf00));
+	clk_dm(IMX8MP_CLK_MEDIA_MIPI_PHY1_REF, imx8m_clk_composite(dev, "media_mipi_phy1_ref", imx8mp_media_mipi_phy1_ref_sels, base + 0xbd80));
 #endif
 
 	clk_dm(IMX8MP_CLK_DRAM_ALT_ROOT, imx_clk_fixed_factor(dev, "dram_alt_root", "dram_alt", 1, 4));
@@ -423,6 +429,7 @@ static int imx8mp_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MP_CLK_MEDIA_DISP2_PIX_ROOT, imx_clk_gate2_shared2(dev, "media_disp2_pix_root_clk", "media_disp2_pix", base + 0x45d0, 0, &share_count_media));
 	clk_dm(IMX8MP_CLK_MEDIA_LDB_ROOT, imx_clk_gate2_shared2(dev, "media_ldb_root_clk", "media_ldb", base + 0x45d0, 0, &share_count_media));
 	clk_dm(IMX8MP_CLK_MEDIA_ISP_ROOT, imx_clk_gate2_shared2(dev, "media_isp_root_clk", "media_isp", base + 0x45d0, 0, &share_count_media));
+	clk_dm(IMX8MP_CLK_MEDIA_MIPI_PHY1_REF_ROOT, imx_clk_gate2_shared2(dev, "media_mipi_phy1_ref_root_clk", "media_mipi_phy1_ref", base + 0x45d0, 0, &share_count_media));
 #endif
 
 	clk_dm(IMX8MP_CLK_USDHC3_ROOT, imx_clk_gate4(dev, "usdhc3_root_clk", "usdhc3", base + 0x45e0, 0));

-- 
2.56.1

