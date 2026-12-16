Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A419606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CWIZ/rsj;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MJe9/Ik7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5579560F74;
	Wed, 16 Dec 2026 11:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EI43B93iM4pB; Wed, 16 Dec 2026 11:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B5AB60FCD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420861;
	b=a1uUdz/DqXs09y9fIVaSiX3cceIRjYcpQcc6rLB4uaiuYLXGEmp3nPKXFhBdGVctDDLW
	 AJee37RbnjRzrBgD9UCdGl9P9KcFY8DiyAPM7i+XQjdbVWWPCVn+vkVRxF1xB/jYTKov8
	 t/HfsCSrjQmq0IwIYk47dKnHU2agbHoIGS/BDJy8f6A9PE5Huuf18Tjq3yD4Tl+aLegM7
	 2trxRWuilZd/3xb+Ct8YzXd48U+kfBMKJOrOjXauCD7g+7U33MbippocDNR66uQPVwkNp
	 hHosw+AvC4n4nVqW1HOcAVpoOnbs+KStdtMVoB137nAGzuW/3SbIIxt9OXbwMlesjlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/XWSC8MTlEiQv9sydP6YP1Yc3LJ+Cph2PrN0/OFhESA=;
	b=mZwsa1MxHS/kC3K2Hs+zagXyfR3OQzMbRzsXSI7JgT3cr37idy2M2PrwhGfJpb4eBLDa
	 APUcxBz1nC62+WRMtP7DkB1uvXFqdslpvWT9YR2h+pkVljisrLvL2hL9OyBWWzDNZg0m9
	 PLFYvLfHPXga2OEBAKynSPcP5FOMukCRQpniMw8HM4Qbevkp+1P0xET74GXdlW7RCCkKF
	 63s/AlGUHKhcBEFG0iaTjQenrcjwItTrE+XxAPwu2RKLSacCoXeZpAGbisTK7P5YXRe2X
	 02qQCu8H8ufs1AJzHq0f0SYN5MoNGuHoznlBzYc4GtJy4NcvDyIsjOoAYPGRds6DIvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="MJe9/Ik7";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420861;
	bh=/XWSC8MTlEiQv9sydP6YP1Yc3LJ+Cph2PrN0/OFhESA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CWIZ/rsjxLW5H45+QndU3CQcIS2OMMVFl+oBHI0DiqGZsdrKq5pKdIZYq32OHUrdV
	 NEOxvDn9l1a3oc9AXsaOfEoH+qrpO4agRXgbce2/qrOCo0OyoUzE6+gl/k0t2DfeGE
	 aGdBsdubWVlCUKGV1HTte5DGFNgdVT91sC2jL4uRPloCq2Tragw2GZw6zIME1o8Ej1
	 PkIbvdZbjp/OZ6bcm+THLV5Hvx4kn9i5u/cQxi4kMSXnC8TIUE/dp4U8nhio3fmY8G
	 zukx/vAot6AT3urAy17i69Pm3jKQtRJ9OR6jRowpvLj+gP/ykKEhPBIr6Yn8+1+nIl
	 /yxAZVbdAhwKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B5AB60FCD;
	Wed, 16 Dec 2026 11:34:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35C254AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2485560E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PdBlgllPzJF0 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4100660AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=MJe9/Ik7
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4100660AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:32 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b89399d92cso247361a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415351; x=1798020151;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/XWSC8MTlEiQv9sydP6YP1Yc3LJ+Cph2PrN0/OFhESA=;
 b=MJe9/Ik7Xv85zcJVhA67cCyo65CmqRK1DsTgUK/KWJ58HsBAJjS3f8+wUGAQPa8bNg
 Ry+XFvK0WFqf0gKapxl0aPzF6Z3615hGcW5R/UDRcLCfXJ/IfzFBkxDJALosMIJU2hkw
 a3Zqe0mfo8cb815ActnUJS9MOMwfItGw5W90dAvNFgarcSv5TVGjgyPvxN9S94UI0sRM
 CKf1NG07SK35t1dDPju8WJowDQHvPZkQqBeFn7Bj5SHe5O9nl2kpHfVeSueUCNqj5pQI
 mRu9qb4yORXKqJn2R1wSz23fHl4IwhK+qKYKYI4jE3h8bTmVqxDDQ0cAkA7ZGZUNTnW2
 pfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415351; x=1798020151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/XWSC8MTlEiQv9sydP6YP1Yc3LJ+Cph2PrN0/OFhESA=;
 b=JnGEBeLPFZtU5G93/lHSC1SLQmBkMwwBlr96wysYXJDoVuo9FiV6FCTTNe4W4hQZ5h
 2hhIthFAvre+udwvZlGX8O2/76FPUKNA2Ob/5zVv/s9HsMIsXoci8cOJxAqCj0Ww0icW
 TrXGuZI2qYgzrpllRwO9tl8jEgdchyrKs3mRyfZf94auE/WXA7NpHjWiYd3zdL2wYrS1
 f/yfRAxKOt/INnOSwdAnJMcPIFH1/U6ZZ3TPS3S1COC9KRWfnZRVokVQyHta66oKSBlh
 VLEWpLBfmGclgtTMxsxnAfycfP/l14Zqsi+/5JYexHsYGg85Sfo1hChuec8owO8m/AjS
 08ow==
X-Gm-Message-State: AB4q+uGzP/NWCnMukpi7BT1+mChut5lsbtD4tJDfPZ4rXzh2BOa0Czpe
 Hw4vWSs2aUnVzg0R62PviyB0VE9XX/v5o6OeNsJ8T3UpuyNZipiqOJsLmLXZh0BOnluPPktTRxi
 cMlSs
X-Gm-Gg: AZFdTZesi8O8SJYFhK7Jrrfk1B7QrFDH4rwG1108ipTM//bYbI5C6/aHp3gzYytIgzW
 ScDhr6fDuJ9meclEMhUh2PVVLpFZKnMvZx7d4OoD7/L07HwVd2i/D+3uYZPR9FD+W/rmiDx53EC
 gd0zw2ULMlcmhtM6fRjr2r+fD2CWibYjiSmi2sa5D3b/C5kfvQ9u0kz+huvJQw8ZWTj0cIxnuMP
 4EqR0hkjVEi3YRQ7s7Pj8JtDejruHfW8BrXkeXsrQypmAW2MRDELwC1L6SLpwIsLjKUg80ph+RS
 wc8wnlaH/JUYegTkcEH7+8v/XXSsJHzWlwd5ANQr3nSrPad6g+1ZKmkNn4QqI9MLOc7TzFZIFGt
 uA3veqo6VBW2nDY8kEFvaYzPtzANGTLUBODHXM+0XEAPEwZDlrHGuhL9sb0hB4woj0CE1ByDuBJ
 aRQtodsPoN3CpM+6zsAFrsq59pg4UHuwCxzHGsW8cU3QgbC73AhmytFaUzKl9u8mg3KzhQKAKvU
 cPj2YDIO1MDNFK0A09i/YHWz2Fai/O99pkR8ck+wtNk1RtCzX9FK1x8+T5aercbWB1xDpS4ZWQp
 N3putdn6nfBkNdPZmhlGjkjM1+g8aX9djyUpbulnGscBxMvh7r3ttzhLeWyd0SatyUxDc0PiYi2
 vmXOnm+9OHqx8eJsaBjwOIOFrfyY8JAk=
X-Received: by 2002:aa7:c551:0:b0:6ba:a79a:375 with SMTP id
 4fb4d7f45d1cf-6c932e3ad3fmr1543983a12.3.1797415350994; 
 Wed, 16 Dec 2026 02:02:30 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe82325asm915242a12.13.2026.12.16.02.02.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:02:30 -0800 (PST)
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
Subject: [PATCH v13 30/33] usb: cdns3: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:56 +0100
Message-ID: <20261216095959.2079218-31-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adapt the cdns3 gadget code to the new gadget API.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/cdns3/ep0.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/cdns3/ep0.c b/drivers/usb/cdns3/ep0.c
index acff79ae1ca1..40282cbc3234 100644
--- a/drivers/usb/cdns3/ep0.c
+++ b/drivers/usb/cdns3/ep0.c
@@ -341,10 +341,10 @@ static int cdns3_ep0_feature_handle_device(struct cdns3_device *priv_dev,
 			return -EINVAL;
 
 		switch (tmode >> 8) {
-		case TEST_J:
-		case TEST_K:
-		case TEST_SE0_NAK:
-		case TEST_PACKET:
+		case USB_TEST_J:
+		case USB_TEST_K:
+		case USB_TEST_SE0_NAK:
+		case USB_TEST_PACKET:
 			cdns3_ep0_complete_setup(priv_dev, 0, 1);
 			/**
 			 *  Little delay to give the controller some time
-- 
2.53.0

