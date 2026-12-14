Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4A0606A32F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HZK/XHG5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBR2Wyih
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB2456072D;
	Mon, 14 Dec 2026 10:55:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DH1j9WCXtykq; Mon, 14 Dec 2026 10:55:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2457E60821
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245757;
	b=cvLbG8fpb++9z5mxvIKkWRVYnN9ndH1CicLcy+XWZo799/edElKU9V803rCRh+NTsoZv
	 6TtnXRwmF9tzsPnqWeGPgpv3O47zYEESpZ3oRWwbWX589idZdvXcNnLF9YDV5II1NHQ96
	 7E8Gf953QGfJ9xJuPEE050uIkaaGHp42vh4GwF9Z8pHLawQ0XrYweKkQJ5xxIRI6RfNkI
	 bWIDzW/I5dW0hR1m/lslL2IU4S+T3ftXP4OVsHF5Pd9pYaaanVLkMmlpVNcz6lw/2A1Ud
	 /7Epn6OZ8mbvyBayR/Q1P6mzimvojnW8Tkde0KQbhpHMlyh0i+ucmF7lMhuuOcJSfvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	b=oqk9i2vR3BpgK/hqDu2TEMJqIyEQt3rMa/T7YhkkYfMfR4gl+IyDrLy//FvdawF2aPxk
	 i67D9NjjbYlQRNcBXZM78mu2ZjjxAN1VN2hYKCGSHz84nyLqOTf/V/zdBGqb01CjrEiEQ
	 fckQPEfUvv6XpdlboHHPgUUMuQIDXbExNjTbOfI3Ybb3PuTBkD2dCAAWjCPonke38ZxGd
	 k+TTgmpu94eDGABx1GqaUbdKYXMVnc8bUMERT+JiSdhMzy8un38mpPa51e+PO4DkqhEOv
	 A6MuVGLfGuZihJZuxrACCnB3m/jeCMFTPyZZZZWyKc4uOlE5UzeclFzP6AEzwKuVvPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBR2Wyih;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245757;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HZK/XHG5kd4KlawX5K7f4PKvrjyoMi1Cqg1hvxrDPBffOxxOM9hQMgF064/WKsSAv
	 GKroNBtedQS8MJA01cXvAIKuCJpCT0jJCO7CN5ekxlobVD2NrHQUJzHTUX2dvV/x1s
	 7MTPaCpH86aGgqzcZ39wyR49A/xwPanpYUdbJynyNkj4KalXDhqG7pSFqa03KQpNZ7
	 EWzDWIgDD5EKVDcqzb6KjxcDGtQPplfkzA5obSXjJKmbhOkl+S3adkVJdLzrZufg+x
	 gjLEIQpf5evfcQQXftc+CZA55A4FnZS2hk24+WRAMnsTax6VdwvGE5k5zgQ9ade/vv
	 YSAIqOOyevDew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2457E60821;
	Mon, 14 Dec 2026 10:55:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24D33372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B40E560762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V0RujdHMNRh8 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46D7D60712
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UBR2Wyih
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 46D7D60712
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:50 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so2216054f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245749; x=1797850549;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=UBR2WyihHN2WkIEWU5hUWjAJXaZlQvkA7y1BzeuzT4E7592FS/xP/gE+jnwQwDn7o2
 +oEbjBMKca1565wxGP2YJgzsamOctKZ3zRydvVxsBMU4oGZ874l0X+4wFkoaWLRJ3lmV
 iTPx5QMnI/ZDBNjOZM1ilptilHXSwGYnH4PQIKlAh1CX7ep0KYb7emBbwR7xZeB5Qmxl
 NfDxZO82NXY/isfM2ndQu5aIJ+u6uoHJmGPI895sNlXA6e8uki+WeepTvHfqOKuJQctS
 0H4bLM9aVIrF0228HZLAmeu01Tfjfb1NyF9r8JLjgqcv09SSoyCD7RTXzN8aY0QxAeAa
 JA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245749; x=1797850549;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=Uv7z8CNx8tcUcra8HFCL4b9ZAqw3UsI2k0z0RR9h1xEBGKBkUvCNweJNFjFWviPjxJ
 9iw5+xtdrSh7nLMqt5VnKGwUQVRAHiAnZldAgo4Ng1PGWV+VUBT3YPlaDc5Kff13o6vO
 3yMIpy1WdaM9eG++N8vc5ag1oojpXcsqAeDeqOaUQ3mgsm7BV8f1SC+ZDj7Kdn8mBZC3
 qvADg4Vi6YFpNaBGBNvMWf/Eaktx14QPpRFCAt69vs2N3F/9MsYWcGPWyzsDw8PUQyIA
 +g0jSsoRSTeHDynGvNe4hztwwZGmi1w+3x9PcGoXlTF4JX6fXBnLveMc2sn7P2/h2R4i
 0vpA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEiHx/4/FIESjis8ZYY5IGIdt2Rtj/SOPBK5VeDZizUOX8lJSTMQJZbCotXcC0PcBkRPS3zaA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFs74/xZJ3ASwefECrU5M8EfoGPpCiTZb1wiyKb8JBdvu1ASEcJ
 GEP8QJY9cElwEZGuFd/cV9kydn1ZLCeRwf9NSC9avVv7hks6g/sR6OYo
X-Gm-Gg: AZFdTZettJthrsTE3UxBMkO4i87mZfRq9xwT1+pRlfZomOfFPvvZx6Cs+nTzJIiFLse
 MXQIOzzMJrT5Lx5bSwOo08xasaj14MCjnH2sBjvyYLtMQ0ehiLFDCddj3jWgtSFsqy5IhF1Zmtc
 15/lvzHY7765E+8K0+aJSZDaIM7WLV4KA32QKzA+nQ9rkZLkmymQQCJ6t3pJ7dKyRxlF7jlssxP
 oKQAoC74EDgDq4fpwLoS1cYtimxbbMQsH2ryTX+gz7MgsB4luwgl7ppIlABZT+WZ1LWyiOOSmhL
 oxOIkfDJKL6EhX8awT7nXpgy4o0MRXfJocseKdElvk/X01zPX2VGaelQS9JYUZQSTeWKPTxAG0W
 JoWaf5ZtZ5xDMk8Jrf1BSWjlMLWb7/p+VwzRMgGLfLr+1+31/oLiSaAfbas3LHTD+l1BqTbcFHQ
 0DkggfUPngiPC7LMsmbtzSLpyEKk1RzOykSbp9BvRsxxcqC9ZZ8eS/Tdub9ZoeakA4V9A+tFQDr
 9E3Bzdw7fN5BsbhJSf5S8+xBa6UBuUDAY8RVGQOOm+a3ofzfupEEOREOVVznhYYIAeTPWqgugSl
 5HV5H07e1LzBYp2P0xgi3idIpFjr9kwbyZfb/0DqWvvOUUjsTp0MFU6B
X-Received: by 2002:a05:6000:2990:20b0:4e4:5e8c:5270 with SMTP id
 ffacd0b85a97d-4e55aca4b33mr6873642f8f.45.1797245749111; 
 Mon, 14 Dec 2026 02:55:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:48 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v4 4/9] serial: lpuart: take the ipg clock on the VF610
Date: Mon, 14 Dec 2026 11:55:37 +0100
Message-ID: <20261214105542.2553543-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214105542.2553543-1-mehmet.fide@gmail.com>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The VF610 device tree names the LPUART clock "ipg", not "per", so with
CONFIG_CLK the baud rate is never set. Use "ipg" on the VF610 as well.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/serial/serial_lpuart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/serial/serial_lpuart.c b/drivers/serial/serial_lpuart.c
index 00de1926023..e9e917c2335 100644
--- a/drivers/serial/serial_lpuart.c
+++ b/drivers/serial/serial_lpuart.c
@@ -111,7 +111,7 @@ static int get_lpuart_clk_rate(struct udevice *dev, u32 *clk_rate)
 	int ret;
 	char *name;
 
-	if (plat->devtype == DEV_MX7ULP)
+	if (plat->devtype == DEV_MX7ULP || plat->devtype == DEV_VF610)
 		name = "ipg";
 	else
 		name = "per";
-- 
2.56.0

