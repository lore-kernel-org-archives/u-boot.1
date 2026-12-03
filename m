Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3604A606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A+h1TctE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BF8C6130E;
	Thu,  3 Dec 2026 10:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rje7T4Mhipuu; Thu,  3 Dec 2026 10:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 385DD612E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796293147;
	b=m7VsPB9ZVTdW3vQgZcWC6kV7c3PmPYOd+sCVltEFxklHuAwZ9wVuGn4b8SqX2qUUrbnU
	 szixdBdvpeWOyPFvpLEGK0O8qq6YyHSVyRI1wJlzHqMO3txP8p027Ceky5qT/Fn0YgjpK
	 YHfsJByETTdcdeiBaF4zZ4HrIRqW5Gserr0u3QpcsBjg3bPGenpWij41LAkixaaguM66W
	 QOHt+W7EUWzrtFHYWOkn+gixv206oDxC1Brey9FUr4uKdwmVZWONMWYznz/ksf1Sp+HHN
	 fX9+CbTk2eNCZGff+eiClQjbk+bPRQ6jBmfuTiWoFqLKLesoe5Rlm/uZJF3cdHmS7wA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ja9mpz+JYSHDzBFB/QFwtrUcEiyfkxUUTxupZvGyMn4=;
	b=gz05Q4S7GiPiiYjDmDtMVa73JXEIh59dWQAtHZGnxnH2dxEhu1/yN0kie5sp5+E3cFbI
	 daXIvWo+xcwrK7H5fN+Clv4OOXVH7hb7DbMg5u4tS6yoXDmAQniEbSztBQDX5eoFv6d+G
	 4cf1nKNlPXIVae9mc5EP4mC/fnOvwk7Iav7tJmFk12mUwWE4BO6An3PFosxop7L+s+HQf
	 kHRcKglBBTt+kgGh75IYshGwUufaDyPRm2JjrBU39OCq7ZvQ9YzzcnGdQJr6bvKvblvac
	 pXH9AU/AXX/cEUl34XrELt3jkkLs1o5RFRCJH6Z1nFdWUWotzgdDX+IQiMcpeytTOcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796293147;
	bh=ja9mpz+JYSHDzBFB/QFwtrUcEiyfkxUUTxupZvGyMn4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A+h1TctEnWFcFA/0I+Lq6GPRS6W0mUhkYeZGJI3+HcWH5WJ45sQszoTaWUIUjQKw3
	 uJ/j08XfY5h6gmoFOj8mlbglD2klAh7DdDxMtzIj4XqD588QKWmYlRGZvF6Pr8wroG
	 JW+qGz/vzsn/TdXOdSLVkKtKExxg6klSY/fhQrcctVYaqqK3SPkpqZZ+pp6Nf4ufZN
	 xV93scM5oWQRsSbucz3baNfDq4jUI1sAhUltr6dY7zAmIw1WorUvhPKV2dJUbtLyCt
	 e/Xuh5u58l7Ptk6Pb+iL/MNZbAKb/tCjD/CRas74mregi4KyqoEpJKpujC8ArCPSpK
	 g7pVcDWqPILqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 385DD612E4;
	Thu,  3 Dec 2026 10:19:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BC09109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8DF0D400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bcrOn0Wt21xS for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1BC154008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1BC154008C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:01 +0000 (UTC)
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
 by Atcsqr.andestech.com with ESMTPS id 6B3AIf3f078677
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 18:18:41 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH 1/4] net: ftmac100: return 0 from send() on success
Date: Thu, 3 Dec 2026 18:18:25 +0800
Message-ID: <20261203101828.1770357-2-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203101828.1770357-1-randolph@andestech.com>
References: <20261203101828.1770357-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B3AIf3f078677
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

ftmac100_send() returned -ETIMEDOUT when the frame was sent and 0 when
it was not. _ftmac100_send() returns 0 on success and -1 on failure,
and ftmac100_send() turned that around.

Return the result of _ftmac100_send() as it is. Make _ftmac100_send()
return -EBUSY when the MAC still owns the TX descriptor, and -ETIMEDOUT
when the MAC does not send the frame in time.

Fixes: be71a179bdd9 ("nds32: eth: Support ftmac100 DM.")
Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/net/ftmac100.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ftmac100.c b/drivers/net/ftmac100.c
index d9826178e82..4ecf601f0a8 100644
--- a/drivers/net/ftmac100.c
+++ b/drivers/net/ftmac100.c
@@ -199,7 +199,7 @@ static int _ftmac100_send(struct ftmac100_data *priv, void *packet, int length)
 
 	if (curr_des->txdes0 & FTMAC100_TXDES0_TXDMA_OWN) {
 		debug ("%s(): no TX descriptor available\n", __func__);
-		return -1;
+		return -EBUSY;
 	}
 
 	debug ("%s(%lx, %x)\n", __func__, (unsigned long)packet, length);
@@ -228,7 +228,7 @@ static int _ftmac100_send(struct ftmac100_data *priv, void *packet, int length)
 	while (curr_des->txdes0 & FTMAC100_TXDES0_TXDMA_OWN) {
 		if (get_timer(start) >= 5) {
 			debug ("%s(): timed out\n", __func__);
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -254,9 +254,8 @@ static void ftmac100_stop(struct udevice *dev)
 static int ftmac100_send(struct udevice *dev, void *packet, int length)
 {
 	struct ftmac100_data *priv = dev_get_priv(dev);
-	int ret;
-	ret = _ftmac100_send(priv , packet , length);
-	return ret ? 0 : -ETIMEDOUT;
+
+	return _ftmac100_send(priv, packet, length);
 }
 
 static int ftmac100_recv(struct udevice *dev, int flags, uchar **packetp)
-- 
2.34.1

