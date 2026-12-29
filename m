Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0197606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YAUYBW4X;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=YvOJW0YM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DCF7405D2;
	Tue, 29 Dec 2026 22:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xwpOUwiUamNe; Tue, 29 Dec 2026 22:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 34AFD405CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583983;
	b=oPr8dAWObNtZzx3PveBH0wHMsYT2HPngXbLkrU7AyhCKMoo0aayWg49CrTPddPFrOSBa
	 RnEuGPEqDT60ZwJEXjAAy2tlm48qSMXjQAFm59l5unOD9DGmO6nfFgIcvCHRAazWB+De2
	 EqlMEbailsu/zwHRTH05P1GMIZi767y6s29VrN4DE2m8VI9jFak7S2TGkIuNR7mnBitsh
	 RpIkrEkUTTB+gbNWsl1gJVd/XlhXfKi1uYOFKO9s7joMYyvzmpk9kz3nJ5xfUV4Xc5b+k
	 w45fP8je08oj6W4ThkwSv5uunGvQRObXCM5+e5QtOagkaaEoy6uI89tYjv7kC+OGC3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583983;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=C1xZs2bLaUuxHXys2hvMAEK3dktvnB85Xaa3MEzalis=;
	b=bnAvWKUzkTHYfFrC5+sc8bLJkG4ec72w2T9ILys+uCfNWp/Ybau2e1shlsXime2VFTD1
	 25C8rOuJ0x1SGGqBN953NoPBKiEtlTTGzhiZbXdXJNkbe+2WFu59xXKcYHe5fDq7f2nVh
	 KmFjfT+xD51wIXmZIE7xjJWYdqQY/KocqtVHdAJ6/qddcZFHbKuigIwrJPZwChONe+i6Z
	 AiFc3SSo019+LrSQ5jjfVoBg5+EE8hSfxERZYwnDJ1+yOl/xUYsvSnMtdIoyAgqyOzvn6
	 RmvZnj8M33D/m5vlKqY9ifxyeF0U4STUV1a97coyR3vGQYAaJvb1Nbi9tmpTJsBnIKQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583983;
	bh=C1xZs2bLaUuxHXys2hvMAEK3dktvnB85Xaa3MEzalis=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YAUYBW4XZ/Yx+v0rADLtiGdigGAWWmWcV0Wp2AebZs464P/GgrBE8zy8qMU6JMzls
	 LIrS3an5ETxnAh00eyT1enaSPUhsYxBCIgtR4Fy7i4CeL/qK6frrIaLm9DJEr3wKJp
	 dDgfV1DByJH9bmd+VzmuwnY5+DA+ojLhVe6gdGqiWfuuYd2aH9qxeJdaljsG2F9Znd
	 PWcK53/SmGunUsxJnF9ZOwBw/StJZW6hcxLrsjqb6qRu5Q7LDkxewU8PSN/ZVEAM+9
	 t7Gczx/vII7yFZo/m20v9hBaLnV3z4a1V2EnFuT8bMn9tnmVWIlSXCRgBWA5np7P0y
	 l473U17YBt6PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34AFD405CF;
	Tue, 29 Dec 2026 22:39:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 65E13760
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4BD6740127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 35yHAppUpt2p for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8E53540087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=YvOJW0YM
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com
 [IPv6:2607:f8b0:4864:20::102c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E53540087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:38 +0000 (UTC)
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2745364a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583978; x=1799188778;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C1xZs2bLaUuxHXys2hvMAEK3dktvnB85Xaa3MEzalis=;
 b=YvOJW0YM3r4sV6gkUg5/Zk80CyL4YrM6uciJgAFpCmB6Uwm5P+ii4MCdN1iIToqqY7
 G+kbsAbGFk1NPtqzc1V2NPgLtJ8bNOuA0GopeCsLiz1de88ZgBsIrHKQ7o+amkEa/5Fs
 92HUM0xv9j6jtgd67e8rCfmZtQjHf3CllJTIqDMQyFNeki0pha4dqXxYuFm8EHrWXiCJ
 4ZYsQLWJaquEpbt9zFggRstg0qTf4diFdd99eHtuHsL0SXm98C+8Lml6phrGFYRs6cWL
 6kHznPzxae9UL6OysQn2W2lD4p1w7D1XoCqZNZA48oKo0I7UOGwg9dHdtpWm+msmRKgA
 in0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583978; x=1799188778;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C1xZs2bLaUuxHXys2hvMAEK3dktvnB85Xaa3MEzalis=;
 b=kBywUkYWylMyhonwRpwov5+eTa8RlqVZHwF/fKSOQ+VGgvHnCIIiDAR+I5lC2aXmKn
 zem1kzGMfGOELz3cJ518RKFF7mlTsUYHmgXuSWwckVIZSSD/kQDWp/fqOrfH5eVr5Olo
 YOeoJ1jMkKNpcUXtWZfOXcc7iua3rVxNT1o3QVyptBP63ut8GEW/kSVGDKa9gqqV4C/h
 6oyFfuZeiMII1rHfw+UmPtjAg8USfiqgpRfGclmgF5gfvPqXRd2j4c3fbyBIgQQDosWt
 UpoQfUxxU4Oyh/d8G3QLt4Zd0QVHYmok53I7XC7dZsoGWUuAjDeFieHut2541RoBoVMo
 Ua7w==
X-Gm-Message-State: AB4q+uHcW/CS+1LgMA7ZhFhWZHaVtETV6/tbI2tfiPb1x97AnROZFZCA
 b07dNDlya11dltPglOXRDBGquWXNiaBIDu9SF1yfHLfuimz6JiKXTqg6MQcy9W0ka2w=
X-Gm-Gg: AZFdTZfmpjxvAZ4lHcj/eA8aHkzS+OdxIA5Ziz5JaAIm2ckrCCbYVazYSoq5h0n///T
 t/zxhyNPnJOIFQjMuyBaFnyGPKNXvA55h0Jh/TONss8AE2wjX5Pq+8T6CVwXC8vnq9zZF185MYK
 6Fx68tWBVBgBh9Sc5wLJuW/UbXeH23P2ouKc3YWWt1xAD/QSBLj0G6HCiE0f+ENL2Xy2LTTPx6j
 Pll0TeUIOtShoL230uOhlfyOBkHM8UE+it9XA3lxGmo/xuxVud2o/koszY5KAGJ3GByPi+EMeK4
 uwOFQRoXiJKYvwcIEaDjBnrlso7HwS/Z0CylysxeyNWFH7WzyypyJoaF/Is1DPz6S72qVjt23xZ
 pBf7R4+M2lMrhWxro+LZBXgduTV9nF/GH7CkR0i38sNAXFL8E7kum0eycvPAwgbD0bZxCmM7g/n
 H8uxF7PpvvDgz60u0ChdDHEu+bQFfGeJCB24jxaOHsWL28VAbNjiWA8p7qGL06hNybth/mj4Skd
 sG9a/kxVduYbWl8pnD8qcbncoNsJeJRvc0Fka5BFbk4NQislxHwu13u0O3I8K6mawbSihbmy0xS
 GsMZdyHmen4PTLhEOFspU9zGK9IO11oSPe0ta66ZFfVLEC6WyNQ389tW2zj85eNJoKaczrgMaj5
 1A2x0nYcmgxTeNMuDUvuI+VL7WNVGL68=
X-Received: by 2002:a17:90b:4483:b0:3bb:7cba:a462 with SMTP id
 98e67ed59e1d1-3bbbaf8e32amr17647663a91.6.1798583978228; 
 Tue, 29 Dec 2026 14:39:38 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:37 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:32 -0800
Subject: [PATCH RFC next 02/10] net: sandbox: allow tests to control
 start()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-2-14ff35b30222@wkennington.com>
References: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
In-Reply-To: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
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

Add sandbox_eth_set_start_handler() so tests can hook the sandbox
Ethernet driver's start() operation to test re-entrancy, failed link
starts, slow starts, and concurrent port probing.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/sandbox/include/asm/eth.h | 18 ++++++++++++++++++
 drivers/net/sandbox.c          | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/arch/sandbox/include/asm/eth.h b/arch/sandbox/include/asm/eth.h
index a23b2924fde..af76d44583e 100644
--- a/arch/sandbox/include/asm/eth.h
+++ b/arch/sandbox/include/asm/eth.h
@@ -61,6 +61,14 @@ int sandbox_eth_recv_arp_req(struct udevice *dev);
  */
 int sandbox_eth_recv_ping_req(struct udevice *dev);
 
+/**
+ * A start handler
+ *
+ * dev - device being started
+ * Return: 0 on success, negative error code on failure
+ */
+typedef int sandbox_eth_start_hand_f(struct udevice *dev);
+
 /**
  * A packet handler
  *
@@ -93,6 +101,7 @@ typedef void sandbox_eth_free_pkt_hand_f(struct udevice *dev, int len);
  * start_count - number of calls to the driver's start operation
  * stop_count - number of calls to the driver's stop operation
  * restart_wrap - inject an Ethernet rotation wrap on start
+ * start_handler - function to run when starting the device
  * tx_handler - function to generate responses to sent packets
  * free_pkt_handler - function called after releasing a received packet
  * priv - a pointer to some structure a test may want to keep track of
@@ -109,11 +118,20 @@ struct eth_sandbox_priv {
 	unsigned int start_count;
 	unsigned int stop_count;
 	bool restart_wrap;
+	sandbox_eth_start_hand_f *start_handler;
 	sandbox_eth_tx_hand_f *tx_handler;
 	sandbox_eth_free_pkt_hand_f *free_pkt_handler;
 	void *priv;
 };
 
+/*
+ * Set start handler
+ *
+ * handler - The func ptr to call on start. If NULL, start succeeds immediately
+ */
+void sandbox_eth_set_start_handler(int index,
+				   sandbox_eth_start_hand_f *handler);
+
 /*
  * Set packet handler
  *
diff --git a/drivers/net/sandbox.c b/drivers/net/sandbox.c
index f64683c64ef..84b5fc0ac1b 100644
--- a/drivers/net/sandbox.c
+++ b/drivers/net/sandbox.c
@@ -374,6 +374,21 @@ void sandbox_eth_set_tx_handler(int index, sandbox_eth_tx_hand_f *handler)
 		priv->tx_handler = sb_default_handler;
 }
 
+void sandbox_eth_set_start_handler(int index,
+				   sandbox_eth_start_hand_f *handler)
+{
+	struct eth_sandbox_priv *priv;
+	struct udevice *dev;
+	int ret;
+
+	ret = uclass_get_device(UCLASS_ETH, index, &dev);
+	if (ret)
+		return;
+
+	priv = dev_get_priv(dev);
+	priv->start_handler = handler;
+}
+
 void sandbox_eth_set_free_pkt_handler(int index,
 				      sandbox_eth_free_pkt_hand_f *handler)
 {
@@ -423,6 +438,8 @@ static int sb_eth_start(struct udevice *dev)
 		priv->recv_packet_buffer[i] = net_rx_packets[i];
 		priv->recv_packet_length[i] = 0;
 	}
+	if (priv->start_handler)
+		return priv->start_handler(dev);
 
 	return 0;
 }

-- 
2.98.0.rc2.307.g244b56dba8-goog

