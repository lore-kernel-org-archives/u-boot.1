Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314FA606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u0ukNy+z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 091A861641;
	Thu,  3 Dec 2026 09:26:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k_SwooprNBUg; Thu,  3 Dec 2026 09:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4896D61787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796290002;
	b=SxifnIwN08ke+T2r7pTXUav8JvWDT82R++OABi+6boyXnaEkqdUpiY2VH7yo2hH9/2Wc
	 ZXBFn8WFqJCQGn7Ck+oYtJuswKxzF1dTzN+I0KZR+1evXq9EPXAyMCjtth8h+ElMYcSxk
	 I1M6oZKA6adkkhRZcOQQEnhh4snWvFjsnSZA3x/B8hmT8owEA74Jt/lz3LlPMaexSEgpS
	 Ng/K+DfPUEWraDN6XbLkZYNXFbOcVb2Ez2/SOny/V+fMs/IqrUrckq8HBOcqwq7n438gV
	 QbcJwlVpiAUTiKiXKNOeTGQpXN8Myg6tPN4wmfXNvaXmPvqPADXfgv6dsTniPtYSEYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796290002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gCjoZftyG3eCU+Q6uM/XiW7QRrIqjfOZL0XL/s6nF9U=;
	b=ItvsQyhYkHyOJVmEtmPUrbz3qsLtOMGW0BtIMJJ0EwDLjsDfUGQw+T3Jmc97Ssy3sggr
	 TyjSM28xmo4HoCZn8UgmtwHUAVpBWWAb1g5heMVHf0Me+nSPGeN9Zt7yJyHoxCd2Ksksx
	 ytIx/tdH6WcVMantK8tbkTaRxO2p2RKJ/AAG9veAkbQ6bbzDsXvbO4j7QXJOgLWgG4Yxr
	 oY/+JvZHPmFxk9mB+GhDXUkyRj+RsGm5uaCDFOi4o5GwndRb9Nhum1Y+gmkqlmbtT1o9Y
	 haOtCN2X1TjsJk6VS0XP6ttGGSVJKR7XbDSiJG516h6t7G1jx34GhgHxd2gw0hr2HIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796290002;
	bh=gCjoZftyG3eCU+Q6uM/XiW7QRrIqjfOZL0XL/s6nF9U=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u0ukNy+zzFM1YwRALe+2mn7FVpMduT4cGvtF1QaYufEPLJFT+HMbmTMreCpQtCoJ5
	 R039OuQ18XlUbC3IveRwNHnPev5+0auCi1V3+IXt6ochRqno4MXK+oz3yW0vgmZt+m
	 MTRzIOX8N726RzgcmU5nuenSjvLQiM6UvU30ziuC53neH9pFO3n8MyzzgZ4OrvwWRV
	 7adadzX1yOCMq3xkMZdcf01O45Ox1l34N9iYlSZp5qFi6Lgg4rami69yHyCYejA2u6
	 EE3A4Ixx39oftuIGhJvJAHGUVCia+j5bYW/1tph+lg7UVX8iQ47T0NuoOS5B2FcP6N
	 iuJo4UZlG/zbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4896D61787;
	Thu,  3 Dec 2026 09:26:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0220C40D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC2C086472
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HCsfq00uyvn2 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4D5F86473
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E4D5F86473
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:38 +0000 (UTC)
Received: from Atcsqr.andestech.com (localhost [127.0.0.2] (may be forged))
 by Atcsqr.andestech.com with ESMTP id 6B39ON1c047603
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 17:24:23 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
 by Atcsqr.andestech.com with ESMTPS id 6B39Ngpl047336
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 17:23:42 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 3 Dec
 2026 17:23:42 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 3 Dec
 2026 17:23:42 +0800
From: Randolph Lin <randolph@andestech.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
CC: <u-boot@lists.u-boot-project.org>, James Hilliard
 <james.hilliard1@gmail.com>, Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, Victor Cheng-Yen Yang
 <cyyang772@andestech.com>, Randolph Lin <randolph@andestech.com>
Subject: [PATCH 3/3] net: tftp: fix the gap check for block numbers above 32767
Date: Thu, 3 Dec 2026 17:23:28 +0800
Message-ID: <20261203092328.1392773-4-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203092328.1392773-1-randolph@andestech.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B39ON1c047603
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

With a window larger than one block, the receiver sends an ACK of the
last block it has in order when a block is missing, so that the sender
starts again from there. Old blocks get no ACK. The check for an old
block was

    (ushort)(tftp_cur_block + 1) - (short)(received) > 0

The (short) cast makes every block number from 32768 to 65535 negative,
so the difference is always positive there, and also a newer block is
taken as old. A block lost in that half of the 16-bit number space is
then found only by a timeout.

Compare the 16-bit distance of the two block numbers instead, so that a
block is old only when it comes before the expected one.

Fixes: 21a265c0d1ef ("net: tftp: Fix for DATA ACK for block count out of order")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 net/tftp.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/tftp.c b/net/tftp.c
index 58419ba403f..a212c31ff82 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -452,6 +452,7 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	__be16 *s;
 	int i;
 	u16 timeout_val_rcvd;
+	u16 rx_block;
 
 	if (dest != tftp_our_port &&
 	    !(tftp_state == STATE_RECV_WRQ && dest == WELL_KNOWN_PORT &&
@@ -605,17 +606,17 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 			return;
 		len -= 2;
 
-		if (ntohs(*(__be16 *)pkt) != (ushort)(tftp_cur_block + 1)) {
+		rx_block = ntohs(*(__be16 *)pkt);
+		if (rx_block != (u16)(tftp_cur_block + 1)) {
 			debug("Received unexpected block: %d, expected: %d\n",
-			      ntohs(*(__be16 *)pkt),
-			      (ushort)(tftp_cur_block + 1));
+			      rx_block, (u16)(tftp_cur_block + 1));
 			/*
 			 * Only ACK if the block count received is greater than
 			 * the expected block count, otherwise skip ACK.
 			 * (required to properly handle the server retransmitting
 			 *  the window)
 			 */
-			if ((ushort)(tftp_cur_block + 1) - (short)(ntohs(*(__be16 *)pkt)) > 0)
+			if ((s16)(rx_block - (u16)(tftp_cur_block + 1)) < 0)
 				break;
 			/*
 			 * If one packet is dropped most likely
-- 
2.34.1

