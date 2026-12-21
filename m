Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E1E606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 08:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sbR6J2el
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46463405CC;
	Mon, 21 Dec 2026 08:22:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rf78mlk3VIPK; Mon, 21 Dec 2026 08:22:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 33375405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797841321;
	b=fqrjMGC97mPxeAVA++/X4e3T2GBwRJnpT0REMxE3556MnZDR2iznLmwzfsnd1VhRoAUo
	 hL2DKN6V8GvMTkDwowklx1q77hOOyK1IL0BrL0gLmMXoEhfsGZUBni2LS0NLzAct4LxQ3
	 urqg8paU9G5elv9dUGSHfNlIiSQ7Kb/BGHkZ1d7aE45jwXJF4i3Ko7LwlPpU2jlQOOWlY
	 FqQWlsm4GNf2TzvuLkfwfL1FVSuzWPswryjjEfgFCaz2eQeOA8MO21zRFMrKpHkoZ9saM
	 bNfm5zqnHpu6ab38PTORqoI1PrnOPHZbO5LZpQJOypX/rdtTdGaT12ZNE6CJK0OEo/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rRuEdUXG7kl9wfm2g5WPHRH/P5RBnrNqI86DMyI2X+k=;
	b=XndvPAxADdL10Ikcd0erK0TPh5DvbVl4by2mzX10Yww2DLxgHWCy5EY7FZ5wDrJQgu5G
	 KHxq2Tg9mdqlWtEoX5yFZHSrliRtblcU78QLrHgARcYQdW7PjimksxkkrU2p08pajds+N
	 gglVB0s27HUqGR4/WXnmDVbVi6g/4bkVBo5RP6edu+8WlnX/zVD2GOA+zIQ4Ti2srsbKT
	 WTs+9UdletEwjinGpVhWwEQKR0u84N2qsBNQ7zszRY20UaYJteoOyQYzbxcXu5wseYxDf
	 KZ4TJYaPEZiWwDEDPaNvrD6+6Ep2yGYU55vgnjXWmcjq2GxU2eJwx6KPD/Y+fsTuhUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797841321;
	bh=rRuEdUXG7kl9wfm2g5WPHRH/P5RBnrNqI86DMyI2X+k=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sbR6J2elHwsqAmr6E8C7+A1cNeRcg9Wk547Xe/R2/dPkRsCwNAiTOFMzudd49l0sM
	 5yWV5NO/X3qziyRsScJXaiUr5Z1c/uvBNb+ryKZ7B8IvPl+ol+Byw1tKyJoLzi7Oou
	 QXXjqoSpkd2sWjN86T6GoPN0sUBFSevcgHTKX/1Xn/R8WbdzR94L4b/RL6IaXVbT0V
	 Hn2IdfwgGKJTaANldGtunr9XJsCN9Iv58Wo61FYeWATSErIic9jA0pKqPTSUD1Sn+I
	 FuS39IjXGxxk7U6MYHB5o0NYe4iQjyndVgbum0RCB1SkKDVKzaybMJW/e/VnzA1N6i
	 Lie+q3lhcRJpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33375405C0;
	Mon, 21 Dec 2026 08:22:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B0002105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:21:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AD7F060622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:21:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q_v1FVpGl0BR for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:21:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC28260621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC28260621
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:21:55 +0000 (UTC)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6BL8LLrW021287
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 21 Dec 2026 16:21:21 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 21 Dec
 2026 16:21:21 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 21 Dec
 2026 16:21:21 +0800
From: Randolph Lin <randolph@andestech.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
CC: Victor Cheng-Yen Yang <cyyang772@andestech.com>,
 <u-boot@lists.u-boot-project.org>, James Hilliard
 <james.hilliard1@gmail.com>, Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, Randolph Lin
 <randolph@andestech.com>
Subject: [PATCH v3] net: tftp: answer a repeated write request in tftpsrv
Date: Mon, 21 Dec 2026 16:21:11 +0800
Message-ID: <20261221082111.2152849-1-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <dc53cbc6-87a7-4f50-b321-149d03f438ac@arm.com>
References: <dc53cbc6-87a7-4f50-b321-149d03f438ac@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BL8LLrW021287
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

If the answer to a write request is lost, the client repeats the
request to port 69. But tftpsrv has already moved to a new port and
drops it, so the transfer fails.

Until the first DATA packet arrives, check the packets in two phases.
While listening, accept only a write request sent to port 69. After
taking a new port, accept only packets from the first client's address
and port, sent to the new port. That client's repeated write request
may also be sent to port 69. tftpsrv answers it from the same new port.

Restart the timeout and its retry count on a write request, so the
time spent listening does not use up the retries of the transfer.
Check the packet length before reading the opcode.

Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
Suggested-by: Jerome Forissier <jerome.forissier@arm.com>
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
Changes in v3:
- Bind the transfer to the client of the first request, and accept only
  a write request while listening on port 69 (Jerome)
- Check the packet length before the opcode is read (Jerome)
- Restart the timeout count and the timer on a write request (Jerome)
- Rewrite the commit message for the new checks
- Rebase on u-boot-net for-main, which has patches 1/3 and 3/3 of v2

Changes in v2:
- Accept only a write request on port 69 (Jerome)

 net/tftp.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/net/tftp.c b/net/tftp.c
index 0544865d75e..c490f33e545 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -454,13 +454,6 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	u16 timeout_val_rcvd;
 	u16 rx_block;
 
-	if (dest != tftp_our_port) {
-			return;
-	}
-	if (tftp_state != STATE_SEND_RRQ && src != tftp_remote_port &&
-	    tftp_state != STATE_RECV_WRQ && tftp_state != STATE_SEND_WRQ)
-		return;
-
 	if (len < 2)
 		return;
 	len -= 2;
@@ -468,6 +461,26 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	s = (__be16 *)pkt;
 	proto = *s++;
 	pkt = (uchar *)s;
+	if (tftp_state == STATE_RECV_WRQ) {
+		if (tftp_our_port == WELL_KNOWN_PORT) {
+			if (dest != WELL_KNOWN_PORT || ntohs(proto) != TFTP_WRQ)
+				return;
+		} else {
+			if (sip.s_addr != tftp_remote_ip.s_addr ||
+			    src != tftp_remote_port)
+				return;
+			if (dest != tftp_our_port &&
+			    (dest != WELL_KNOWN_PORT || ntohs(proto) != TFTP_WRQ))
+				return;
+		}
+	} else {
+		if (dest != tftp_our_port)
+			return;
+		if (tftp_state != STATE_SEND_RRQ &&
+		    src != tftp_remote_port && tftp_state != STATE_SEND_WRQ)
+			return;
+	}
+
 	switch (ntohs(proto)) {
 	case TFTP_RRQ:
 		break;
@@ -512,7 +525,10 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 		debug("Got WRQ\n");
 		tftp_remote_ip = sip;
 		tftp_remote_port = src;
-		tftp_our_port = 1024 + (get_timer(0) % 3072);
+		if (tftp_our_port == WELL_KNOWN_PORT)
+			tftp_our_port = 1024 + (get_timer(0) % 3072);
+		timeout_count = 0;
+		net_set_timeout_handler(timeout_ms, tftp_timeout_handler);
 		new_transfer();
 		time_start = get_timer(0);
 		tftp_send(); /* Send ACK(0) */

base-commit: a7e2bf46ebe78f1254654d51d0beb4c08653325c
-- 
2.34.1

