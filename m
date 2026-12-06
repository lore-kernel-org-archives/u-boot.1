Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2939606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 09:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zkoOfJW5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H07iS13Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9377581095;
	Sun,  6 Dec 2026 09:16:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6bRAB8es3ZWM; Sun,  6 Dec 2026 09:16:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BFAD81091
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796548599;
	b=KIslOggePx324o9hYitmzMhDjkYmj9/hXH8NjrJJhydXmU6QkjT7jcqqhS20Q+HqDsfx
	 o58N3Hm5iji+FdphmSgrJt3gxnCLzvQ7/hNcWstXy1SjKgu+rBinLxHVk48yMO2Ilwbfh
	 3SSlQEeRInvEnzV1J0jX+g5vl76z3pRLmZN5rW2rnGLB91hDa6d0gXIr2o86hL/2nQKkA
	 6grUeX19geQtHU921BtbnNxF5VsKjE0knIxADCGjTSHIavgeEhK2snW5U+YzdeUagir/o
	 jIx2fHm3Qb0Zqs0XEp6EP1R9HSG4hrTBfFqWBO7PmwcSu2w9sqrSkqKMStIo/C6socw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796548599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vpLHwr+yG8QflmCYKW/ENGprinzvRPnmAWLRcYWEkgg=;
	b=oouEa/ENX3rWIVYsAwbZehvsKkgcr9VAuFgiqpshXpXW38IzPQv6SloVmJ5ziLmnBc4V
	 aRI6Nd/lQ7qVFgzCh7QSbfcZXUql7cnAzu93+vhSIe3rC0HoL7b04iwFQFKT6DkIRnec0
	 WjJ7xMWO9PExfWex5BG1DzwLt6CoEzQBbuk95+P7qJtdu1lBGn/CC1H6g7oMjQbHMdsS6
	 l+/igVesDFTB3SxLko3gK+dTKQHwmKtbuYLSpe+XHaxkdI02v2M9zgGZDx6nR4ypizueZ
	 kKupLHoYh0ncxpe4Sc6kgZg7VhTY9v7cU49ElbZ4r+yDJcrPvB6jDJcF+slcO0lrNvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796548599;
	bh=vpLHwr+yG8QflmCYKW/ENGprinzvRPnmAWLRcYWEkgg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zkoOfJW5Ha6t8Crbb5U//0f+1bFYuZ99P1Cb/18zhvifu0/8/M7/Y9IDDqU945E72
	 B+7qJSqbdlInXTnZKwVy34UhERYiv19/I/XxYOMViEUWWLcX1HM0eVEjbsiczXItJn
	 f5ufMmfm7va+R2EQFg1mxWrzJf6b+QiUZmuyrJZhS/yCkVWSjsnKbdi4uO7Hpv/+pB
	 U73AJXLG8QGjcyhVfLomj33Rz8yjzmgN+9wGX6/Lkg3FnbcmTqW0nI4yzm4YVJag3G
	 e3y/jzb3ym3KC4qMHr+1oG0ohsIvkwxYmLDbxKok7P8h5rxIvIaTJsNCcVqyCJz+nA
	 5b7Sqoyr+WVhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BFAD81091;
	Sun,  6 Dec 2026 09:16:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C398FE0
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:16:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B54256061E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:16:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6hF953aGh1bc for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 09:16:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF6DA6061A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H07iS13Q
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF6DA6061A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:16:37 +0000 (UTC)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so966810a91.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 01:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796548597; x=1797153397;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vpLHwr+yG8QflmCYKW/ENGprinzvRPnmAWLRcYWEkgg=;
 b=H07iS13QaaSLOQf4sDcNaUtpCE4fZqadj0BLQGdD6gCM/tn6jGHc4X7uxA9txboZPR
 r+SxWiD/wJfAoUAghUmFnzXeshCLo3Js3Vo8ux5hx9GXx0JgsnRWtRhB+AmTYNQEN/h2
 qXCPMVvcnT0/UR6Q2SDLlEGNlzyPmccBIJMME5j1BvRU5PjOhoq2VYNyHKJYuyH59Dl9
 fBMGLWMRSsZUrE27AGem/9z7rA43594tL0cg2GNcl30BhZpFPVz9N54sXzSPiMcUMoKT
 DUIZYfE/J19BbX7FC+v+ZoOT1R33Qig2bnQXLXnyV1Wafya72329Lt5/nGXhvk/VCt4D
 2sVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796548597; x=1797153397;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vpLHwr+yG8QflmCYKW/ENGprinzvRPnmAWLRcYWEkgg=;
 b=V6T0eJvezdOYSA2HlGj80EeoDcSjYDG+aeEezSNn9euePL66gbUG2h6MskteyS36dA
 lO8yekUHhReTBXT0++nuAVZ8liOaBRJIz++hPKHPss+j0sqDqMHDF7d1bYrqa/Vv3bgk
 JcYCbZtBREZp2OLptYNqQ/SKcjiHKp9nRrXB3qdgSfrptP9pRiyiFOMNsxCfFnGU8THM
 zWuFs1LOetcqIuAj2RI7doAHzqiknxDxVc84/cqz+8ocrPTTIwkJC0wXmDzgXJK5I6KA
 qS5K8O5SEKjM79ZhXEOCze45bBL7em62AGITxJpbqe6TmNhQbkxRiezyk3fxdHm+4m7H
 b6Wg==
X-Gm-Message-State: AB4q+uH1cBu5UyNquOB2NUCAum1cWyMDaTvsPti+jcsFcFVnX8WIPifC
 aykPzeCd6aL8xYCwT0VGv51hJ8qARTrY01bkm7ptdO2umDYzD+L0EVdQJsL+Ww==
X-Gm-Gg: AZFdTZcboUlhT4V9gTmb5bB3BaPuHSR4xneFd2Cr3re6KzGhJvzOcBucgpRL4SOTihI
 YkmdsKCGVzW5U0eBv/7vPpTQUoh2vF0dV/yNb8wTG/Vc9FOv9JQsu3Rl4T/anZ1nuM88AVyxo52
 aDhS/VNCQEx6bCRMi/BeFvyU5bgm8FpOl08qKFRKSY83Kg6V4P4JNBLofSldKBwnbzhicSW9jAo
 K0+BuXLVszD7+nCNBGXITg6BA9giwfcpv4JMiV4RQNTuKZb2hwyN8TkgrKHayO/flr2QETr+Iir
 KM8QICJ4L1OglCVHLL3jq23TLi/e7sZiO3o8Ux9I96zIDMHwBwxb9vZFtMgAkOy/W7/Le1w89h/
 Xmbq/JMQneMtmGHfGos/PqAJIIHTfyRvzfuGGml/a6RcqCD+aspiBcB1cCWqAv2ibt0+uoRnVqh
 Knevqk50WeznkaqFtgM7zXOgoLfpG8SZ8xHKlqRU3u8sij8RMtFMtpN2B/yRlHksf3XDpcl6Rj5
 OiAnW34WACCSbgqnrrDqXY1bmv1lRZuB+4ix0rOcsV9tTsN0/gXcl4aL7xrzx0FHG7dA2KSgp7b
 82J6epRzDUtGmhGaU+zT+ay80mH+0MtGZM8DQDYte9s7Wg3CsJQ=
X-Received: by 2002:a17:90b:250e:b0:3b7:e55b:c579 with SMTP id
 98e67ed59e1d1-3b7e55bd1ebmr902279a91.63.1796548596950; 
 Sun, 06 Dec 2026 01:16:36 -0800 (PST)
Received: from intel-VirtualBox.. ([187.15.121.197])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6321a2ffdsm3192333a91.0.2026.12.06.01.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 01:16:36 -0800 (PST)
From: Brian Sune <briansune@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>, Brian Sune <briansune@gmail.com>
Subject: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
Date: Sun,  6 Dec 2026 17:16:27 +0800
Message-Id: <20261206091627.3296-1-briansune@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add onboard hub supplies, reset for CH334 variants.

Suppies naming follow datasheet WCH CH334 [1].

PID_L in datasheet only defines as "follow mode" and default is 0x91.

[1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html

Signed-off-by: Brian Sune <briansune@gmail.com>
---
 common/usb_onboard_hub.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
index b94101be810..f397e0deb91 100644
--- a/common/usb_onboard_hub.c
+++ b/common/usb_onboard_hub.c
@@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data = {
 	.supply_names = { "vdd-supply", "vdd2-supply" },
 };
 
+static const struct onboard_hub_data wch_ch334_data = {
+	.reset_us = 14000,
+	.num_supplies = 2,
+	.supply_names = { "vdd33-supply", "v5-supply" },
+};
+
 static const struct onboard_hub_data vialab_vl817_data = {
 	.reset_us = 10,
 	.num_supplies = 1,
@@ -333,6 +339,9 @@ static const struct udevice_id usb_onboard_hub_ids[] = {
 	}, {
 		.compatible = "usb4b4,6506",	/* Cypress HX3 USB 2.0 */
 		.data = (ulong)&usbhx3_data,
+	}, {
+		.compatible = "usb1a86,8091",	/* WCH CH334 USB 2.0 */
+		.data = (ulong)&wch_ch334_data,
 	},
 	{ /* sentinel */ }
 };
-- 
2.34.1

