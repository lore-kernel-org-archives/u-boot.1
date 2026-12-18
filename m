Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABECA606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HKGxrx1y;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=O8a6LrhZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 806A340756;
	Fri, 18 Dec 2026 14:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eWznkWaO8U_I; Fri, 18 Dec 2026 14:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3410409A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603057;
	b=PyYF0ILpB/cvr8CFBqrq1/yfTbIxrIsFOs1zdTJQZVHuTZw2ZyrWvXvZ1OIJyWBGyGz8
	 bzREtEs8czj714L31gp6y8lJatqpL2k3tWWsuuKHjv7KcANWkx86pw9/4IQ0eJQ45KVo8
	 UQUQItXj4zTxQ/Pp8SkltDOa1ghkzxkZxaL0vRiiMzdy4tTMgAo1Qnhxn7LKWMN+IsKPt
	 xQYj3p90Wq/DbeLjHBF2OQkRelfiLU04KzbNy+AuB4RN1apxeQfaCpyCvUcbmFbBLReKp
	 hgpMXwelHIelGApcdPEEsktfl+MkuURC9eiQywKZOya7XDlLsyDsJ7hcRTm+cGQPWiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UbC31ua39qPZIncxvvbA2d8OHLFRLqyEAhBgCqNW8A8=;
	b=JgcPT1w4um/Bfe06OsTjgCsE/AV4d/l6p81JGYA20GZR6f5YYx4UrcRTbV/t0z8Kr65f
	 AxzUDmXo4cwzzpRODX9l/YXSgOe//IJbXSwkU3l0xC6dbLvPCMZBxCl4yO+vz+HY2+hSn
	 kVtmewceaShcH4En6TVgH20D0rXaRS0B1qQUi5Jqha3T9Ta++Tmkmj7aNj+pdVuuK8Kqf
	 A7n8Ycuc/VGe8HKAkLlwJrLIrlY2WFz8kC5p8Sog5tHxj4uVb5MHrpEBuWgKeL1KSTFNz
	 78julbe0suQwGttgBpbgXOAs+C7/FBwndBlzVe0p2UL6+rNmm6pPnNCKt4PUDp0gOrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=O8a6LrhZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603056;
	bh=UbC31ua39qPZIncxvvbA2d8OHLFRLqyEAhBgCqNW8A8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HKGxrx1yfXMRL+2CQpmakqscsJWNllRrGhBswpq1dOzjk9cY2O6MaGot/0OIqud64
	 JVlnkjhPwVcPnmSFSGD2GRV/YRO4ySII75WTM3JsKjUk0agm3CuNUsYs1WSYDwCiZQ
	 1rJ2GQWB05nEqAT/G9UkSXZ19X/LTM7bbV11Ii6aFzTHehN8k5irnxFvESIVuH+Rod
	 QVAOPFznlFDwwgnj7FmsihfHqeCbRMK960X9jvwjv6/y600Rqd6HN6UCzw6yqUpAC4
	 lzTlOch1ZR84VekjMPDOQhtI881FaL4hT9bYE5MePWG0OPWmZn2zWWXbnZ13Sm68M9
	 xppxEhuGNN12A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3410409A4;
	Fri, 18 Dec 2026 14:10:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 41154475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33049409A4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBsqtJVVQf0Z for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38B1F40756
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=O8a6LrhZ
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 38B1F40756
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797603052;
 bh=SYz7sk7WBojWjzvt80YZKyrCIcCKxqe9xrM6mErgymI=;
 h=From:Date:Subject:To:Cc:From;
 b=O8a6LrhZrXZp4Gmk17+b8/VdmvfC80dlLCVlwSCBSCcqZL2JGqxzzo/CAve6G5bc/
 4meSxcxgoBmS5R1QyE8jBuz7Y0GoLoSAlCfgzWO2/8RJqKQLxkWKQ1qJXV1raWmLcX
 Plaq7K8+Cp9ElllvH/PL2WxOZB/9vSoTvKBtWVqvsV2UFCJfHFBsh7gEPWaFkBqBpn
 YKPO8UWuiS84lSsDd181Y0WOSxhfUOQGGYMrNoZwtjZd0uX3V937i9byu1v3WD9LPm
 u3VcRb3GFFmJ+SKvu4IaHlW9TKLSFM7sCDFVSV3G//ptNsZK2z7IJcYUAvpPdoDX7K
 imfl+RHvNxgFA==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 33B7A17E03CA;
 Fri, 18 Dec 2026 15:10:52 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 15:10:45 +0100
Subject: [PATCH] phy: mediatek: xsphy: add optional repeater support for
 USB2 ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-xsphy-redriver-v1-1-f8f353a58012@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBswEYz0KuKiml8zLqzMtKKId
 zfq8lu8t5NCGErvbCfBwsrfKcG+MuriZxpgOCSTy11pna3MqnPcjCAILxBTofR9i8Lb4ChFs6D
 n9R7WzWP9tyO633Wh4zgBiuQzF3IAAAA=
X-Change-ID: 20261218-xsphy-redriver-8e67fbe371d2
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=SYz7sk7WBojWjzvt80YZKyrCIcCKxqe9xrM6mErgymI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJT7rXUfR8sRYhJeLBiFqU+OhM1QxbChTy9awc
 cCv+m6HbPaJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayU+6wAKCRDT67WWa7mR
 liO/EACqI9HW5fokdTPhUUavgj77P1YWVN2kscQ6sBcPvtToijEXEQT7/TuFko2ZFMqX/75NSqa
 gQ9RcD+smktvJR2AB5swKDBxzosKvKjRhvGQqeE/p1dZF0HPHtjomazqmlNFaG2JbZFXSvs7rxT
 da+Pc0lO5ozUN1aIw4wTsuSuGEpYCaJDvNGIDLm6oU4x5pk79fduvzZjSA4eG/148nGwj19xUF/
 fRUNQFBOikPJWwCp8kmJ0+erCDGpdU456bz5HtOeelI4GdeMT4iiLZ3B0/Th2rzhP5WXw8ZvKRt
 G6/mhoichp/AcGmKtk04da0hkNkipwFkcF5NgoHGNDTgKekwq0dH1H4TV4ikl7Cve7vFMGRrnsg
 xo9eVsbDSwxpA+JaRK2HaK+FZJrWrTnh9mQRvankatFXUDwcJNJ4kp3lyfblX29LyWwRQpvqNZx
 1g9+d3blkNUfL36ZLKd8OCbDUYFJ2WD/ZCHO7LFkUD7VX4hzdzXfO8xAVvWqYavfWatvJR7mbSW
 ZHwFIvyVBqGvtX2fheZUPf1RHd/bnywmbBoGGAwr/+UVnp1H8LdiyeTsXMx4wYkqS2yN4HosS92
 whDBAo8t9RLOvBeCgI6a13cBtjqrRmWYvLxl5InIA9BJPavciqXB/jwbIEB/NPQFeAQA/LMkgsG
 MF2sYZxdUU9ZBpw==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB2 PHY port sub-nodes may carry an optional "phys" property
referencing an external repeater chip. Fetch it during probe and call
phy_init()/phy_exit() on it alongside the PHY lifecycle.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index d3418ffb101..71ed66dfe48 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -107,6 +107,7 @@ struct mtk_xsphy_instance {
 	void __iomem *port_base;
 	struct device_node *np;
 	struct clk ref_clk;	/* reference clock of analog phy */
+	struct phy repeater;
 	u32 index;
 	u32 type;
 	struct regmap *type_sw;
@@ -397,6 +398,9 @@ static int mtk_xsphy_init(struct phy *phy)
 	struct mtk_xsphy_instance *instance = xsphy->phys[phy->id];
 	int ret;
 
+	if (generic_phy_valid(&instance->repeater))
+		generic_phy_init(&instance->repeater);
+
 	ret = clk_enable(&instance->ref_clk);
 	if (ret) {
 		dev_err(xsphy->dev, "failed to enable ref_clk\n");
@@ -453,6 +457,9 @@ static int mtk_xsphy_exit(struct phy *phy)
 	struct mtk_xsphy *xsphy = dev_get_priv(phy->dev);
 	struct mtk_xsphy_instance *instance = xsphy->phys[phy->id];
 
+	if (generic_phy_valid(&instance->repeater))
+		generic_phy_exit(&instance->repeater);
+
 	clk_disable(&instance->ref_clk);
 
 	return 0;
@@ -575,6 +582,9 @@ static int mtk_xsphy_probe(struct udevice *dev)
 			return ret;
 		}
 
+		/* Ignore return value as the repeater is optional */
+		generic_phy_get_by_index_nodev(subnode, 0, &inst->repeater);
+
 		ret = mtk_xsphy_type_syscon_get(dev, inst, subnode);
 		if (ret)
 			return ret;

---
base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
change-id: 20261218-xsphy-redriver-8e67fbe371d2

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

