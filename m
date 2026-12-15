Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB28606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aNhQt280;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Yr/rtDfv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5085A80D48;
	Tue, 15 Dec 2026 05:45:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GeaImFqAvXAy; Tue, 15 Dec 2026 05:45:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61F4A80CC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313538;
	b=OzJd0ARPmyHB68ZiwONXJTTuOMSTx8sp5WI77vLqlGTV5p7m+SOz7uoAxTqpVksNZW90
	 nDYA8gtCDw+TMtSxPzkXN4RdIQy7c0+70pYfhvIJRVHpT0qH0rfqfh6SX4FXbs0gyrOWh
	 VHgpbQfdaOVfMUcWBhPxi+siptQHM5chFG/REHpO9/fcUWBavYpphZ2I6OTVnYQghpuPW
	 Z95QAz2WNt6+P5wSSZ5rF8+HNbDSUK3N9yFSEreo7V7xqwx23f80xPafyCjYPX5FQJcAz
	 FmKyiF7hf6j6DdXYdXz8cXa4nVZulq5b9bokBkep+XqNJyFuGFIbRk5yzWY5dHcO2nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jpRdDw08TjT22tWXSHLTuGMES2XmIbQeEWbOBANuR+0=;
	b=Z4tw6Plvy2hq+3tUCNtPVsqykkC7yR4XmuWTsK7ywEw26i9YaE+7XRuf6wWuV9xMVUU6
	 xVYbI1EGrltSx198ufPVcNCFYpigLOFIEN/N/fHDQ4itr6slNwp+B7bO7lggK+0niF4ZQ
	 EuQvT9ThrIVV35LoxTHvygfstFsY9njc0wu2deeg9XvGPyjxyKTGDCyhwxtQegSTptNZb
	 kpaWa7FLNv3nln+4vZ3UUMnd0JNmlt8GXo/m0ayAWXFQeXzB8jzKNe/MKHKJZ1vydydqD
	 1228yb5AgJtMkH4hwccxFRdM4wBv85q/ffuPZQHnIOwhb6QQS67CuKVd9HrycO0Nukw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313538;
	bh=jpRdDw08TjT22tWXSHLTuGMES2XmIbQeEWbOBANuR+0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aNhQt280MXrxuU6uKpoFfmnu/VeWtKXjCCR/UbKGlRotDlRUF8ewoXkLWR7huqIPs
	 HKTm3Mr9CZYjnqkhhhxMyJz8FMnT1TtCyJrdyduJnzYNfFNnDifATkfiUXOSL+SV0b
	 0K81lZjafUC5XCauEuPSPQuS6pd6sGI7e7w1bJGelxEq0CwSxaYeXttFUAqZdbDp9V
	 c1zly3rA9W0mDuE4BDeIsHuAvBZjQVyZwTz/43GQQJsyp+e3gkH1Si85OJvujvFVOW
	 f3opTYqVYWvL2/vSSpxv4/y9kChBaVinvhXSVMwsZrWF03dSL7Ksj/iV6Ke2MhCSCl
	 ajLL4b8EhPaGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61F4A80CC2;
	Tue, 15 Dec 2026 05:45:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2FBB1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 94BDD400AC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UsxdY_Y-SbIl for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:45:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DCAAC4005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=3809abfed6=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=Yr/rtDfv
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DCAAC4005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:35 +0000 (UTC)
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3JCns230795; Mon, 14 Dec 2026 21:45:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=j
 pRdDw08TjT22tWXSHLTuGMES2XmIbQeEWbOBANuR+0=; b=Yr/rtDfv2V19lGlmm
 9i0UbmN88ofEFmW+n/HafqahMR9xuD/ZgyR4DNgMwSQME86O6wPd+eVa7z8MpHY1
 kU9b56RfezxRH1cgwkBUenh35BR1Tx4dzYtX/MfV1d2HDkstjLW+E/fXH3xe+6Ey
 OAAwh5Jw8bJHlqkk+Rg2Ll2TLZc0qk2CizlzwB7aftkSYdZ3czizHRq+WEm8rfRe
 3JIC7//+ixNmXIv4mQWxIXov+HOkbYNxRpa9Dx6ldCLop+c5qZ4ce/cNRTbbAw4m
 bHEZCXBUyIPMOpGD4MTYfsHhNJT5cBru5rfXD5OOT0QdS7nDj6bSfjNtrflFSiv3
 hgONA==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jjda2d2ee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 21:45:28 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 14 Dec 2026 21:45:28 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 14 Dec 2026 21:45:28 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 9ADE03F709A;
 Mon, 14 Dec 2026 21:45:24 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Tue, 15 Dec 2026 05:45:11 +0000
Subject: [PATCH v2 3/4] net: dwc_eth_xgmac: Add the MP201 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-pcs_mac_glue-v2-3-45e91f62aafc@marvell.com>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
In-Reply-To: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Akash Nair <akashn@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: vGLNIzXVNr9845Hb2EsZNSNJmA7NUWs4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX5YUHzi3V9lpt
 RoAv0xuyGUvebyf69te1aXhnUtdzqyxSSalmkBvOE5Q0nJcwzDH32LE8Jt2I+dbrsLeTI1UPFBj
 mIbxy653ItlSFuH8XzKjaiRStAWuqNGhoh07W1ETAF1ESSkUOLRgOFRJmq5+3BkmCdMBxlW1dm1
 Z+7mysQCCDXMcn/8ZnsknhETHfalQqa6jW1phk1caguOfgVJ8n8Z41Up6qiHuHpnNVqbJxfeDeI
 FFM9e9ceVrPcPxNf2GeOBJpbmxdgWjF0ihvMZAClRT5j8jMIaUlT7Bd3+y1AL2iFIvnHPqspU8O
 pJAGr0ccGNlxW+As7vN6JSCy4bejDyAqgkyLbKFTi4slHMP/RtKW36GidabQprVhgEa1cLt1U/Z
 X0Bj26tkAOS4oDujtc+xRlIwnCTaTygesUpes/ycpSQca3e7r3DmHsrvbtuWZNu7JxmfXtWyvBU
 OnaqPwy2zLQTio84yIQ==
X-Proofpoint-ORIG-GUID: vGLNIzXVNr9845Hb2EsZNSNJmA7NUWs4
X-Authority-Analysis: v=2.4 cv=J+I/fwnS c=1 sm=1 tr=0 ts=6b20d3f8 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8
 a=MyJo1J6-ePjg1mlQQJ0A:9 a=QEXdDO2ut3YA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfXzW/YFpP9LNVA
 OjGZL4X5HBgUnmwjXq8vlTNIkpDNLrGyEM+WvBOPLkeM6jAUDlhJCAtCUNNOfsEGuQJmvfbZ0QV
 muGghiQDahqrmItW4ZJYeD5OnIPtWRM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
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

Only list the "intel,socfpga-dwxgmac" compatible when the SoCFPGA glue
is built, so that the driver can be linked without it. Add the
"marvell,mp201-dwxgmac" compatible, used when the MP201 glue is
enabled.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Changes in v2:
- Rename the subject from "add the MP201 config"
---
 drivers/net/dwc_eth_xgmac.c | 8 ++++++++
 drivers/net/dwc_eth_xgmac.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/dwc_eth_xgmac.c b/drivers/net/dwc_eth_xgmac.c
index 4e664a88f68..b82420a0537 100644
--- a/drivers/net/dwc_eth_xgmac.c
+++ b/drivers/net/dwc_eth_xgmac.c
@@ -1200,10 +1200,18 @@ static const struct eth_ops xgmac_ops = {
 };
 
 static const struct udevice_id xgmac_ids[] = {
+#if IS_ENABLED(CONFIG_DWC_ETH_XGMAC_SOCFPGA)
 	{
 		.compatible = "intel,socfpga-dwxgmac",
 		.data = (ulong)&xgmac_socfpga_config
 	},
+#endif
+#if IS_ENABLED(CONFIG_DWC_ETH_XGMAC_MP201)
+	{
+		.compatible = "marvell,mp201-dwxgmac",
+		.data = (ulong)&xgmac_mp201_config
+	},
+#endif
 	{ }
 };
 
diff --git a/drivers/net/dwc_eth_xgmac.h b/drivers/net/dwc_eth_xgmac.h
index 90c2e22997c..d1d70aba313 100644
--- a/drivers/net/dwc_eth_xgmac.h
+++ b/drivers/net/dwc_eth_xgmac.h
@@ -297,3 +297,4 @@ void xgmac_flush_buffer_generic(void *buf, size_t size);
 int xgmac_null_ops(struct udevice *dev);
 
 extern struct xgmac_config xgmac_socfpga_config;
+extern struct xgmac_config xgmac_mp201_config;

-- 
2.43.0

