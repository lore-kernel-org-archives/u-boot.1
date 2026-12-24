Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAFD606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PX+kI1Db;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=kRw3b9Bu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCEDF811B8;
	Thu, 24 Dec 2026 12:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ld4EzYtiIkco; Thu, 24 Dec 2026 12:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0CCD8112F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114220;
	b=BThlWcUnvp25asKcgxv4QK8/3EBP8/BexJKgkAy5NeX5uCN9Tzr+ZnvXWNNxHXXkn3Hl
	 7Qy2PJd/HmOy+2Xqb8xEqBVEy1U6hYIEvHnF0i0ew3Jbf47o/cXVHSnxfiybcF0d2ddFY
	 Ou0EsJ2/5Io1qk6qcfjEPoMqoWV6sHD9RK0C+FXmVfIxR6ZzGHxo0fqeoakaNomE97U1Y
	 KxvsXHJipPIGt05v3Srx1nPsoUxRx+u1Fxwc46/omkqNkvH3nuRsq5sgqw0EkE4MF98Rm
	 yIccE5k8o6M2ApDfHXTsJVd8Rb8Qcuu+2Mfh5OGw1cDZgW8+1kBITEyX6qwcuiuxTsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L9ltLbD0uAyNaMOcLl6RPEOjGqDY8wC/MyXpdfG3l+g=;
	b=dRq0Vzby36snaQaONHKZ5AyAZONQKWFhNY7vqVp7Mu/VhhsaRDHTsF9/cZZaOpQ8MG6l
	 D3323cpDCJCITp3oG21UfUrvOl1VgVGZx2Dba7utnq4T4lhv2RiUJ9LGoLEoNt6HQiIP9
	 FtahuMgJoBkA/3DpgRoDVbqsobqXwnCd8NgqIi+dC3u6eCISa/rr22FRUQpP8AugMsd4Z
	 fXmtBbLozEExdUU+26DGp43zFS6/eBmw+PcgIiBtY47akJdle/VRPi9wX8n6W4EONAIrx
	 UqNI5e0EUzFVfNevip+nSP8xkSkplfd4x12IFnerhjMaqrRXN3XnkrwtmaIPeEDdDnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=kRw3b9Bu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114220;
	bh=L9ltLbD0uAyNaMOcLl6RPEOjGqDY8wC/MyXpdfG3l+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PX+kI1DbsUsyXXyVBGV7zPsOIpRh1lOFmVZEYq1sxtXzwfmThi6E8YR4KSyk5mWre
	 xrcMHN5RvjUfr4lvkcDH5/ham+H+QE9ON42RPMMnzSnPj85ZVZK1xovzsp/ipJSHtW
	 oRqwR7BmSSFSZ2nVYg1oCy/X8scv6tluvePlTNGGBuVTdunzvitDf8ABV29innb/ep
	 lwqsrVpAegm8jq8eEdn8IwNFbxVJw2u8T4wn4hv+1T3K73FUahvxtc3kbleZ3BDmse
	 rI2gnd6wpgwekL4mLy6jLTJuaM7CmV4k7FeTL2yWw1hm8vAIa3FX3d9aV29yNDNpvs
	 0cPg/3Ki/9n8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C0CCD8112F;
	Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D390389
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2229D811B8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Os7-YSCzq8eA for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 07B6C811B3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=kRw3b9Bu
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 07B6C811B3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:14 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so25700015e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114213; x=1798719013;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L9ltLbD0uAyNaMOcLl6RPEOjGqDY8wC/MyXpdfG3l+g=;
 b=kRw3b9BuThTBtNoO89eX2yqXPgSgT3AdT1im1SwslCgBRrvWgZtqX66oUC/Jak2tLe
 8zJpEe95NKH4O7hGLEUE9WChQ2seR7F+yjq8wxszkzBu8KuNUnehWnKLsPn8BUd/25b6
 nZ4KJg/EJseDAwYacUvQq+UH+nQvFKFQZATC3/uAEOM2TIXk7hdkmDT+DeeajKj6GzEL
 qtuowFDw/7dH5zAjR79LnxC1TjO8GtpZl9T5Qpejve1OpFqoM91PJNh0AVgJogShjbL0
 45LwzP0kzp0afK3T35WkAh/Sec5VhrelDhr2G1AW7LqMaWigYTAB/qe7mnoH0MyMJ89C
 HQxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114213; x=1798719013;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L9ltLbD0uAyNaMOcLl6RPEOjGqDY8wC/MyXpdfG3l+g=;
 b=FXOF39mnQZ718GPt+UjP32Eazqev4VPgjHf7qqEPEpSuJM/a2LaOnChcIS8OSTNcKq
 h0NkXbz7acRwYvvSJFgV3ZJdmhaT83s/nFRWwic7rDuigMeQWmIuEkLcCx1nAEJew4sS
 xvb8ypA1YHAENrwoVvXZnABem1Yxim7LAZMyiSbaoz7XTwbWzvTyzmu5/9n3vdxjGbAk
 tAHQ31Fi1Nee9klhyEJjWtnxTCb8+MiyUEnlBNlINryHlnpHnFJ0+7ogyqGGP4fAP3ll
 TAro21Ba997Wq02k+bbBHAw+ehLnmZTwBg490DqUwbIvbmfQZzK80i8LD+yYJpIk00Yk
 pn7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHQmSxfSFtpMHdVrfKFKn3YMc3Un4XK7/cRqoAws7nyOwqaBDbA/LjRGkXNW6itclOW1aYTCzc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFigQsZ6rAG9eumQ5Xd3DA4MP3hK9jMCmX1Zcg2S34Jv42XHHBB
 0sN06MQuOQbtZWXR85A1l4ostvkaejEEepDp4vOb+TOnt1C8wDk0rJoinbKO1ZUkxyg=
X-Gm-Gg: AZFdTZd+AWSo0yXwQdQr62ugBX02OBanmHmFsv758iaVpb4qnfK4uTbtoo+phpKG4I1
 JmbCprjBgCpMNvaDm6LIBD8M6X+4h7eQzqAORm0jIV4bvdXejcIjpb5Ro+0qD1t4QnnKHn/X1EY
 5lOqCWtLLtjKoEDTyaNMfPqOEwnsw2lHmc16BVDDFXYZB+BNyON60RdlUJBp6knhMO+hxIFp7DQ
 sWTg2d3kG1m5eMsUgbPxTgq11CI2KpoWDqvZNWz4glRJ4S7+nWrPAYZjo35GDQO6xVwJ+U5nheN
 oyZIu/osUTyK7lU3lg4oZOBKfr/ChPjf211SirnTbgIG65knc6CDKWoEqYFOxY/SUhy9y5M6NyR
 1tknqKw/SXTK9EVVtO2S/64MN+C5B8cUXoLykN9sPghxGHvA9QTN+AwsusC7AM3d3qNuMZimPz8
 3IhYBqRY5AsdqAmGhoOTHdcvpgb/CRiM026hwYWTRC1rjtr3dkHl2UoOJI7iDlCjrlW6i5EBqO2
 42QRuOgVoNxLcV8WOpzEGFs1XoLxymClL+A2LsBgJqeHAEq4q/9e48fNMgra9U/qIIdHOvfxsjF
 4nAjpEHlyxGkddzkQpO7qo6G5oZW3sIsvaViusUy1rBql4kR09w0xpnwDmB0x6MsEz4xsv/+LBt
 ldOdSuCV9n6by9eLYJr1nlUipGTxItuGA318jm0dNUgMyeZ6DjKUPtP5o0RhEwO4S51Rp15YMDc
 8g1kV1HK7XYDuYZvl1rtH8KofoDyo002L4mgJx+jrjNUHhJkAO/E8C7LYO7Olv
X-Received: by 2002:a05:600c:4caa:b0:4bd:b4e9:adb3 with SMTP id
 5b1f17b1804b1-4bdccf7088bmr107153845e9.19.1798114212808; 
 Thu, 24 Dec 2026 04:10:12 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:12 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 02/13] serial: atmel-usart: allow selecting from
 ARCH_MICROCHIPSW
Date: Thu, 24 Dec 2026 13:08:25 +0100
Message-ID: <20261224121002.254921-3-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USART driver is reused by a lot of Microchip platforms, in this case we
need it for LAN969x so allow selecting it when ARCH_MICROCHIPSW is used.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Patch unchanged.

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/serial/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index 9ebc251d891..8949aae0dc8 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -693,7 +693,7 @@ config ARM_DCC
 
 config ATMEL_USART
 	bool "Atmel USART support"
-	depends on ARCH_AT91
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	help
 	  Select this to enable USART support for Atmel SoCs. It can be
 	  configured in the device tree, and input clock frequency can
-- 
2.56.1

