Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1E9606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SlLqtAVE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B73A8619B;
	Thu,  3 Dec 2026 10:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8NFopFft_EmX; Thu,  3 Dec 2026 10:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D47A8618A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796293152;
	b=JpWj+OR5QKfKJVzBcUXmw+cPrggQ5NsndqwavFzVV+6/57j7pOj6xbBqP6oDvp5/XCoP
	 NRDPGAemCcsqvfOnK32nlzDSlqZQ1CoLCTsI/yj0Kh3WIMveKOcw4bHs3xF4iSWVV3fMC
	 K/UTGqIZX+L+iwnm8pbqHMkLYi7j9y3v6KewCPDMgvRiUpzUlOu+bAndZ+ZGtVXvXmx8t
	 /sX8F+8Vh2qaTNtTIX95cRZjgIiAjv9ix/WduquHs/qB08jRSKAKYcjbCOA17ohSRNsxU
	 eg3Y96etogM9SkAm+0uyS5L6BKFW8lhexl/UCUk1PVjY7L3KGPwtxXa1oqRFfp6ndfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zurcC8POCly1lkYMDKojtYfA+q4Cfu+Fjhhx407GJeA=;
	b=Oc89dYEbIh2yquyaHfMpEptfgq9o6TNaARDtm4B8jhTW8AE/3ucY1YANCb3kOI6W8D3C
	 QmsUE/37+j1vJh1T73JS1Cow+3IOqjZ5kcf141xk4QUrFcTxPLg3uJkPgLnHg17L4aYm6
	 HXTmrPiVZHZ2FNG9nmGyfcMU/tH08UelVSnrJtzjnNOJP1JEvjhAnvs6KYlRjhTMWl2iz
	 06xrhnMNZWMnQsSKUyvp+AbfnoBMSj9ER5Z0vigbQ45I94u5Qa/9nbXqKxIEco07wQith
	 Ihkap4WZTAa7A8GCTJ4AyZhX4VfqNJsLH/VnUFozJZYOLB80jDMdn+6yWEgIRKBUg4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=andestech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796293152;
	bh=zurcC8POCly1lkYMDKojtYfA+q4Cfu+Fjhhx407GJeA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SlLqtAVE2RBGFSl8yYcYCEgPmxnOtj2emWZvRPVuw/a24ySpkMIKllXAiUz5IpMK2
	 THZjOhIoAOavU3Tt2S0rP5wPp+B3TigZZz6vOhrSh4lFmAtHESi22aaBYNFPjuPi59
	 MZ0z5Ou9mqLxEKsIdZ2X0qihZcckkBgM/obMN71yOXU+1xn9QcPuyfqGlBgibyH5Kr
	 3KnoOwaoBxitwPnjm0bAIQn5GFC5J/mKrzwSLQO1NIJMBTHS8Yt+vl9fp++Sa+sKcb
	 3l4/K3Sf2NfY+rFYj9AngWI/5tLf4ekNghsjsx/GKDpxu3jROu2UIjrv1mKtNpLtLt
	 tShvvJq25tHiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D47A8618A;
	Thu,  3 Dec 2026 10:19:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F98D96F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 24E2286125
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CADnTqG12wRg for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 530518610E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 530518610E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:08 +0000 (UTC)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6B3AIfGt078681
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
Subject: [PATCH 3/4] net: ftmac100: give back RX descriptors that have errors
Date: Thu, 3 Dec 2026 18:18:27 +0800
Message-ID: <20261203101828.1770357-4-randolph@andestech.com>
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
X-MAIL: Atcsqr.andestech.com 6B3AIfGt078681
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Victor Cheng-Yen Yang <cyyang772@andestech.com>

When a frame had an error bit set (CRC error, runt, too long, ...),
__ftmac100_recv() returned 0 and did not give the descriptor back to
the MAC. The caller frees a descriptor only after it got a frame, so
the driver read the same descriptor again and again and did not see
the frames after it, until the next network command reset the MAC.

Give such a descriptor back at once. Also read the frame only after a
read barrier, so that the CPU cannot read the buffer before it sees
that the MAC gave the descriptor back.

Fixes: 750326e5d540 ("arm: A320: driver for FTMAC100 ethernet controller")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/net/ftmac100.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ftmac100.c b/drivers/net/ftmac100.c
index 1a685cc4767..d69f7d7878a 100644
--- a/drivers/net/ftmac100.c
+++ b/drivers/net/ftmac100.c
@@ -182,11 +182,19 @@ static int __ftmac100_recv(struct ftmac100_data *priv)
 	if (curr_des->rxdes0 & FTMAC100_RXDES0_RXDMA_OWN)
 		return 0;
 
+	/* Read the frame only after the MAC has given the descriptor back */
+	rmb();
+
 	if (curr_des->rxdes0 & (FTMAC100_RXDES0_RX_ERR |
 				FTMAC100_RXDES0_CRC_ERR |
 				FTMAC100_RXDES0_FTL |
 				FTMAC100_RXDES0_RUNT |
 				FTMAC100_RXDES0_RX_ODD_NB)) {
+		/*
+		 * Nobody else gives this descriptor back to the MAC, and the
+		 * ring stops at a descriptor that the MAC does not own.
+		 */
+		_ftmac100_free_pkt(priv);
 		return 0;
 	}
 
-- 
2.34.1

