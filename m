Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B337F606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UayxutX7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7ED5286478;
	Thu,  3 Dec 2026 09:26:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OknH5pxT716p; Thu,  3 Dec 2026 09:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D41D86473
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796290000;
	b=tSqfOoBVRTIUVna+pV9OPPBtRpaSimwsZUbG56kY5kFl+XviR3kcTfTq4/Zy63RKEURP
	 hUk1MBqcYLWWX+C6yhG3gFH5IPTH+uhJNQ1IBcbK63qfqmeH0qOe0uXwE4tAh6mdy9Lvz
	 aeq5KOUcfiGVZrbX+wiRdeDdS8CdFedKPNYNASmC3clqJlYdq8J3Nn7GCn9U8L7f5VoW3
	 PnNyAf5OgiZwKL8I7Y9go6f2bPxBbthtqu5kTd/oqLpz04fSDVwHGhvYYks/rNDgHMZqd
	 QW5RPAHk4cLGjohg4JlfqbJUJH//PVElQ7OrPxY5B2Vjehm8pknMmqGuJMAENctvt6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796290000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+tshuuYDifP1O+D8XJw9A/hPd2I9khsw2B5wrbPGy+4=;
	b=Sql5FaNC9dh4Rhkn/YhC9ycjd70EDuf3Q4Q/EsO+G+BBuH0q3CU0J/pQi8oReZKBJeKZ
	 U9/k6uKYZkwMKTfSg+kRUuCFgYn+x2kwRYAGIrB/jkkl9tIWIsIXZmIY8UFEPcoMPdj/4
	 tkYs5bZL5B70jO5qlNM3SclJkcDJbNGIYh7igFGSW9EkGGFaKsc/3U8KirzKSL4nb6JAB
	 Pi9GIgNwBMlwWibEXs1f/IF+m6GV74D5aHwlwmUAcH4h+cfp9oTSg2hxEC7vyXEBBAAan
	 rlwbQtNSvILbh54a+divOaK0GARs73sVutqYnURxR7eCsDlc4wnu++gV5d3D8cBr6qQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796290000;
	bh=+tshuuYDifP1O+D8XJw9A/hPd2I9khsw2B5wrbPGy+4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UayxutX7iilGSJsGDTrGmJK4VFcNOVJOvmONAz2enyrLKJyhT3kuhLWpsldJWHeg9
	 5InbdaKJU1HTMIv3uxbINTp5lVa1IbI0saxBdy5uwD8/RkIR8/jI9yQlOqDByMq88K
	 /iANZjeia4MBqn5LcGz30qeTpnrLKmcK6rid+eKOiTH9JoN9rATY1A45j1nLPWcudc
	 YPkVrBfOhCl29EEEEOz0gqueP9ibw8mCyF5rQu6BNjK30GhTi2PwVKnAtYIH3QYBHk
	 1sJilWCZEogEk5L9eiZdA5gfYSzb31cb95V/79s03UvTblSsLo42YA8DxzEotsLYEV
	 ZzzyexzdgFYMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D41D86473;
	Thu,  3 Dec 2026 09:26:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BF1496F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E660403FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQePwRvV8TsB for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 71C6F400C7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71C6F400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:36 +0000 (UTC)
Received: from Atcsqr.andestech.com (localhost [127.0.0.2] (may be forged))
 by Atcsqr.andestech.com with ESMTP id 6B39ONGb047602
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 17:24:23 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
 by Atcsqr.andestech.com with ESMTPS id 6B39NgvB047335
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
Subject: [PATCH 2/3] net: tftp: answer a repeated write request in tftpsrv
Date: Thu, 3 Dec 2026 17:23:27 +0800
Message-ID: <20261203092328.1392773-3-randolph@andestech.com>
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
X-MAIL: Atcsqr.andestech.com 6B39ONGb047602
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

A client that did not get the answer to its write request sends the
request again, to port 69. But tftpsrv takes a new port when the first
request arrives and then drops every packet that is not sent to that
port. So when the first answer was lost, the repeated request got no
answer and the transfer failed.

While no data has arrived yet, accept a request that the same client,
from the same address and port, sends to port 69 again, and answer it
from the port of the first answer, which the client can already be
using. A request from another client to port 69 is still dropped, so
that it cannot take over the transfer.

Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 net/tftp.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/tftp.c b/net/tftp.c
index db06d140215..58419ba403f 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -453,9 +453,10 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	int i;
 	u16 timeout_val_rcvd;
 
-	if (dest != tftp_our_port) {
-			return;
-	}
+	if (dest != tftp_our_port &&
+	    !(tftp_state == STATE_RECV_WRQ && dest == WELL_KNOWN_PORT &&
+	      sip.s_addr == tftp_remote_ip.s_addr && src == tftp_remote_port))
+		return;
 	if (tftp_state != STATE_SEND_RRQ && src != tftp_remote_port &&
 	    tftp_state != STATE_RECV_WRQ && tftp_state != STATE_SEND_WRQ)
 		return;
@@ -511,7 +512,8 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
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

