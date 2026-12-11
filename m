Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C3A606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGBpeby6;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=AMwx1njg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60BEE40BA4;
	Fri, 11 Dec 2026 13:38:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZaOf-GPQnmh; Fri, 11 Dec 2026 13:37:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E82140B44
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996279;
	b=L7wmASnFQ1nDdqApxtaZ2vLfDwQ/Ebt6hjX0rDY6y5l9xDS7UpI5x/UBPJx5d4/HlaXq
	 eCuvuPM33V+RTKobCozMjdHdv2+AjrHI1tq9zIaycJAtcaWB2O6gnTn0QOvwpBRbJpy5o
	 w+3JMnnVEsjjJ/8MJTK71CvNgVc/1Nmg/PrXYpjVgrZUETBiA8CJSQN3MP/3fOXIzEjpo
	 vbgaLbGE+DvCe0Qbtxou0yoUplKd40YlioHVgDE0tAfzRdzW8QqvurCFRqhq9eTYutuTO
	 5pw+lUPec+KRMAxR/+yZqdesCnSGzrcdeDN6qcEyvsvOwOIqvFrLU9j44RWmjCw2jZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RXrjUWAt/zyNO2eXqmSx27rPIEQux7ilaTL9n6/azAk=;
	b=EOiG+E1br3OJCdWMk0uo/dfFxv0yh9Rgtfr4ywX47pPGEU3767BT+KcJDSEEFtMp8eGX
	 Uedw6yHxe3L8Unz+dGBtXv/iOlGtwwnRlhA4kx4PdKTO8yu1upIaqV/q7OXAc8/EET8EG
	 9i9ijaDmikzrj+NP/Y5zFfYeaMxlxUYGn/WCw1TO5xKjVzHT2+Gwa4Ea1/oFce6Z6O0o2
	 wojZ6ASASxUIUf69AgVLCRGW6I+w5kG4a4YQnoiBMBH60DV0AR5di47X5c8K2Gq6cJDR6
	 0VlTAD+mlqQjpbZDNjKlhDIfLWJVofctF54irYj/ntWY6gbvOoE/MCUJzg/ppWFw0MQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996279;
	bh=RXrjUWAt/zyNO2eXqmSx27rPIEQux7ilaTL9n6/azAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nGBpeby6Em8QEexTzBg/oL2EyJGewM22n9fs6e67XppAO3Zh+LHW+KfUmuwKm1VBM
	 u2pMvRQTkBheRM2JUKWhbzRVqkGhZMPgLku5gOviaoh9kqVDNKm0qd7JXF1Dam8rYa
	 64uV8sbni/9NVbtH2cVvsLFtlW3PGUGfxR4xLUgLmeC4h5f++bE0guCYL5rOPdp5GU
	 1U+x1d4YR6jJsGe8gQTGz8gBK56TGxpXoPPtwyKDR9Fd7qucW+8tp7FITa/dGwRwm8
	 u6E4thign80J59k+U//p1WHKawahVDaQKqXBsbbUVPM5mROEVaMKSE/cUh12fnZQYV
	 5GAbcZx17TNcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E82140B44;
	Fri, 11 Dec 2026 13:37:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B0D6325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C552406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cxEShocu9_Xw for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 71BA0406A6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=AMwx1njg
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71BA0406A6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so377276f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996269; x=1797601069;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RXrjUWAt/zyNO2eXqmSx27rPIEQux7ilaTL9n6/azAk=;
 b=AMwx1njgEoSkO6ZrAapXsw5QJWjbibTLAraVUBGwCXpjv1zJQY/6m9n5W7N63z0L+T
 kRuL5pm5LXvB3Xwpft9z+0GcPNRhBP/2wct5bXYxuFt21QrP021qe2U+0OnSz4hSHZX9
 iCRbOEXEQ2zJFHYdWOqRpsa8CaIBKZmmFTUy6u4T0OryL7YkHc/csHH2oidNE3noN5k6
 qk2rRY4oxogOlSyU8SutV7PLQMW3xbb7TzJ+hdyIadRyVayGbR4xGh6wZILPeBRAbw/h
 p2n28DObopnAyXDs7unncpZoYv78eJWCFOtx5Jv9Vbd80M5jz9G8BYu0fZJwOosdzxGq
 G0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996269; x=1797601069;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RXrjUWAt/zyNO2eXqmSx27rPIEQux7ilaTL9n6/azAk=;
 b=GGXDXdVG5dEr02fzyacvuhzw8VgYZNgB6omtusA4cB9Z645EvQdqukKD7dGkJkauoh
 mWGeWBZtgrGRXRGaKrJwvEU8dEYa2zuTfYrpcumQc8WCnSg5A9ftzYJ9FxUTDAXLeIrw
 kWro+kD0Jcn+pLRT32RGRQqxpdmag6Vvn+p2Fo+WHTY76J0H46Fmer/lM4mo/kEtPJ89
 9WfewEzYMAB7kkYVDFLx58zcIbT0F/SA6IsFksx+S2GFFFfFxxqKcJr0JyQZmTj00Zat
 1h++Mv6FKnRu7f5IScV6NjDobDMey9hYDGC+V8LbzJ2mxknJKYqG2zGunAkcMart7ffR
 IzDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMncLdGfZv9Fp9vW4JJeRPeWldJn/rl8hHSJ8/T/11fdkuNVm7FuZLgiyG2tL0D4SFGPI7F1U=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/WOlwgO/eoS1QxU/wvqmexeqyNhaJFIZm1XBjNc8/oB3xmanUu
 I5KC7LJXiHX8fydrfPrj9CpB+zODw8fORR965MQ1xPh+F8LDzbhVH5wcABf92mRhXNQ=
X-Gm-Gg: AZFdTZfVOJiCM3BMfHULZF+wp9jVga8y2vnLyx5rDmFLT4hFhNkx71NCxVpT22kBqPJ
 X+uE28wgAmh9eJ/vPKdJQlmx6DSgcxyNsLmZmMAeyIW7PUmNfpcr6Lya8Y7YgD23w0OxlQMUvLl
 ye+Tc7jXLZsG2ZstyptQVoV3oEvKTt+NgmBf9KTJpFk1xstAIPjsJQf1zByFV0iSx8BOFj70wHt
 W3gS/F6vTHjYw09+z9e0+POvAHQwCLcO6OrOo23YmA0TBWRMI6QDY7Y+mSndn7e6wQDHpandbI7
 64uIMtQ7dtaEtrGxqz/TPq4YDx+RwLryQo3jBmkDVSiv7qEsoWR+g4QrrTV7JqgR0z6v4gAPg3E
 dpGWBJopOzVCK9UI+a6WuHYR+4I0GMjdJPOrHfRxpUXabEoBwF+urPq/nFwQLryLQxFCwqBgMux
 Sc3qA3ooGmvkZuJ9LXUhFg3em633Z1dW5WR86Y1p8yO0YpPbkW4XQgRpJQZzfDrdkuhGnZkyzhx
 mjDdEk7XdGq5FchMSDzpQR53mg/V/PM5fNZxkfLzcRQ0uuPyqdKB9rZUz+1Tul50eIW5Qk1hkW1
 RPqenbtaqQoIdQVRlY3ky4BvrS4W3H4fxwbqySBxj3odFQIiQRjV0L41++Tg/K0hg7F9IJE/D5W
 EaEObU99o4Vk483PKDPDgrV7wXVAY48iRM9p7H2+fTHD37Uolp5Tr5q6DrhKtxhVaiXldsweRTw
 rH1VPNcN8QApKhSzLt6EROVIw=
X-Received: by 2002:a05:600c:5007:b0:4a1:88df:8a2a with SMTP id
 5b1f17b1804b1-4bc2c93e8dcmr32558395e9.13.1796996269035; 
 Fri, 11 Dec 2026 05:37:49 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:47 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 06/15] mmc: atmel-sdhci: set GCK rate based on compatible
Date: Fri, 11 Dec 2026 14:36:24 +0100
Message-ID: <20261211133730.975206-7-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In order to add support for LAN969x we need to set the GCK rate based on
compatible instead of defaulting to 240000000 Hz as LAN969x uses only
100000000 Hz.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/mmc/atmel_sdhci.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
index 0b265196f02..f3a030ffde5 100644
--- a/drivers/mmc/atmel_sdhci.c
+++ b/drivers/mmc/atmel_sdhci.c
@@ -96,6 +96,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
 	struct mmc_uclass_priv *upriv = dev_get_uclass_priv(dev);
 	struct atmel_sdhci_plat *plat = dev_get_plat(dev);
 	struct sdhci_host *host = dev_get_priv(dev);
+	u32 gck_rate = dev_get_driver_data(dev);
 	u32 max_clk;
 	struct clk clk;
 	int ret;
@@ -119,7 +120,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	clk_set_rate(&clk, ATMEL_SDHC_GCK_RATE);
+	clk_set_rate(&clk, gck_rate);
 
 	max_clk = clk_get_rate(&clk);
 	if (!max_clk)
@@ -163,9 +164,9 @@ static int atmel_sdhci_bind(struct udevice *dev)
 }
 
 static const struct udevice_id atmel_sdhci_ids[] = {
-	{ .compatible = "atmel,sama5d2-sdhci" },
-	{ .compatible = "microchip,sam9x60-sdhci" },
-	{ .compatible = "microchip,sama7g5-sdhci" },
+	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ }
 };
 
-- 
2.56.1

