Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828E5606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ysYfqH9C;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g21NttU4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5DAC941155;
	Wed, 16 Dec 2026 11:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lQKVtbzl2lCm; Wed, 16 Dec 2026 11:34:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05CCF410F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420858;
	b=mDmvlvvte2IcY/BeGbtgoENKXSQukaiUKvvSTGIaEBka9kjoNHLmQCv4gV1pjXFuQcM1
	 HavwjP17tMiS17KQGaIN78lT9CL0Pyh1UDWqT2j5aAuHBkqzquxBFFzGR4kiZfxMhZPPo
	 6xfOp6dosB2jwunUCFGK1h3Jlond4hWWlJFlSoNPjUrWH/EQtNDpVyC6EYxCVbu8a3bRD
	 VYdpBb5kEenaGIKZGXAQrH5jVVT2sUAZ6qpQ92NjLWRHEu6k64qz8aVKmN9HwZUVBC2Fk
	 AzMwuUf8fpiAS4UFxBKNzyly4khFNPz1kF5m0SRdX5u1fPVfxQYeyXrcY7AV0j8oiYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cUCXB2Hh1KEVuBttkBHfzo9RbsDtI0CS3TqBKi/NtqI=;
	b=sOHOzaVGlAsKbLNjzfwRsh6Oal5AM+b3NnSqKqG7COMqCds//HPE9xk0dapvPMeKegk+
	 1SBUy60sEWeFOUDZdQ4wn4xT7blqpiwGrrTxNyiUe18A4YzQowg58G2yztIbIvuSXEcEu
	 1fuq4dDSgk+daanCg1zdrjfN/EBEv75KVYYIW2HdnH/+N5w8e4xXMMh3R/LOS5RDKtv+e
	 oENu6XEkhF2X8AjZJGJ0RQ+qHF50+mKHKuJEW+nLE5d2yYBDtl375vTm3Qs8+OmAwHLmy
	 RxhMHBFrm0DvijSn4KjvZwvsInXseLqsORHYZXizK9e45CzFpzvSvAgQ9+V3BbUHemA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420858;
	bh=cUCXB2Hh1KEVuBttkBHfzo9RbsDtI0CS3TqBKi/NtqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ysYfqH9CJr4d5xa3GsMwPZFkf4svjHLJsFEPac7Uvg3S8VDtH0NEoRF6Glo8IHYnZ
	 EYi8HWj1cUKf5J3wSh5V8JYcopZRHfE21+dnTTleS1HoGzqSd9Hh5yM/9TiVV1gyzs
	 UpFg9DLeYRGvrWQQnh8FQWN7MnkfuvDYunRn5Bwteaqqjbr/6PVc9Dd4iZNnwwriHR
	 jDFxHxQXWhvfF3wKj2W0fpO0djE8FN6QHoKLfGtdKnZhfzKEiX/lVeY2CqPinjeoDy
	 kUMEjVNPlWkn0oigBijoK5shiBbIHDHZgb1YRiYDEkwp74PDaIZe2I5cetp8vN9bdj
	 BNiN86VIAiT1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05CCF410F5;
	Wed, 16 Dec 2026 11:34:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AE7C4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 888E360E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DlCZdbW8B8ly for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77CEF60AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=g21NttU4
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77CEF60AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:56 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5664cc0120so18543666b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415314; x=1798020114;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cUCXB2Hh1KEVuBttkBHfzo9RbsDtI0CS3TqBKi/NtqI=;
 b=g21NttU4lLBITksOHub4yVTPtgH3BnlCTDyPgAwTqko0yxjBPAWdJG9q/82iIT6dvh
 W9HVhB/+Jurd0DGisBHBdXcc7sJds0ZaeXBBdH9fcviljRvYf8EtTgqvzOp3npvtIuOr
 5dq/l5qAylT8J+kMHJ0JjKb0BXs9WShL/nF/vv1X+qLObJ4gn1zRSxTGo1AqnT4Ehin3
 AzPLDcfu7DdjzLeMqhViFmTNBkexgfhFpdAWAZHgMmvpZXASog8XiqvXS3tgfb4PL9AL
 uo6dFAmBC4w8c4modTNwQ46DgYMSNc/pw2+d+BcRGwCpQMqBz4UnetF7XkrCmZDVyFIa
 muww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415314; x=1798020114;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cUCXB2Hh1KEVuBttkBHfzo9RbsDtI0CS3TqBKi/NtqI=;
 b=TkOb/WxBOZ6YqTlc2KbonYQAt+hw/nQeD8k25LoPdixtVsKt+SCyuDBX4PHLhqtmZh
 uYTOA3s4bCyL0kdYUfO1XmFj8WAXgVRDOZEYT2MUGcRG9RfcguAY7105iUh4vyT+/SaN
 NmpezRQaK8+bdmQ+9rkcpI8OKbMbmqUwUSRfokcZwvvW7E/ESe3J8tAIjdJwpaVUymkl
 womSjY9gBCwDqLMVtJrxFtzH67EMBxUqJcFxFyA8P+n4ofULXqB5OZT7vI2v4scU+++T
 zamsfuGVszDrVS0ZFKeh2aHGzDSTaBc+WnF836ZQ6gqF46/MBWVaUdbT/wkCc2e1h31e
 QI1A==
X-Gm-Message-State: AB4q+uH7EdQJDEP3RrzCXXNxmQbwNoPInZqynQbg5WDxyMTs1l/Mvzst
 eyTN9QPQSjmkRqMx7QQiRWDxzOGQHUexHzp7TuXvJWf5WP2U11Qujlf1+DXn3sp+q3L0k1O2dJ1
 0ZIe/
X-Gm-Gg: AZFdTZe0+viUf233+jESts51kyy1iKF1tMW7oRJEjynE4KIY2KdlsQ5tdyTJxfX9V0P
 0X7JliL+NmtkQdiLBSDPvhc9FBuazjQvRJQoBzyNh3+Ph2X82L6KjQvNPPxyXG7kUPF5UukyZXx
 7zlX3vx73MSIe+mmEUr6sD7rjCW8LwhyzHV9Z69wBSqmqdZe3BUwqj9xJdQjvaBFxKw+Hh741jv
 ocJNM/RBuVGOpiU/WDBRjqWYGI4b2+BHAkk+7kUCO7tzdRGgBTn5tT3vu1Di0yMTU3eqDPcuCh/
 fb8GQ+pep+gjCXfrN0JHNTms0OiBnFOe4gWd6swXH+j3OFQhD2cz77Y4S/oUVxjsrP/5j/lExES
 xfzD4GbKYGQkjVC0P4CVFgJCcviTUT+ScNOf06BvOS/5oAX8vqZDHRsyUh4qPFbR4XfgYI63Sn1
 hb3wY4iTYUi1Vfg9D6uYgraSxqiselreaPPxzFxAGZKH5V5Yx15Qfy3yXJ9D82fkO/hjs2htuff
 UpgHOjtfW9cwU0eMDbcbp1XqgU0UdY4Frd7kI178+v3Mb/25hEEbzKZre+xY4fht10gjs5AQsIh
 /KlXhN4PuiWPYciluIP9jrvgWw+9vxrYXl19cww4z6D77IvgdyGpDEszEoHauQOyopI0aASoIiR
 cGqCYTA7o94oo5zrhuXRdisT4B1fdvV8=
X-Received: by 2002:a17:907:ca6:b0:c56:2fc8:4fd0 with SMTP id
 a640c23a62f3a-c566e7893b7mr186020666b.4.1797415312904; 
 Wed, 16 Dec 2026 02:01:52 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:52 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>
Subject: [PATCH v13 28/33] usb: mtu3: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:54 +0100
Message-ID: <20261216095959.2079218-29-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

Adapt the mtu3 gadget code to the new gadget API.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/mtu3/mtu3_gadget_ep0.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_gadget_ep0.c b/drivers/usb/mtu3/mtu3_gadget_ep0.c
index 4b0bc5f02d10..07775d23d508 100644
--- a/drivers/usb/mtu3/mtu3_gadget_ep0.c
+++ b/drivers/usb/mtu3/mtu3_gadget_ep0.c
@@ -300,20 +300,20 @@ static int handle_test_mode(struct mtu3 *mtu, struct usb_ctrlrequest *setup)
 	u32 value = 0;
 
 	switch (le16_to_cpu(setup->wIndex) >> 8) {
-	case TEST_J:
-		dev_dbg(mtu->dev, "TEST_J\n");
+	case USB_TEST_J:
+		dev_dbg(mtu->dev, "USB_TEST_J\n");
 		mtu->test_mode_nr = TEST_J_MODE;
 		break;
-	case TEST_K:
-		dev_dbg(mtu->dev, "TEST_K\n");
+	case USB_TEST_K:
+		dev_dbg(mtu->dev, "USB_TEST_K\n");
 		mtu->test_mode_nr = TEST_K_MODE;
 		break;
-	case TEST_SE0_NAK:
-		dev_dbg(mtu->dev, "TEST_SE0_NAK\n");
+	case USB_TEST_SE0_NAK:
+		dev_dbg(mtu->dev, "USB_TEST_SE0_NAK\n");
 		mtu->test_mode_nr = TEST_SE0_NAK_MODE;
 		break;
-	case TEST_PACKET:
-		dev_dbg(mtu->dev, "TEST_PACKET\n");
+	case USB_TEST_PACKET:
+		dev_dbg(mtu->dev, "USB_TEST_PACKET\n");
 		mtu->test_mode_nr = TEST_PACKET_MODE;
 		break;
 	default:
-- 
2.53.0

