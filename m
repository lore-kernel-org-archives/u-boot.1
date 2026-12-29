Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AFA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NG03CY8t;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xlrYde+/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 020EF606DC;
	Tue, 29 Dec 2026 22:39:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AML-aMX_uzKA; Tue, 29 Dec 2026 22:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 03487606CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583981;
	b=DB0N89SZAvf8YxBFLNgqyJM6tGmWbrOlC/RaTDheBN1f1qhS5hiYBXo1VCoIL37AVF+b
	 k5kG2MIXg+c62zBXb2CYh635w71l3r4XEKwkeYYAZbM/ktftf1zH+xuH26qR5Y6qWSPLk
	 lK1yirfB1gZoAER3v0hwQflvg7txd9oylRRgAwNvihHTVwx7SUu2i/7BKD/qFRXHqrsH3
	 3CU+xz7STmODLAoFunoCD3wxZcXFHR6auOCpp8oEUxGKZkf2uWhLser5g6kTgHCk0fTU/
	 rgUzmSh3TKmhndtfyag85UqQSVPKFIvCPgq5dCLH4dRHMRqs6Dv8GQtSqrKHuCVZb4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583981;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=B9Wo8lloRsGSTs5N93UxuWeLNxBf0X85bPQ8Q1LnnNc=;
	b=Fd3EZo20OHVlV1YVdBnReDkQfSWYWznj314MaTgzjIvUh0/xUcbkuaEh+DQy88DWXR4t
	 qvZflqRMx3oOn4Omc3ftwLymCltTG3X54MslLywL99YvadA5nkjXhrLLVSYfxP6CNaVYG
	 Y1NTOpmZqp/Z8VmxUel0KmpI1wQwvSW6pD4kFshfWT92XLTAf0z4IVmUIgpBmPNhw1q/7
	 5yfIt+xmMr/NMKlhxpsHE0/DICvrrhUgoMk+m2pX7+T3sLGMWYfU11/Bcsfs8n/gI61nM
	 oCDvnCgIiZslat7vm7JMovZJY8ECx7XQ7qxhfjjDT6RuyusEUjJE6x/PskXkzv4mqIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583981;
	bh=B9Wo8lloRsGSTs5N93UxuWeLNxBf0X85bPQ8Q1LnnNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NG03CY8tY0yVdEU37xrhZSiCWwryIhLb4/SbA71Hu8RPn5uejWDoEIb6jqvMjhPBI
	 FyUE6ViF7q8TDKtZojcKWTJqq0CDAjP2hE+kTiJzktimjL0rB+/gEndKgWgjNA+/Sy
	 19DixQ19Aaw6kzO32kKzPahDDtOR3CmlyD1dvzA/Evwxe10sie66gKOhnkTshQE/kt
	 ZBbBXzV1FnewHdq7TFPnxH127P+cHbysgy6Ry6d6hs6iRYmR7e4b6Oksw2lvSK+p8I
	 jW9vC31XNCMSsW54QeT+SroBG25UpnVb1Iao5TMOszc7JGOkjN5OfxPv/sEL0zpdNI
	 HqezCRjJiVYSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03487606CC;
	Tue, 29 Dec 2026 22:39:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB8103E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD5E780A84
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OdZ1Wb-EG70k for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EAE5D80882
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=xlrYde+/
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EAE5D80882
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:36 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bb719a2acdso4107385a91.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583976; x=1799188776;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B9Wo8lloRsGSTs5N93UxuWeLNxBf0X85bPQ8Q1LnnNc=;
 b=xlrYde+//+KAONj6PCZ8GCumt8qMe0Ydj3j+VJY4LoR3xVl6jBU/lQ3VyYalmoP6hX
 hlKcWjvD0Cx60qaFeh8IfTgtuBCYyGawIfAb41KnpzXwrKmCdz9QAUGT2aPFfEO+pIcF
 NoInAnEr4eFSW59mXMb+13EX/gZHL2/nhBTkrVLWoh/9Af84el5lgt+K8WLJq7wKUoMx
 I43Isg0cP5NJDkeBTBedEKrOmhYJiMNSCtferTFszHbIM8yuBuvkWScNvzba4vW7eftC
 9+1825RglmlinDndywCLENpjJqtgRZgyEYgtcasmCxDM3OFVfrS40/bk2LA6qXhqR/R6
 C9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583976; x=1799188776;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B9Wo8lloRsGSTs5N93UxuWeLNxBf0X85bPQ8Q1LnnNc=;
 b=eXCXGozTGlXVjpisFViYuc5U9WD+p9GHqJ9HiCuRFVn6MAnAkZUJ0lVlLWzPvY7D7e
 9C7URrF+Um/pOn6oRjVKzVdkIS+9nxVIQgiMJ59lqWTZlna3Zm9AiBrRm5CKsWhHXmBD
 wHOpAM7aznTYzRvqvVZS41bg5yCOX0fCrOxJiNcSFEHsE4aY5LsKn5rjYkoeRatYB6uG
 mcyk4ny0BanHWojeysZTcZPpc71NpWuaMG969IA1Z5mh/T00yvOBVRBr1ewJG1QOsBo4
 y2qIDT0/cJTUiXYOn2msZGfvGXvL18hczlp2+hr+fd7jGZzdPDEZVqMZ5TnKJJYrUbnM
 0BQQ==
X-Gm-Message-State: AB4q+uHZLoBJyPLsmiyJgnAvBmi++z7I/QO24TJhCMYRk7Z7sbXxW1mt
 ARyFrtha8Iwoug1M86qxWsCd2djHp2vGLJ9MYBC1Yrgy019ZgE8Thq0Os+erQbvYHfU=
X-Gm-Gg: AZFdTZfXgMMLUEG7o/OQGXnWcejMGRLTOwkikmLbkoclsIhInf5JBJvspkibz1uiHe8
 122Kn3I3ASs6qDxC+5YpGQJEf4Gof9FKlltL3AbTUEefIBsMpmtS9lOZUjODi1xhFzOyR3LinjT
 NUW+KQWeGuEY1I0+ShlYPQ56//jQj7JxHa3uy8Tq4M2IDmbB0JH1I3PIMuorrMSE10NjQ9Yb3o+
 8fNTqsmQlSNapxJbzleRexczaiDNruWWJiuzyzskR2noaKe9GwgV8KTkf1oQwFW4rZ0+t+6L55X
 WeJXk9Fy8iRWMMS6i2UJoGqH63cEc665Ce0dwxOFMIKQjfPjrlOs1IcH8+5mt6TS/X1WkAS8YdM
 DMeye3aFSkC/CXXURMkdkESW1MGD34RyGDxVt9VlommNI+O/EDW/sb1wWEj5Y2+yyyzLbReKCvb
 hXmdvTB2vPOHUIYH6M/ZY4E69z71PVwYRQFr7dkXhRe3noj2jNhXBYFhkxXSN8qhM1YEW3dPdgM
 4xYIE3cOTC3gXGZjEWPbEGkYEbhmAG38amDTUAmcf0sEtpxz46DNEjiQMtyUFMa/PYBTqnjrvDv
 mPjle8E2GL+epQi1n7mGvCCemQxLrHSupQdXx9TDyHmu0BReIoTmqs0lHYpk38bdBA+buF7qkCz
 FGAYkZqRAzaRrsbe9MylCQ4upiDLfxvzDPYTlCCOXkAHSEvNrvCoA
X-Received: by 2002:a17:90a:d888:b0:3bc:8da:925a with SMTP id
 98e67ed59e1d1-3bc08daac49mr14817616a91.12.1798583975744; 
 Tue, 29 Dec 2026 14:39:35 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:35 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:31 -0800
Subject: [PATCH RFC next 01/10] net: eth-uclass: add eth_halt_udev()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-1-14ff35b30222@wkennington.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

eth_start_udev() starts a given Ethernet device without changing the
current device or ethact, but eth_halt() only acts on the current
device and skips work while another eth_init() or eth_halt() is active.
Callers that bring up several ports concurrently with uthreads need to
stop a specific device without touching ethact.

Add eth_halt_udev() to stop a single active, running device without
touching eth_get_dev() or ethact, and call it from eth_halt().

Add dm_test_eth_halt_udev in test/dm/eth.c.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/net-common.h | 11 +++++++++++
 net/eth-uclass.c     | 30 ++++++++++++++++++------------
 test/dm/eth.c        | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 75 insertions(+), 12 deletions(-)

diff --git a/include/net-common.h b/include/net-common.h
index 684c1c01ddc..427e23a8e44 100644
--- a/include/net-common.h
+++ b/include/net-common.h
@@ -225,6 +225,17 @@ int usb_ether_init(void);
 
 int eth_init(void);			/* Initialize the device */
 int eth_start_udev(struct udevice *dev); /* ->start() if not already running */
+
+/**
+ * eth_halt_udev() - Stop an Ethernet device, if it is running
+ *
+ * This is the counterpart of eth_start_udev(). Unlike eth_halt() it does not
+ * depend on which device is the current one, so it can be used to stop a
+ * device while another one is in use.
+ *
+ * @dev: Ethernet device to stop
+ */
+void eth_halt_udev(struct udevice *dev);
 int eth_send(void *packet, int length);	   /* Send a packet */
 #if defined(CONFIG_API) || defined(CONFIG_EFI_LOADER)
 int eth_receive(void *packet, int length); /* Receive a packet*/
diff --git a/net/eth-uclass.c b/net/eth-uclass.c
index 18efbfeda71..2df24f5a51a 100644
--- a/net/eth-uclass.c
+++ b/net/eth-uclass.c
@@ -371,10 +371,25 @@ end:
 	return ret;
 }
 
+void eth_halt_udev(struct udevice *dev)
+{
+	struct eth_device_priv *priv;
+
+	if (!dev || !device_active(dev))
+		return;
+
+	priv = dev_get_uclass_priv(dev);
+	if (!priv || !priv->running)
+		return;
+
+	eth_get_ops(dev)->stop(dev);
+	priv->state = ETH_STATE_PASSIVE;
+	priv->running = false;
+}
+
 void eth_halt(void)
 {
 	struct udevice *current;
-	struct eth_device_priv *priv;
 
 	if (in_init_halt)
 		return;
@@ -382,18 +397,9 @@ void eth_halt(void)
 	in_init_halt = true;
 
 	current = eth_get_dev();
-	if (!current)
-		goto end;
-
-	priv = dev_get_uclass_priv(current);
-	if (!priv || !priv->running)
-		goto end;
-
-	eth_get_ops(current)->stop(current);
-	priv->state = ETH_STATE_PASSIVE;
-	priv->running = false;
+	if (current)
+		eth_halt_udev(current);
 
-end:
 	in_init_halt = false;
 }
 
diff --git a/test/dm/eth.c b/test/dm/eth.c
index 6159475d2f0..11cec6019f6 100644
--- a/test/dm/eth.c
+++ b/test/dm/eth.c
@@ -234,6 +234,52 @@ static int dm_test_eth_prime(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_eth_prime, UTF_SCAN_FDT);
 
+/* Check that a device can be stopped without it being the current one */
+static int dm_test_eth_halt_udev(struct unit_test_state *uts)
+{
+	struct eth_sandbox_priv *priv0, *priv1;
+	struct udevice *dev0, *dev1;
+
+	ut_assertok(uclass_get_device(UCLASS_ETH, 0, &dev0));
+	ut_assertok(uclass_get_device(UCLASS_ETH, 1, &dev1));
+	priv0 = dev_get_priv(dev0);
+	priv1 = dev_get_priv(dev1);
+
+	eth_set_dev(dev0);
+	ut_assertok(eth_start_udev(dev0));
+	ut_assertok(eth_start_udev(dev1));
+	ut_assert(eth_is_active(dev0));
+	ut_assert(eth_is_active(dev1));
+	priv0->stop_count = 0;
+	priv1->stop_count = 0;
+
+	/* Only the device asked for is stopped */
+	eth_halt_udev(dev1);
+	ut_asserteq(0, priv0->stop_count);
+	ut_asserteq(1, priv1->stop_count);
+	ut_assert(eth_is_active(dev0));
+	ut_assert(!eth_is_active(dev1));
+	ut_asserteq_ptr(dev0, eth_get_dev());
+
+	/* Stopping it again does nothing */
+	eth_halt_udev(dev1);
+	ut_asserteq(1, priv1->stop_count);
+
+	/* It can be started again */
+	ut_assertok(eth_start_udev(dev1));
+	ut_assert(eth_is_active(dev1));
+	eth_halt_udev(dev1);
+	ut_asserteq(2, priv1->stop_count);
+
+	/* eth_halt() still stops the current device */
+	eth_halt();
+	ut_asserteq(1, priv0->stop_count);
+	ut_assert(!eth_is_active(dev0));
+
+	return 0;
+}
+DM_TEST(dm_test_eth_halt_udev, UTF_SCAN_FDT);
+
 /**
  * This test case is trying to test the following scenario:
  *	- All ethernet devices are not probed

-- 
2.98.0.rc2.307.g244b56dba8-goog

