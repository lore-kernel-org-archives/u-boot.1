Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94A2606A334
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QBHJrPxP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE1CC61625;
	Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G19r5wsd0DkB; Thu,  3 Dec 2026 09:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F22D66160F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796289996;
	b=NqqdPv/YNBjfJpRbpDejO72u6V1r5AJkmb4Bv5D7Nd3Y7gbvHUCvxGhbDUqx0FAnqMDl
	 ggPEa0mBxDseN3G4gj8PxUlHCW9IHDweDUZzn3tLZynVqXGLNzulwz3HGzCi3jOWTDbat
	 7T4QcnUZamkVY/aAlUIfd4qLmdOJtRMsKkl9j6BfAuvPW3ELiLCbgHIk7LnPhlQMN9l4A
	 JLO4R6a7P/U5oo7RACkPEgJQquHuhKfFdMAoWGpitqW/4vO39IHzXxcnv+6nq9UpVD8V6
	 q7fTC6ROupFGsNIfIKKJFFs+7worjm2oosj6nwzvm61OA/XvxUrsp69MkeXzdxoPmlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796289996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EKDS4A+fnG9gIDPYGfgeNC0Uo15+/r+mTvv5yBpPfQo=;
	b=mF8xGeEMMssD4ScAWQoWLgX4c/eR7BY9v9CTKgJOHdFTcI35bSAxdDeBXGAFBf1pzJlv
	 vvokZ2oROL5HaWJ2EwAQz3LmxezRkqKBP9IPIOXoJqiXL7Z1PYJlwHaUHoS76HBz6jevw
	 xCKozm0aAtH6+/EQkQz76TrdGaDgkEUc2GRqOcbhh4RTdyI0hSSDkuCqFrQZma8WT2w4Q
	 5Nlm2Ixs62iqJHNeu3aj3CHbGhbLLy32vR7AhMbQMR/apYh8y4/GHRF0HNZ/7MzwhafeO
	 z1PCJc8VWCrgcD311JAzePblB+QMBwvKnlteE/TE4pv++2sHPawvgg45RPu+1yITq1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796289996;
	bh=EKDS4A+fnG9gIDPYGfgeNC0Uo15+/r+mTvv5yBpPfQo=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QBHJrPxPM+sLdkqK8yC/pT6WwPHWftK9GrU6JBA85FS+34lUiPkjFoLum01xMMtHy
	 dhT9pJOBmYA74iYBbtbcthTzmZC8V1ZLoEAIbATC8/iJhoRa2WChoFTfyoVdDWQeeT
	 L8DmAoJZIGIBaROAm/oMh273IZ6rNWXg6gCrQk7b+EXQO+NUBhEa5bU6l8Hku3IrxJ
	 pXVJkXxz/GuEif6Bng9oDod0WHnqmHO3BoAeoAcEjY6u0PM+rfVNapzV/vDvO5hkHc
	 cuQKwsBLJK0K6shRSdjF0J6zLrD8BTksf9Sq3psx92sZyPqmChE5rQwyv60GtEt2Ld
	 Muwg7o7mAIgBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F22D66160F;
	Thu,  3 Dec 2026 09:26:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1948240D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 089DF86473
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bbBYBiucCTF4 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FD4086472
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
X-Greylist: delayed 140 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 03 Dec 2026 09:26:30 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FD4086472
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:30 +0000 (UTC)
Received: from Atcsqr.andestech.com (localhost [127.0.0.2] (may be forged))
 by Atcsqr.andestech.com with ESMTP id 6B39OIEJ047595
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 17:24:18 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
 by Atcsqr.andestech.com with ESMTPS id 6B39NgVR047313
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 17:23:42 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH 1/3] net: tftp: start the transfer timer of tftpsrv
Date: Thu, 3 Dec 2026 17:23:26 +0800
Message-ID: <20261203092328.1392773-2-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203092328.1392773-1-randolph@andestech.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B39OIEJ047595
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

tftp_complete() prints the transfer rate from time_start, which
tftp_start() sets but tftp_start_server() does not. So the rate printed
after a tftpsrv transfer came from a stale time_start and was wrong.

Set time_start when the write request arrives, so that the wait for the
client is not counted as transfer time either.

Fixes: 85b198027308 ("net: Add tftp speed indication")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 net/tftp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/tftp.c b/net/tftp.c
index e70358a3963..db06d140215 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -513,6 +513,7 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 		tftp_remote_port = src;
 		tftp_our_port = 1024 + (get_timer(0) % 3072);
 		new_transfer();
+		time_start = get_timer(0);
 		tftp_send(); /* Send ACK(0) */
 		break;
 #endif
-- 
2.34.1

