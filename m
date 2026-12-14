Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8521A606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 07:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LpBPtgW6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA9166062A;
	Mon, 14 Dec 2026 07:43:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q5troIcFpNJT; Mon, 14 Dec 2026 07:43:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F30C60602
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797234212;
	b=tNHqdWLQ58MqJqkGrCzwmjXDtSDpIOq3G5l0R43m7hOd7SCydsAWEmPloCqZqT+iHI7u
	 PxTpz2HyaW5gTrM5p1wE/61E5QUHZkkyjdSB5k+O72Z5pQUxL4182k1mHDE4Va4o9h8iw
	 7psDgJ4R2OZx3NlmrJGIUN1cQ/5Y0R2TQ0LLX8rbZtri6oQOr/Qsuu4r5xyUQBSxf11ww
	 TCEEDGC0NJjKqlBdbYDrOf8IFsSfaY0jCDz79cXTX/jbE5eSnGf10VUnUxybICiUoRmQG
	 AL4ZXupRwPJt2kaQNXYLUzWzYbf4AY8c1aCoPrD6iLUAx6pDJ3Xpd25TSJtHL4Pusyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797234212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1MEeD/JDXbO12oALYY8JTna1W6FAoD2TnFzMtJe6rQQ=;
	b=sHcXrM0BpNE4MZZh1Y4AbYomErzikPLVQYdP9KKHRwfk1NvJabehMd3WWqqI9xpH3hpJ
	 2mVlOOeHWwCRwf7pB96w83Gv5XBI0kQ6v4WvsW4mFRNQ6Z7w7O1ONx48cWA+4k7ixZReH
	 PINFgMeO1OtZDl6ugcieqFm/w+dmG79T5z+WZ/LREm65LpBhPlIqhkcCMQBvzaDQ60Px2
	 4h4l25hPrJbHQCHqXua54ogYnuX7lhH/pPEuLJ6N/fw1K4la5w6HcrdB+Fgt15Aw4MYe4
	 h4zZAPXshSWwmN7+mj4elNeVDQllp4mTH+2mAa1SFFGgfqWqZhskBA9BnYhcB0aA+lQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=andestech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797234212;
	bh=1MEeD/JDXbO12oALYY8JTna1W6FAoD2TnFzMtJe6rQQ=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LpBPtgW6HpBM4SoliPpW9JO61OKrobyGIheXD/CWDcuArqCrzXUESwz2RSvxyyIB4
	 7UxpmhMo4luM4FYGnRJV3JmBXFc5Pk7Ys7evItfRxGKmd8/7FfYXsATPnKz0FLBXkN
	 dUzPuWe0j7IABhjbpY0akLxZNLEK1pQqmJwovAWpXZbJyi06MzP3fW7LtN2dfeaBWB
	 S7m9a7Jhr4/7tQNmd8ULVOb46BrYpqnjWmdhsp8FL65G2+e+OV51VuwVLUquM6KyyO
	 GelFf4gC/3tXRBjWjU3/IiFOdn166G8IF6zN2tpV4sBMLeU+X83lys65ulzJ10Z1NY
	 H8lAZtoA8vjVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F30C60602;
	Mon, 14 Dec 2026 07:43:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DC1FF372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C22E760602
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YpmEUzUKtkzt for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 07:43:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65089605EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65089605EF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:27 +0000 (UTC)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6BE7h1cJ013490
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
Subject: [PATCH v2 2/3] net: tftp: answer a repeated write request in tftpsrv
Date: Mon, 14 Dec 2026 15:42:52 +0800
Message-ID: <20261214074253.4115628-3-randolph@andestech.com>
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
X-MAIL: Atcsqr.andestech.com 6BE7h1cJ013490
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Victor Cheng-Yen Yang <cyyang772@andestech.com>

A client that did not get the answer to its write request sends the
request again, to port 69. But tftpsrv takes a new port when the first
request arrives and then drops every packet that is not sent to that
port. So when the first answer was lost, the repeated request got no
answer and the transfer failed.

While no data has arrived yet, accept a write request that the same
client, from the same address and port, sends to port 69 again, and
answer it from the port of the first answer, which the client can
already be using. Every other packet to port 69 is still dropped: a
request from another client, so that it cannot take over the transfer,
and any other packet type, which the client must send to the new port.

The opcode is read ahead of the length check. For a packet too short
to hold one, the read stays inside the receive buffer, and the length
check drops the packet right after.

Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
Changes in v2:
- Accept only a write request on port 69 (Jerome)

 net/tftp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/tftp.c b/net/tftp.c
index db06d140215..3ae8dcc446d 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -453,9 +453,11 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	int i;
 	u16 timeout_val_rcvd;
 
-	if (dest != tftp_our_port) {
-			return;
-	}
+	if (dest != tftp_our_port &&
+	    !(tftp_state == STATE_RECV_WRQ && dest == WELL_KNOWN_PORT &&
+	      ntohs(*(__be16 *)pkt) == TFTP_WRQ &&
+	      sip.s_addr == tftp_remote_ip.s_addr && src == tftp_remote_port))
+		return;
 	if (tftp_state != STATE_SEND_RRQ && src != tftp_remote_port &&
 	    tftp_state != STATE_RECV_WRQ && tftp_state != STATE_SEND_WRQ)
 		return;
@@ -511,7 +513,8 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 		debug("Got WRQ\n");
 		tftp_remote_ip = sip;
 		tftp_remote_port = src;
-		tftp_our_port = 1024 + (get_timer(0) % 3072);
+		if (tftp_our_port == WELL_KNOWN_PORT)
+			tftp_our_port = 1024 + (get_timer(0) % 3072);
 		new_transfer();
 		time_start = get_timer(0);
 		tftp_send(); /* Send ACK(0) */
-- 
2.34.1

