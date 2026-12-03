Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4C3606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AebyR2po
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C3F840903;
	Thu,  3 Dec 2026 10:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sc73ErImnrPW; Thu,  3 Dec 2026 10:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CA90A4092B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796293151;
	b=iQQLfm58+UNvPd83uWpf6i+g8HBAXpbHQwt0/VlHa0ROj4l/VyEMSSXaYqt+pkuWlszD
	 SF09vv4C905HjfWkoCrNTL1VqSBGTthiqz4HuHMUfytChu9/T3npSXDC6KXQFsLQ/d1GQ
	 WsJwy3aZeDWMMEG82vmbdbVgMrSqlGy6mfdfrnf5pCQwV072pte7c48GrkLtMkZLXKVvc
	 8qbhaBs7VzOMdPlfSyPEL2NkHKowqtOgENf/8dRk33P9Vf8ulm2WCpl11boOR9CCf+ISP
	 THCRt+MS+sYZJsCpvLAo2AMzLyRKxJBVRP04ProgN/tIQMrTh5aZBbQZGrN1LuWQF3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IoFJasoMhSZcN3HJdgACisxWftaKb+zlinnVGkeKBhg=;
	b=HeC45PEh99E125njul5L764zB+QTOVct2bSsQ5u2cTdY979rKN3OWv/tTsCAFcM5kwxN
	 /PfhLr/sdvrS3RvzNfUh5VTSS8yyVLvOzt44h61yVzUCOTACg3CqTnwWdxzbx2n+nbsTl
	 2ZPOTlQJlhVVH58Vzz0EYyjP0dXtg2Vd/d+O9RvBuG16d+YHuU7ps3Jq7mCZ1E0hiqBZK
	 yCCF/LnN6szeu8kAyBc4VPjO9DfBVTbWWErCzhWJT2wMj1U9YlR+koIfccGWBYuw1diCS
	 8T0v2cDAdoziFVOoSOiNr/nRvT5g0/DSIHAZGUbzApYyT3SzCc/iy0FYl3g8tRcUZkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796293150;
	bh=IoFJasoMhSZcN3HJdgACisxWftaKb+zlinnVGkeKBhg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AebyR2poG0jXyQee9mLxp8bUZYkBP1RSWW/Drork2lJ315OaOTS2jWNEwXfXTnsXc
	 CgHcLEoNbulLMHLsLR/wCPrfZRFbC01W3dcGXLNvfEZEeZnIPceYeJ2yptazzyAHji
	 WlzD5ud817MkWtPTBhsjqpkwoJ6aUPjXD2bYI2Rh2oVQzLNnj59VHg81MZ5AHIRbZm
	 yvGuAw4tqCmluAXW2IpS7k11ZqPlIhz6RvbkEZvhD2rKVqpGayy/8iY7NPk2rYy5be
	 gHGLoM9fP1xrKyDSCo5eB/b28Yn7p5G65alq2Tf6mdCclWn6zB0AvBtdJDgYnTC59C
	 N4t72SAPDke3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA90A4092B;
	Thu,  3 Dec 2026 10:19:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 291B23DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1AD6A403FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpA1iwnUcaJt for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 013B04008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 013B04008C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:07 +0000 (UTC)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6B3AIfib078679
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 18:18:41 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 3 Dec
 2026 18:18:41 +0800
From: Randolph Lin <randolph@andestech.com>
To: <u-boot@lists.u-boot-project.org>
CC: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini
 <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, Leo Liang
 <leo.liang@sifive.com>, Peng Fan <peng.fan@nxp.com>, Victor Cheng-Yen Yang
 <cyyang772@andestech.com>, Randolph Lin <randolph.sklin@gmail.com>
Subject: [PATCH 2/4] net: ftmac100: stop sending each TX frame twice
Date: Thu, 3 Dec 2026 18:18:26 +0800
Message-ID: <20261203101828.1770357-3-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203101828.1770357-1-randolph@andestech.com>
References: <20261203101828.1770357-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B3AIfib078679
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Victor Cheng-Yen Yang <cyyang772@andestech.com>

The driver used a TX ring of one descriptor. When the FTMAC100 TX DMA
has put a frame into the TX FIFO, it reads the next descriptor before it
writes back the status of that frame. In a ring of one, the next
descriptor is the same one, and its owner bit is still set, so the MAC
sends the frame a second time. An RTL simulation of the MAC and the
AE350 platform both show every frame twice: the TFTP host received each
ACK two times. The second status write-back can also clear the owner bit
of the next frame before the MAC sends it.

Use two descriptors, in ring order. Also:
- clear the TX descriptors at init, because a send that timed out can
  leave a descriptor owned by the MAC,
- write the owner bit last, after a write barrier, because the MAC can
  read the descriptor before the poll demand.

Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/net/ftmac100.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ftmac100.c b/drivers/net/ftmac100.c
index 4ecf601f0a8..1a685cc4767 100644
--- a/drivers/net/ftmac100.c
+++ b/drivers/net/ftmac100.c
@@ -29,9 +29,16 @@ DECLARE_GLOBAL_DATA_PTR;
 /* Timeout for a mdio read/write operation */
 #define FTMAC100_MDIO_TIMEOUT_USEC     10000
 
+/*
+ * The MAC reads the next descriptor before it writes back the status of
+ * the current frame, so a ring of one sends every frame twice.
+ */
+#define FTMAC100_TX_DESC_NUM	2
+
 struct ftmac100_data {
-	struct ftmac100_txdes txdes[1];
+	struct ftmac100_txdes txdes[FTMAC100_TX_DESC_NUM];
 	struct ftmac100_rxdes rxdes[PKTBUFSRX];
+	int tx_index;
 	int rx_index;
 	const char *name;
 	struct ftmac100 *ftmac100;
@@ -107,9 +114,12 @@ static int _ftmac100_init(struct ftmac100_data *priv, unsigned char enetaddr[6])
 
 	/* initialize descriptors */
 
+	priv->tx_index = 0;
 	priv->rx_index = 0;
 
-	txdes[0].txdes1			= FTMAC100_TXDES1_EDOTR;
+	/* A send that timed out before the reset can leave a descriptor owned */
+	memset(txdes, 0, sizeof(*txdes) * FTMAC100_TX_DESC_NUM);
+	txdes[FTMAC100_TX_DESC_NUM - 1].txdes1 = FTMAC100_TXDES1_EDOTR;
 	rxdes[PKTBUFSRX - 1].rxdes1	= FTMAC100_RXDES1_EDORR;
 
 	for (i = 0; i < PKTBUFSRX; i++) {
@@ -194,7 +204,7 @@ static int __ftmac100_recv(struct ftmac100_data *priv)
 static int _ftmac100_send(struct ftmac100_data *priv, void *packet, int length)
 {
 	struct ftmac100 *ftmac100 = priv->ftmac100;
-	struct ftmac100_txdes *curr_des = priv->txdes;
+	struct ftmac100_txdes *curr_des = &priv->txdes[priv->tx_index];
 	ulong start;
 
 	if (curr_des->txdes0 & FTMAC100_TXDES0_TXDMA_OWN) {
@@ -216,8 +226,16 @@ static int _ftmac100_send(struct ftmac100_data *priv, void *packet, int length)
 			    FTMAC100_TXDES1_LTS |
 			    FTMAC100_TXDES1_TXBUF_SIZE (length);
 
+	/*
+	 * The MAC can read this descriptor before the poll demand below, so
+	 * it must see the buffer and the size before the owner bit.
+	 */
+	wmb();
 	curr_des->txdes0 = FTMAC100_TXDES0_TXDMA_OWN;
 
+	/* The MAC goes round the ring in order, also after a timeout */
+	priv->tx_index = (priv->tx_index + 1) % FTMAC100_TX_DESC_NUM;
+
 	/* start transmit */
 
 	writel (1, &ftmac100->txpd);
-- 
2.34.1

