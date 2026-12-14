Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C2E606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 07:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=acczpe2h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81550606B8;
	Mon, 14 Dec 2026 07:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QG2IjKoOMlHp; Mon, 14 Dec 2026 07:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AFD4A6060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797234225;
	b=aAsbAMExGQVbOR9dOegBQpqWbpwVxJhhWLqNYg/mmVNJODaoYzDw4aOh53mGlKGRO+sC
	 wvSHMpHVV1uFFDTOihjdr1oiZl7MfuBMT77v3k/CX4R5EqBSjiYWM6/ajmopwFHOe4Axc
	 9qSveSiWQ5NNMWa+CvfzNWVLzDadRxaI+JAYzDXb9gXLS1MEVCVuSLaVV5Q1inp2ioQ0g
	 8yzKpkz+CrGjkKo+quuyZh57Eg5SjC92pfaUJkUkh2t0gaitjUrOztYtSDkKUf5tr24mR
	 EGCOUvodg91XzzBpssR8YQkiiIY+pSiu0bD61PvPA7A9PLF+JLDJpNDgdrckpS0JklQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797234225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kR7EDzwCmPMZ7T3M0RujpqWTpiiP6gk9HGn2Wuspbn4=;
	b=fLt+NEu3DBONeZzhT0wGW6H2IorqJUWXRuQMNUwXO47/p1jZazamynGRW0ai68XiMz3J
	 mU3XkcnBlpLc1NRJ6FwWgGzWpG0evOF40smhEddwZTATMd7DgMIgfiRRbUvAx1aAXzobw
	 jKGbsmakPFITOpC5oTFIt+SnxqJzGETmvvcoEt/2IawBWn3BdnkLdTM4tv3DWQ8HmhDi9
	 0W1W4dCrbAPg5ZcT8OkgOMlZ4NETP7k44QXw8p6cOW2u0n5AkLhqWL6Eb2exodys3oNXb
	 9DfNdaN9hlVdAZUlVR2w/ufZ7u6/R3/cQYpmNftVvSSQAawIMMlB0wfGZKyp6LTV2QA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797234225;
	bh=kR7EDzwCmPMZ7T3M0RujpqWTpiiP6gk9HGn2Wuspbn4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=acczpe2h8iztJzEdmVtsddKrD1085Sba82UBz7GH8rS2+2npdpoz6nX8rsjweqkdy
	 duaVovuOuA8YcMBKWvpir/NXWU4rDBBp5iRhGK2olx6Ov+TFJ5E3jTdGxNEu7Cd7KQ
	 /ol5p+ePkva4MfM4XK90KMV6yYTZs0KUey2euq09H418UT3Og1ewfQcPKGxIeDlo00
	 n84uxZCf3TNfSs/3VsSc9C3pVp6rsFVTmFqr6hnp+an2OGCLipr6Jqvt9gAzkH51lA
	 NSHWiKUJkPp8mYVma3bjHFiTg5D7mcSIcTEqOhQr9HaDqRQox9mqO5CSWofGUQjsBN
	 LilePn/9n7diQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFD4A6060B;
	Mon, 14 Dec 2026 07:43:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2086B8F1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 125BB400A1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zTyYRuDp0P-p for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 07:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F55A40109
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F55A40109
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:41 +0000 (UTC)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6BE7h1gJ013491
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 14 Dec 2026 15:43:01 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 15:43:01 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 15:43:01 +0800
From: Randolph Lin <randolph@andestech.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
CC: Victor Cheng-Yen Yang <cyyang772@andestech.com>,
 <u-boot@lists.u-boot-project.org>, James Hilliard
 <james.hilliard1@gmail.com>, Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, Randolph Lin
 <randolph@andestech.com>
Subject: [PATCH v2 3/3] net: tftp: fix the gap check for block numbers above
 32767
Date: Mon, 14 Dec 2026 15:42:53 +0800
Message-ID: <20261214074253.4115628-4-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214074253.4115628-1-randolph@andestech.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
 <20261214074253.4115628-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BE7h1gJ013491
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 3ae8dcc446d..d01302b5ddd 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -452,6 +452,7 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	__be16 *s;
 	int i;
 	u16 timeout_val_rcvd;
+	u16 rx_block;
 
 	if (dest != tftp_our_port &&
 	    !(tftp_state == STATE_RECV_WRQ && dest == WELL_KNOWN_PORT &&
@@ -606,17 +607,17 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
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

