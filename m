Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BF1606A334
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TT/RL/g1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19ACE40992;
	Thu,  3 Dec 2026 10:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SceUOGvQ4LLx; Thu,  3 Dec 2026 10:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D59E405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796293162;
	b=iPv/ZnT5KG4LgqKHIQCJjQ7Xf/eckf7aXH09zHwV0olgUBUlNhcqwNQ69loeFxYY3cSH
	 e72MjnbjiFDdH4yuOt3FrbWmFBqzKjyh1F3FpKRf6y3A7VniI6Y5qSeRNQwOVhG7Xj9z4
	 7FlbSRJDoxeedxIkPusBGHd+4k95DDqTldjANEas3KDZGpngLr8QFJeQiWwZ0wHfCqjRG
	 FhR7/PzL/Eb+IgarrYbZCft86Bmn3oLZjtuIav3fK1kfy+Y5WZjYLgJlAFV+e16IFT/29
	 TzRuEMk3vshnO/9dS2XLaOka/iI8YxLtKCtrQPcjGL/exmM/8ivM1pnv2NxarMH+QSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293162;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZJUUDU48XN+ciDT8ryAEzup3Bxlurk1CndDGvWmPOFQ=;
	b=nDKPIst8cK7CfrmtycqSOiAsaOU9kCvL8muA/X9aH9L5spID1O0STI3Ay3CzLDPTLtll
	 xzOIaHhE1Td15tMDoS3/rwhBgI2zvxSASDZeZWO3++WXemedj4cSyBBDF3C2VvNFJslPn
	 /USdk9sx0YsSYqFXSEOR4VldpbqLi29XKvXD6RYq69grmso9GTjN9Je1og8RV36oMaKZQ
	 1QpS6IuGiZFRgT4xXLSJ60RlRytK5gHNAaxDsXi2eHzy7+Dx10mOcgw+TSjGXOov0fnt6
	 fvwA55yrfHZ7HuIIu+1VEMlaEBWSf5aG6bnpikK+CCQsHvPa3uq5e8gBkHMJGFKE9ng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796293162;
	bh=ZJUUDU48XN+ciDT8ryAEzup3Bxlurk1CndDGvWmPOFQ=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TT/RL/g15CWlJU5r3RBz7+Gua6xOCuYkFqYwZAIsya4tDwtH7eETKkHedKnmbnmw9
	 CyOm99Ggut0ckqSBCTVYaEYH/DtJj2x8BzFO6FiicVcJ6Q66bu+WlUwxlnFOgtTm5M
	 udSIPoE0I9wjjRfKv8ry6P9IIAzENhE/c1glQZU6m/wOPKzlauNg0dWDBJ359XlT6u
	 1T78KNGkka9NrL4YmefGATxkCaTGmojnoy4csvMDU69vvqgL833YKIw2dxWZzH8bRj
	 yTS9aKGYoVe9dUdIVPbADnc24qAvE5UniKQZR3Tq0Qp6zsZC0pJg5QMS8+BFCTv9yZ
	 1xx/9pML0oV5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D59E405A4;
	Thu,  3 Dec 2026 10:19:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DACE9BA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E85C040A11
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s_E7ZWBslzIf for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 22A8B409D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 22A8B409D9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:19 +0000 (UTC)
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
 by Atcsqr.andestech.com with ESMTPS id 6B3AIfc1078688
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 18:18:41 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:42 +0800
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
Subject: [PATCH 4/4] net: ftmac100: finish with an RX buffer before giving it
 back
Date: Thu, 3 Dec 2026 18:18:28 +0800
Message-ID: <20261203101828.1770357-5-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203101828.1770357-1-randolph@andestech.com>
References: <20261203101828.1770357-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B3AIfc1078688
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

_ftmac100_free_pkt() sets the owner bit of an RX descriptor to give the
buffer back to the MAC, with no barrier before it. The CPU reads the
buffer, and for an ARP or ping reply it also writes to it. The RISC-V
memory model lets a store become visible before earlier loads and
stores to other addresses. So the MAC could write the next frame into
the buffer before the CPU is done with the previous one: a late load
reads the new frame, and a late store corrupts it.

Add mb() before the owner bit is set. mb() is the only portable barrier
that orders both the earlier loads and the earlier stores before the
store.

Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/net/ftmac100.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ftmac100.c b/drivers/net/ftmac100.c
index d69f7d7878a..ae4ec91ab72 100644
--- a/drivers/net/ftmac100.c
+++ b/drivers/net/ftmac100.c
@@ -164,6 +164,8 @@ static int _ftmac100_free_pkt(struct ftmac100_data *priv)
 {
 	struct ftmac100_rxdes *curr_des;
 	curr_des = &priv->rxdes[priv->rx_index];
+	/* Finish all accesses to the buffer before giving it back to the MAC */
+	mb();
 	/* release buffer to DMA */
 	curr_des->rxdes0 |= FTMAC100_RXDES0_RXDMA_OWN;
 	priv->rx_index = (priv->rx_index + 1) % PKTBUFSRX;
-- 
2.34.1

