Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9426F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aCHCrod1;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=SNvPXq55
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F09C411F3;
	Thu, 17 Dec 2026 13:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id swIrpaypQzpQ; Thu, 17 Dec 2026 13:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4523541196
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514468;
	b=hF3Ouk6NQMzXqO9mZlX4XtJUYzq+GfhLLr+ZaadTl+/LmsXxOVXet1mVI5gjBwaeO1xj
	 JbLjU6gIBnOjDLGEy79hRAvW599kv/CjypPP87LvJ50CL3VNkUrbwGYkytgdIyvm/WAyS
	 0firLy+RhAA+g8VAzveyTjd58sCYq7Yj2cjU+/EkSi+hGnT6jEPrU8Eg7mKB4RhWwqP1U
	 K2R8ncM2Lrm8IkZFSHJOtRjacM1avrla1/jOyWExT6+oU6X2H8Zdep02bHYj3nhGDfzph
	 aCajTlAYkovjX5xTU7q8ijnVeCbwrDe6Ic579XZn1cFXkCafbhvmfEKnX4jS7fTxyKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T079qs88rlgnjGxihfrfKzWQXd7e9irsa0N0lZrSC/k=;
	b=OM4MyamqWmpF1CGi9rlEZxZhOO5gru6ewldeX3enQMH/9VR2FA9vnfJ7phtCThPLQ8Rr
	 lEtHsqHW2OhJyeHFPQsoh69vr1MYOu6+rTryPM1cnVCzXR6EtTWd+Mg7jGG6ggswLtf+Q
	 3CM30Ur/3N9ra+562wPR70pSnnl0CCgF667T6upc6hZptdOLJVKEZm+wm5XylIoUL+gAl
	 S2pBQR73dk42buV5YtaQaMyW9oVsFWJy+KgLN5rdaZozJMg/E/mYSXuWKP0yolJVBhwNw
	 cUD2H0/JoQUB4i1CQGIEIgfNJFnAB1C6b9jvgiKE9YegI8CZEhGHwl7Iz1q6dW8lBQQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514468;
	bh=T079qs88rlgnjGxihfrfKzWQXd7e9irsa0N0lZrSC/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aCHCrod1ZCGpfhZytpN4lXF65J8HBC+tXd75bglfpS/8RozbaA8tG6sUzh67ZRXrD
	 6OClyB7qb/4HVZOjGYYfTGe0BQzTuZ3N68wpVgiehsVPAzYRDUR/ReNijteWRoLDai
	 V6+MZOK9325wwGkCVzGIlJ+HS22vF5BR0f9jWZsxv+n3Pm6bSjKn7dIeTgGz1OCUWf
	 JYsnFA9phyjmLIR0aSUy8R5n70/wO8WL3tiWuXeosxdACNo89Dw9XFDZDVbmy9GfN3
	 6e6moZlD/p0sjlasI/M1dpqRSPkQd2pDxUBJGL2rJz9pBG4745Vh2LA8NmXdsA6Lub
	 HZQbnr1eURVOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4523541196;
	Thu, 17 Dec 2026 13:34:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D93FD111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BFB0A81010
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QEGqFuYAffC1 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBBEC80DA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=SNvPXq55
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DBBEC80DA2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476409;
 bh=T079qs88rlgnjGxihfrfKzWQXd7e9irsa0N0lZrSC/k=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=SNvPXq55RKTo1grLMIFxwSXYmIAG5hP5IFh0FBsEPCQozG1gBbmvNw7hRKhrs5GQI
 SWF/HA//ZUwK8JCy+PdUJIuipo9HNqMSJbqC1FoUJp2g+dJ+CYTdedaAD0Okd5Nroo
 CmDlBj8yy4ksYdyF1V4Q0+pvyE0tf62RlqTh0UjM=
X-QQ-mid: esmtpsz19t1797476402te3f508cd
X-QQ-Originating-IP: F6Cd1p/fkGFiyosBbxoBESpw9JhIuMi1IB61asINFHU=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 11:00:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8447155355465567902
EX-QQ-RecipientCnt: 19
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>, Inochi Amaoto <inochiama@gmail.com>,
 Jennifer Berringer <jberring@redhat.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH 8/8] configs: spacemit: k3: Enable PCIe and NVMe support
Date: Thu, 17 Dec 2026 10:59:37 +0800
Message-ID: <35F80CA06A7F2F18+20261217025937.2239726-8-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MO/pJlSEdRxLfh/451+YjkpcdpqzJt0Zc34+JJXMZ4PZkHtofGL9lAj5
 NB9zN+V8Yi4aBU6g+sSbTX98e/ItU9wfOxzxBHwxShXGY11qjmFV9ciJGDMOifo1SEiVw0M
 p5LbdpAouHf3BYvbCcFs3YkPsTO22EZKHzF0H9sdLPUCvROSoBhYI84N2fCPvY53PmS7RNP
 paMTeA7wT9LNKSa4M7w4murEj1PzFKRG05gFr59xK/sDy/jE/x/L6OX4zI8bkq7Gb+UuY0S
 eY6T4kozUz1wS2d9uy2rHE6NxeYO9FUvmnGVJHdBe+Lq4I4uhPeLwUdsK1A01pzNHDXqRTs
 lJrTp+g3TGjrk1D6IlruhAaiLp40PHYQ6RTozmlh506C+p2OGj6uYNwFbG8ZzmUUXHngap5
 LYkzHMEPUIkF4VqaGWnOyGwKgA8A2tVG/nXrlJDtKxKNwJqDKRRkTCaWM6Q5r/Wd7LTPjnh
 /95l1qxnIgUzA+U2jQH/RsWYIwd+bT0Ki8WZV3cPz9D/ciAfnmsLpaK6ItEm4GrLSiMkbEG
 MJbuqrM2RPylMyIgJ+BWC5RwwEFmr3cb4rzu8wqmXzaiBm2p3TGv5nXN/rRALk4cFoirGho
 1p6H+pFcJRsFZRJDwXsFscQH4UWJtnB3F+kdkI5tRukLSlCMqvxnwwz/lcNTD3jcksE3su7
 Bu8OT3G+KfTk/R4jtoeFtTfsmz01O/KHba7teFL7pDSgqj2xvamB1SrxJrbYZ22YeC/YCVG
 5or/IBDmsvmghX9srofvMqeqdP6RbDYwGtXreSucEjkxp+WV7orYwR82meY6uLRYeDcWynG
 gI4wNcdRW5ka8dspEdvb1rnj32BewOHW7+w3j8DA6FmH8zkiHF4k/wKnrVQalr4eaNB8R1Q
 GsHF/GKiFo322sCyY8sx2DRdvuhHg9b+9unnqe0+cVHPow/GXZExFOFirjHQDzvfI5z91mA
 yCEpDlKuAsmoAomTJvLjfay67qZKekGGXEOpCpan0kxFa7xcVjcvUMt14X8OLdF9FjAU30q
 qzC0qbSMVL6XmUFs2igGEkQA6gXM5OMZvriwDedZ9jOXPPOa34YdDDprJn+UigXfnU+siYq
 BzFNnRA9hsO
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:33:11 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable PCI, the SpacemiT DesignWare PCIe host controller driver, the K3
Combo PHY driver, NVMe PCI storage support, and the pci command in
spacemit_k3_defconfig.

Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 configs/spacemit_k3_defconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index b06c3273151..aba8a08b71c 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -24,6 +24,7 @@ CONFIG_DEBUG_UART_BASE=0xd4017000
 CONFIG_DEBUG_UART_CLOCK=14700000
 CONFIG_SPL_SPI_FLASH_SUPPORT=y
 CONFIG_SPL_SPI=y
+CONFIG_PCI=y
 CONFIG_TARGET_SPACEMIT_K3=y
 CONFIG_ARCH_RV64I=y
 CONFIG_CMODEL_MEDANY=y
@@ -53,6 +54,7 @@ CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_PCI=y
 CONFIG_CMD_DNS=y
 CONFIG_CMD_WGET=y
 CONFIG_CMD_PMIC=y
@@ -85,7 +87,10 @@ CONFIG_PHY_GIGE=y
 CONFIG_DWC_ETH_QOS=y
 CONFIG_DWC_ETH_QOS_SPACEMIT=y
 CONFIG_PHY_REALTEK=y
+CONFIG_NVME_PCI=y
+CONFIG_PCIE_DW_SPACEMIT=y
 CONFIG_PHY=y
+CONFIG_PHY_SPACEMIT_K3_COMBO=y
 CONFIG_PINCTRL=y
 CONFIG_SPL_PINCTRL=y
 CONFIG_SPL_PINCTRL_SPACEMIT_K1=y
-- 
2.34.1

