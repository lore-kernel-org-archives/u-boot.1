Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D578E606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kEtNj1W+;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=W6ZRLbPK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4C5160785;
	Wed,  2 Dec 2026 04:40:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uPjXdDQzeDf2; Wed,  2 Dec 2026 04:40:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9BD760781
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796186409;
	b=IqRCyu6ZRZFba8lI1MvAv8aEfj2LVBUe8MiG1jo989qMmA+XxGgJo+eb8NIRism1ZFpA
	 fa+4bUoa7JDc6Jz3CXuwx9J2TzmQ4b4+JrVEMHY7CfnuhTTgFjVRSMiMR/E7BmCJ6HfOw
	 uaNdATp/v4XCUbzOlXs+OgI9rNfGQB5cVDJo1JC5S7WueNwDBo8jI61UnvGCpvjpuBb13
	 8EG73amGLZlJQnx/RK1InVDaglRWddQcVWy8Cq4vN0dIw2C80NKG/e44cKWaBPTR+/YaT
	 3YGv4Hwj8UPQDz7Bn9lviYeXgZCAPLPfW43gAk5cpdBgbUZ87s98n7b+rkPMx8vAqvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796186409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v7xFaoTStomza1pr1qOuQLi5ETgERvMBHU07RcxBhJs=;
	b=CVwyS1gW7/o+GzWwmnrR3aFOVwBhEQs5nbOEXqmWsCV8yeLGgv00ps3HZJCsEnw9O7Tu
	 UtZamcS+pYbB/c6Rxr2MNMn66t7U2FI6wgtdfAqrJLG66rKEqtC5+FIyVIr3RRnnHnHiF
	 aVxFJtw/ANdkMaPm5z1KOVMnbqAGi9+uLxxfDHjFizz2GvNWSLPlZ+i+2P4d0LmkNQ52G
	 H1eP9ohyAO2jYKjiDf9uBmftawduDRdOpfhb61fAMPwYMQzt8En0lXR2ITBTNYWlY6ZjR
	 aw1lci1FM/o2kpqefQCILgDzhDezY/We8vDCnX6SXonZd/vlJeYDrwH8/wT8429763g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796186409;
	bh=v7xFaoTStomza1pr1qOuQLi5ETgERvMBHU07RcxBhJs=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kEtNj1W+516wJex+DIjeh6y59GXXB4UJs44+6ijlON+5D8Ya7Bg0qU9TYBFVG75kF
	 BoN2me+VQSR1Ag9DqeUaMbdtT2rFtbVTvpd+cV+cFNz1P1NFXuzhSzpcz5P46PHJKO
	 0DUeanwZCEmei1HBapc8CKHaZUKurp0XKB5r8Vy0asAzXW3zeWCkcNdhUei2Odbrwa
	 r2oQ1p1+tWstwL/4F2ev0wsRc+PsUnLT0jgZIfFGjMzu7u2ZHXtgfJarfXZfAPPP8U
	 go0aA+/LGSI66NgIFIN8yhROVm6++Abe+x3wmu7M5TxiqYkjyj5QT2NMkNe6XcjJy+
	 0FDCU0wyR99Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9BD760781;
	Wed,  2 Dec 2026 04:40:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9515D325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:40:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7AED980E71
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:40:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mExrgZEl7G1U for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:40:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D1D980E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=67.231.156.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.156.173;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=379682907d=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=W6ZRLbPK
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D1D980E5F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:40:05 +0000 (UTC)
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22wDOR1180722; Tue, 1 Dec 2026 20:39:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=v
 7xFaoTStomza1pr1qOuQLi5ETgERvMBHU07RcxBhJs=; b=W6ZRLbPKod0pczmg2
 go1eWUUDYuzC/DB7Af0p9CEbhQER3NigkfETcCqRzO4e9mL2EArueXLXcAjUarjU
 WvuxULdoEYm559zWm5OiasJtsRc17wGTkeIkSYZiD1K2CdJTlZ9j/HxjrfU6JSJz
 AYTBEhGgNflWgapdWksqlPOTmcarKcVOIbYnH6FW/PImlBMLKNMkJVQl8riYQayh
 RvxYOCVku7uo89747USctAkYRhg/agFBkH6cOX2HieFvcXNKoi4nh+KnwGALmL0A
 Gr2Z3PKPdQpjocZKMuh9a+G6yDc5IwYxhXDukrz8GB0kSBqFBD/tARSyr0LPEobu
 4Fizw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4ja71218n1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 20:39:56 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 1 Dec 2026 20:39:41 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 1 Dec 2026 20:39:41 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 446733F7068;
 Tue,  1 Dec 2026 20:39:36 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Wed, 2 Dec 2026 04:39:29 +0000
Subject: [PATCH RFC 1/2] net: dwc_eth_xgmac: add the MP201 config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rfc-mp201-mac-v1-1-7a6be718f52d@marvell.com>
References: <20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com>
In-Reply-To: <20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com>
To: <u-boot@lists.u-boot-project.org>
CC: Boon Khai Ng <boon.khai.ng@altera.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>,
 Johan Jonker <jbx6244@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>,
 Akash Nair <akashn@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>, Ratheesh Kannoth
 <rkannoth@marvell.com>, Naveen Mamindlapalli <naveenm@marvell.com>,
 Alice Guo <alice.guo@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>,
 "Peter Robinson" <pbrobinson@gmail.com>, Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=FO2OVOos c=1 sm=1 tr=0 ts=6b0fa11c cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8
 a=MyJo1J6-ePjg1mlQQJ0A:9 a=QEXdDO2ut3YA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX0644UprHzA15
 N4U06cCHxnH4M15s9pF2fuIDEWhJpQwszgBLx5f7XhOmOcGN+MZLG96khfRwk/a4o2C4xMXK9gO
 Jyc/lvt5sfzKtiy2o6KlJIiNStJB9XPgMOOnhDoy7eKAXX4rOGwVmNDHI9ruNXZLOl0G1A7t/dk
 CI6x45v1+9LmKinxDtValix0JmoTZ8tYt1ezFmi0QR8xJnTiewDnei2AvvH16BGfgwjgpHENlTO
 jE5zVeg5qP6IirDuIaCWTkA7kgHJSaxY9z1cJgSBqbvUQbO0Z9USBY7JEuHT/tpDTTufJ+HYL86
 uWH9KpHys00WxFyUvXPIraPcOHAS0/r4CHPvSXCU4JNWrkDMUUUmhLlvl/cCcnR3xGUq8W1lPf5
 OGmZFGU7zQlzIz5WJA1kna/o01eaM1bMLYu2KFU2k9qCOOB10EnWXE6QPQoF/YVLXfcIGBynezF
 ylBN2xozazXF7A8rl3A==
X-Proofpoint-GUID: lpiDLHZxgtfJUopMzIcnzqZlBa0Im9Yj
X-Proofpoint-ORIG-GUID: lpiDLHZxgtfJUopMzIcnzqZlBa0Im9Yj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX9uy7HdMXlu9f
 Q6vwTH9R2saVJ/FL3BrRcPIR/nrAr6q4a6Bkqb77ZVDxUZ5lioPXOINU1RYw7204jSlnq4oJ0R3
 yCdFa4ehZlbOLaj43mxg44VbZKhY4tE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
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

Only list the "intel,socfpga-dwxgmac" compatible when the SoCFPGA glue
is built, so that the driver can be linked without it. Add the
"marvell,mp201-dwxgmac" compatible, used when the MP201 glue is
enabled.

Signed-off-by: Akash Nair <akashn@marvell.com>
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

