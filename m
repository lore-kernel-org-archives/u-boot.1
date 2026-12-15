Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946BE606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 01:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E14jfpR0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2pHwodv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C080860A73;
	Tue, 15 Dec 2026 01:45:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id joXQ-cVMh3b1; Tue, 15 Dec 2026 01:45:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C45FB60841
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797299115;
	b=RJnZ3mEphVgFvj/TRFMFo0nokPaN6jYIz/02sG4bkgKZRQbRYmM4JA+c2A6LJ5ZtNaN5
	 q7rV36z/lfIHCEnqE5kqmn2TKLCg+/H3+BD4mFqKtWe+E96gsqa3re3K9HboeuwJOjyzL
	 XLzy57jCjjqkBxy4vVFxAJL4PGIvcqYXtWQ4Rl/gU+Ss+igYE5sJ+E+SjH2eXp5146sbJ
	 thGAiRSKqaSN/W2noeQh7hhObng6k5QzKtO3UpOPxwKBV8gB63xdYkA2lrZJrHm2tNUp0
	 w5vp+wqRZqv11NwL9VNtiGbea3bFJy4GAfFCGn7K0eWkf+4GRtuRjhsbUPL+dPfVHnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797299115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o7IgoVIllVMnhbiSY5opLfnk5+8g84kh7d0HZJDoxc0=;
	b=MxhZwWuw/RRyT6X1lGStreRj2jeslfbYfOLUshJUPljEBaaEgX4x1xBPNOzPMQOd+oLB
	 HMdI/htG/EBQDIHM5+dQ17vU+oDr/S/gQZcbCsA7hypPSQX123D7KeHi0MA5w89OrW/du
	 itVaXtVlCXI5PBkegY78UwBngjfhRIwixg2aXLEczzvreo1bvW1PSCT67w7ZcQCv4NOXD
	 30iTdKaVLJwd4LL67J5hZdAXI3jnUnC++GQ85o6xK+INn/hdiSN4ieZOHUpPJe2ez2pJd
	 +3DpqkpG8rkdT8dGyUbBszaffsguL9IkGG9IPBscdD1uKTKdpOZ5DgDBNYlZR0BhuDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2pHwodv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797299115;
	bh=o7IgoVIllVMnhbiSY5opLfnk5+8g84kh7d0HZJDoxc0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E14jfpR0ZJfZNn2+2jRYXD5MepbsUgciEWkDCR33MRydWsZvJPy/hFg/T9rKMMjpG
	 JLF863/PRqDz9/BRNnykqcXVpaumuF0YL/xE+BJEbTKrKDAnpVoKKVzm66okO8QTaq
	 Q19YVtkMwqj6gZKPqYIYFI5edIDAcXFZegPMXV0qv3Z8kqsdoZMuE4dIOiBQK2B6gX
	 cLqOJAVNwJ+tndTjwUcFAHYjCa4df58bZx+drWhAqdDva+8gU/Ba+pFTBikfP8RA2z
	 +RGZaMqtftJ/Xn2zjDjc75Z99fFugJEPgo/wsAnGVRFI6ao57HPr94oWRXDuwzb0e9
	 XsJ1kg/8eTlKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C45FB60841;
	Tue, 15 Dec 2026 01:45:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93A181BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:45:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 78E0260841
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:45:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WdnxZfbfWbH3 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 01:45:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 844ED606D9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f2pHwodv
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 844ED606D9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:45:12 +0000 (UTC)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b413997581so81849a91.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299111; x=1797903911;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o7IgoVIllVMnhbiSY5opLfnk5+8g84kh7d0HZJDoxc0=;
 b=f2pHwodvvhKr8kSaNQHvIU7sTiUqPNb+h434UrY6qGnAl1/cmuT8gOVw10ZIJSir73
 u3TYbI/jvWVS5oLU2GBZ9G5CJEPaJ8RTPtirS9aouXWS0Wjiqf6xjgR4GtGPZNHaM21t
 lvKzavgneOpgYrfCpQUw5LMiNR4xGoY6f8RY1ZV8qPsVTkF11Fwoev9MBXcmh8Zia7jF
 v/p/BOWM2F3TLh3jEKcCILP/QwncLaWq6gcw8N/uVKnA5uMk5XRWnQ8PuVb6d1j15Kn0
 WZfDJT5gQ7WAsKVNdgeac3YsUXY1XqCwNsg+5KTYd6X4l9b1z/gDNlpaV1m4sASfh7GY
 UXWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299111; x=1797903911;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o7IgoVIllVMnhbiSY5opLfnk5+8g84kh7d0HZJDoxc0=;
 b=1tNP4aaqDHZu24geq2JjUMrLO2XhN+MwbRbB8zx4aYv2alXCRaIHqcTmuhoMwCDSjF
 D6XpaWw+8RNzPZiz97GkVVzHNoRhI7zaM6aRxvhJMm59Qw/VQnHohE4lel9sj7DLWLgT
 0jDZdud0A7ew4uFPbR5e0QyHpWci4jAT0gLjk+LUlMQ8dpadsQEF+vt6yP/h050toCgc
 Dz0zcdoQ9cZzvvfKTRtF3VVbE92mAxQsEnol8bJBhSYgu/1OQqJCna2wyHdhhbZnOzgD
 8xn4vU/d9KtCogQ4H4LE5uefvsYWI8RMjwdgY2S9fJMLRfO8Ptp+B2py47OzlxFjeDDE
 nqlw==
X-Gm-Message-State: AB4q+uFBZr6tbb8886krcWWtRGUYc7oB58VXmNmbEjw0nejddOnhB8wz
 jpnyEc/pVLcRB5kHmX9wRzfM2/0j8aVhTQz/T7gb/UO/dKSdz+TFPohcSNr2wTPdXY6juw==
X-Gm-Gg: AZFdTZcdXkH31u12KNMBvvUJEO8sXQ8DroedsyqE3LmCTDrUn37EU8JZyHvXIyuzTND
 QZWDsARSydOkT11bE7oZBl/vtJvgh3SZETQErzPgU06vGwWVL66UJBiU5BjAPLmHpa6J9WzMaIQ
 pFEtmWTL+3IBBfsSc0/TdvlPFdr0owFo587VXbNhMenrDtprMy87Vqkzibb/5JQh50nXLktBk6U
 VmTZIb8Cb9b+GRsPr6BHxJCUZefCXN+uGkTcxm1g438CBW/aQSs3TW00UOCPg6M64BMNLrwRJGa
 hn3HnVO+WyuoQwHrkKCL7jlwl66qW/4yBF0MrtMmhG62/XgP6XnNIaJZ/NBUenIcK+vsYgFSeKi
 c/Fq8goU2uwnorhxe/2a2syXK6ALZoSBlr4Qpovq2NG//FScStgbDTi/3F14TbFwHZ6j0zlDXlB
 tuiZW9dlloBRl6oTbufKPZx9+6Ug5Mocuhoc8z7NhoD4nRMhFOG9MCLs5ibX646XAcspK8XLcxJ
 IBB6nC1z7i2GTbtx3U2sL3zPHzS7UW/Lpx4Vr7dwWcgoHg7cjEVHH3wlgst6xCe8l3Rx4JRwa8S
 rzaK//l2xf3gRd19mMPH8AA26RAf1hcidKFkF/U6vr1Cw39HTHE=
X-Received: by 2002:a17:90a:da8c:b0:3b3:c998:6d6e with SMTP id
 98e67ed59e1d1-3b931b22171mr582482a91.37.1797299110600; 
 Mon, 14 Dec 2026 17:45:10 -0800 (PST)
Received: from intel-VirtualBox.. ([187.15.121.250])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95e36sm428995a91.4.2026.12.14.17.45.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:45:10 -0800 (PST)
From: Brian Sune <briansune@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org, trini@konsulko.com,
 fabrice.gasnier@foss.st.com, alchark@flipper.net, alan.tseng.cs@gmail.com,
 Brian Sune <briansune@gmail.com>, Quentin Schulz <quentin.schulz@cherry.de>
Subject: [PATCH v2] usb: onboard-hub: Add WCH-CH334(x)
Date: Tue, 15 Dec 2026 09:44:05 +0800
Message-Id: <20261215014405.3078-1-briansune@gmail.com>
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

For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Signed-off-by: Brian Sune <briansune@gmail.com>
---
Changes for v2:
- Fix subject tags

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

