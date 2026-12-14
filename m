Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43B0606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 07:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u4bQZzUm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DC86405D6;
	Mon, 14 Dec 2026 07:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4IAEt5yh__Qo; Mon, 14 Dec 2026 07:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D4B2405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797234219;
	b=Tqv3+PAZ+XrM0u5cMg0LgPJs1/65bqLVO8H9GiesN5vDyfMIqSYNgSyiIZ5MN+114K4C
	 G6IMvGoC3Bk1nKRTHhlQYuvpLxHdtlk7vYC1Y2NYKgaIxTliTVYaXbuKq3pC8FaKdydaN
	 1TfqmbMtR24dagMDk3aPayqF87nOhie2SXW4RYjvUTZ9xJIiieOKDpWGdItRLbxYCXUKF
	 8mminK7zs4pZ28LcS+KGLPK9mSizWdyDdguexq9l0j7GAv7iZJFomkIGZuLi4vQ646vRs
	 ppiPbyZQRuJqMuxfqWNrjMmQazT3Xa2LQAg5Wp2lNmd1X8Gp+BlMPWxxci7AnoopxhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797234219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EKDS4A+fnG9gIDPYGfgeNC0Uo15+/r+mTvv5yBpPfQo=;
	b=LvWXDIWA6JXv9F3kdRpgHavOxv9ACxiPShWfOzjbiY+SpHUCjYYcyK1R0PJfexh3pTgx
	 YEN8cyKXpUCwIDo2279mQWjCht8atuXqOUh4sEb02uUVyYqVoqcLwMJ1iQxfzSSuJ43fd
	 2L9/MxxOy1gqGA+2F36YAl+qmeqWTn+nftwr6lINSAwM760lUvJfK2iPuLJATNHFlD0Sg
	 2IVACq2pw7Se1wg5VuWbpGir9/HQMihy3EHKft6QtIp/93xfWvS2r3CBHJyUCkCpnz/mF
	 twHvojvrmZ6sqol6NhSua1JXiOd0Czcvp+ecExXVzcYeTR8e/Lew8yfFKNdxXmdCbWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797234219;
	bh=EKDS4A+fnG9gIDPYGfgeNC0Uo15+/r+mTvv5yBpPfQo=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u4bQZzUmarEP1owq6F97wcsJldqNHVRg77/xDWPdFcORtghAqL5URAp/Ns+taqC5F
	 i22hmS/z9yzOFY65fM1v9qArbX6ZecPc1Qmi2twUxmYP2AM78TUIOxU7tlbD5TeyRe
	 p1KqV224DmWzq67MKx0nHlyTaqENfX+6CSkpcthr8IBW/E/OXgf4rtyCVR8C2wqalf
	 fsARR67HYSlG/9bQ4W8ozoo37vYvuZxuweX9qcNMjBFUI9a+6RE7FRjT9gqBjt6ebK
	 BeqkzA0FJ8p8/YSg6SWZK+aUskL07lZhGawjulk8mMTmec1UxBJ5R3JWGG4SmbNGGj
	 /bsm4Ize2vpXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D4B2405D7;
	Mon, 14 Dec 2026 07:43:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C9B368F1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF558400A1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aDZC8zW-dhTu for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 07:43:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 032CD40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 032CD40079
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:32 +0000 (UTC)
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
 by Atcsqr.andestech.com with ESMTPS id 6BE7h1Ks013489
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 14 Dec 2026 15:43:01 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH v2 1/3] net: tftp: start the transfer timer of tftpsrv
Date: Mon, 14 Dec 2026 15:42:51 +0800
Message-ID: <20261214074253.4115628-2-randolph@andestech.com>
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
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BE7h1Ks013489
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

