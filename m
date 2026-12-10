Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CB2606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j/D9wij6;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S+jfRi6M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CF8B40C96;
	Thu, 10 Dec 2026 16:32:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXqCQZPdFVsN; Thu, 10 Dec 2026 16:32:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A03E40C88
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920364;
	b=Z9772S6zFaAMtQfptWIx2dC1bvnpkTzNHW3x/01+LJR3teFdtUOnwc7C6/OFu4JtitEO
	 4AZQWOiEuj9gVtjyZZCPAA1gv93Y2654W/sGL19hcI4sSos6VgIv6HYgR5DA5KS7PEBd9
	 XAHA/C0MgTdYh1lhVn6wRiWVTWsH9o7yuHk4y95/Ms+QYxT15Ai/f/HF1h++iUlA9a9+I
	 Y3anXw55B/El/3MQQkIn78h4jpHV4xkEiRPF0kROnsyGGmkDTTW0+MXnZA1ar/OVQsSJk
	 /CSsAgSSxf+P/pnIFk+3WHhnxw/5/Cu7mp0s6MoMrZabjO993ilRIlGfD8SNGq+uj4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=76mkZSMXU0q6EYRCUb/X7IKs2LR2b77cjHsIBaaLlQI=;
	b=ZKGmK9oBPbBPxiPC3kRaiY6zO0HyVdlrPRPJ07gIKmuVa8F7pWkr6Fd3mJlhMlLO8VlB
	 i5CLpaJA48mBN94q8MRLWLK9LHb5tP/F3dpFqoiLPzN1t/grtsReipflsZjvU6K5D/rxN
	 ql4tIDSacln9y579gI1hIB0tG8BnF68r+ZPWdsvUsiuhAoOlDCSX6SCHsdrXbLOCDxHkt
	 SRRqIigBfiOUr81/USfDwW3Wm2cdPMfGQLlxjVLUqG0w+DrWVlsHT/oTFip5XPssdtFX2
	 sxEfJb+yyUkzjBgjmHZ2hvyv7SjOTKdpfSfcgySVGL6DxQTs5153WHoe2udg9GN1xOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S+jfRi6M;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796920364;
	bh=76mkZSMXU0q6EYRCUb/X7IKs2LR2b77cjHsIBaaLlQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j/D9wij6NMwTp20FFGsIBhEWXd7uCECrPh+tgp9RTVdwzauWEp1VWZpMF0WEKwyOb
	 9wO5Gxdak1y5Qm/9zJHnM7GwCKXaySiFWy0J5ikyngtRbDAlSmftVMDZarT+t24Z1A
	 34fG89NqLoCU9Qu0P44qtwyt+i9kdGQmlNSRzgJEtXCCnIrX8dOlGmJitikhgFqN57
	 lUGYZ3p4yH6f944xkT7HMJjTNyMrXZilMKiqgyH2bQVpGSLVEQmHUfpFVkHmFY8fHb
	 LhxYzAjRmU3UQtTkzEiPeh+fZOPGvgfzDWihiW70SiUYypJmfhSynpn2F9T8VT4qb6
	 W+eNMLMwhEoPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A03E40C88;
	Thu, 10 Dec 2026 16:32:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13BE92FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05D8240C85
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tchZIgwiMzB5 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:32:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A80C540C70
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=romain.gantois@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=S+jfRi6M
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A80C540C70
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 47621C026F0;
 Thu, 10 Dec 2026 16:32:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AB40560861;
 Thu, 10 Dec 2026 16:32:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 16F2811ED12A4; Thu, 10 Dec 2026 17:32:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796920355; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=76mkZSMXU0q6EYRCUb/X7IKs2LR2b77cjHsIBaaLlQI=;
 b=S+jfRi6M1Jhw+5phZd1qcd8YKNAxMk/h2lQ4UJYr4OqSxxwsNmaIq7h3Cy5IKe6ri1N68c
 n9tTuDFN7osdK13z60g5RRSH6JkG5QMgKFkLezjGpDw7Ot3mU7ZKKJtEGQzZa7qHZQ0+XM
 A5sau/1GVVxWsf61qGPRXLQt65St/g0NVN2r7w/mQKMe8eXzI9xZ3PJlFUtytmrmOqFjFB
 7UdrSt+OM8AUSWX6/hbrWCQxSVLR+KE2ancrbKQFRwpbszsGE4MRFujk5gzjEEYnMwnj6u
 /RrciO1iALLzU4DDYVZ0Pr/vZgLNPOeJTgYlfqR5N5pW3DbTbrKbEQGOLVUEDw==
From: Romain Gantois <romain.gantois@bootlin.com>
Date: Thu, 10 Dec 2026 17:32:17 +0100
Subject: [PATCH v5 1/2] linux/list.h: Add list_is_first()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-rzn1-usbf-v5-1-32c741284727@bootlin.com>
References: <20261210-rzn1-usbf-v5-0-32c741284727@bootlin.com>
In-Reply-To: <20261210-rzn1-usbf-v5-0-32c741284727@bootlin.com>
To: u-boot@lists.u-boot-project.org, u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Tom Rini <trini@konsulko.com>, Herve Codina <herve.codina@bootlin.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Carlo Caione <ccaione@baylibre.com>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Include the list_is_first() kernel function, which will be used by the
Renesas USBF driver.

Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>
---
 include/linux/list.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 3dc38279716..dc788b1cb69 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -153,6 +153,16 @@ static inline void list_move_tail(struct list_head *list,
 	list_add_tail(list, head);
 }
 
+/**
+ * list_is_first -- tests whether @list is the first entry in list @head
+ * @list: the entry to test
+ * @head: the head of the list
+ */
+static inline int list_is_first(const struct list_head *list, const struct list_head *head)
+{
+	return list->prev == head;
+}
+
 /**
  * list_is_last - tests whether @list is the last entry in list @head
  * @list: the entry to test

-- 
2.56.1

