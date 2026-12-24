Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF723606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tXyobRfi;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=fIe6WiOi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9865060D74;
	Thu, 24 Dec 2026 12:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdkeFCJ8GIGK; Thu, 24 Dec 2026 12:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A14FD60D64
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114241;
	b=Wwstqa/eHq5HmG6zDPLjwBX0RlIvqcESuoozPdCcDgJs4BlGpZCJpoS1344Dd/rdXwok
	 IJjrAfiJzDu8YxSjSTIeXL3ngxtpQ30/wA/VYFXiOY7/8ulw0UD3+li9L9BkJelBXTujB
	 H24vFh+PMEmjOa/HYOJlIXAxWCXqqyRaZKbNniJsc/iJ/XL/UpE+cLo5yWeL9IxIYeiYc
	 efXf0LEASISnaxiQO1iiLpHbmvYgluFml55/V87N39FTNIWvqXKsr3lv53xPeEG+wZMxu
	 dHn5fdKvxa+5+P3HSGpDGw30hlDInBUVmryIVCFLGGsBOJ0q7lrvr5arTGtiIvRb+pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cryzf8f/j3MANfGnSGWGXL1AMWU1VX5smd4K5Ykf+JI=;
	b=OQV+OQhLtqha2Ik99LWnQgh2Ppb0bOmhfRAKlWw/6Mho9gYyxMjf0I6sWHU2ufvxdsNW
	 VA1t8vw5/ewZVpFdGnhS34bEakYY/bIlNcdwMTtKVUoQMSQcD7WdywvvZ0lbfeLgZFynQ
	 UkV9cz3L/FTlnRpC1WlDoT9Eu53iWj9V7vCJxcZ725LcoTEfnqyfire7supYWk19troLB
	 FjMSXVmZCBxK5iwuua0k9x6W0z7PDGPVjvroswJlAIREZHim8rKtYCu/QxI0FnnCUxz1j
	 72WDAWIHRJoLcHKdYsBesVeXXCVlBEzjx5sEn5un/rsbjabPSkc73g3k2CDot399teg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114241;
	bh=cryzf8f/j3MANfGnSGWGXL1AMWU1VX5smd4K5Ykf+JI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tXyobRfiGVuJHFUnFpUv/lpqxlVNBCRws7lf5d6+G+m3cl9C0+Z3lUclZL3q/DvHv
	 P72FDljcbq42UJygxYliEaWXr6feJi3RRwPtdNCxyy+iJ8BxCkR+YjS8P1dNnKusMm
	 XIGgUT/JxMSrv1mhFKgeWseen0r5CXzqFLVMdFV1W0xGsl440n1zRX+o8q06pE/Ewk
	 sLSK2YMJtJHEQ06eIGaUU6ho27ZO9LmawgKMcgeVatx3Qv5JjEOf8qMVeRaE9VW7f+
	 bAlytOkcW6E30rUHLFao3iLYss6lgwuVdSGLrHKWHfDSd5B/2+kMnQGeKRZUhNteGA
	 AjeSoRE8FxPSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A14FD60D64;
	Thu, 24 Dec 2026 12:10:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E9413A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7066B4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cECzRmT-7qEW for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8210D4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=fIe6WiOi
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8210D4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so922671f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114220; x=1798719020;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cryzf8f/j3MANfGnSGWGXL1AMWU1VX5smd4K5Ykf+JI=;
 b=fIe6WiOiV5yta5Z4yZrbyCOzmzdE9E3uQ3Sc1LqUo6t+6MXbPFK5WK/aythGft6jhw
 QRvD9yXwvntzqQ96d1JeSd9cnzYedL1SRqder5FxOIgskAu5NgC5gNFoAzP1Z5JLVBDu
 Smx4u8W2ERM1uvqU4bphkJKWzdL9upt5pNCpTJxiuSm2EW05mdhcE/FYytFkjt+j3nv+
 S45Iiyu5668C9RQji6ZHpRWjqVNWpEAwA9nvXcN5n/P6HX751KVOKsPfAQD5qAtUkQAI
 TmYqOz4HWJU2c0EqqqTBGxU1KjJChKg9ut3/rkf4pw4Pj+1gCYyaJrQSqzV7RVwcZrSa
 8c6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114220; x=1798719020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cryzf8f/j3MANfGnSGWGXL1AMWU1VX5smd4K5Ykf+JI=;
 b=RMsTIKSSHXh9SZlCvmFh3MLjsz/TgEfVjc1In44LWR3I19EV3P7OYCfQLeNy8wuh5b
 uu6E7JwdNZp8TS3+PMJdjt7/whG+c0rGSFA8KFH0u8HICqqUEWazpdrMUvUBbeCm67e/
 MUQpm5mGJgSCdc969AQ3byT8zzt8KWodttteNItJdHVq4YQFDM5A6Gx5DHUtCfZXOnSG
 fZVfHXDi61ZhqvXqh52oSbJtnSQ9X7Q6oOpOyvlHgdD0FHHKUUtu0btC6W496Ic1eh0I
 fBIOHBzATfGimohegnRr4zqQBGNtuDoUstfCVOurnFDz5EVmF5lDUQIyta0kfLTyIucw
 jIxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGfnrE0u/QzxyphQ8kqhPTdMSkXZJDJSkX9n8d7UKQ+C3zNFc6xmf0z/yRYm8MTxmGAHCIwbq8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGzG10g5F+DGHNWlmy+D9JJWx0D3fgeT7/naxiAY0ZzI3M/5Qjx
 as1Q6Ed8eKhZUIfYi73egQzoLB5elcD8FDm8S/vAxb8u09MwHg5fUD0zD7IoSJDwAAc=
X-Gm-Gg: AZFdTZdh3GEwRG7A0x4vX6dCDkjrfKZUzv7e7fxZjq4VH2iLZGOOK/8g8uIchqjpjUd
 ogRLCszplunLudNJseCm6rofNO738eS72vkHofgrWskccdWTPzbpvuXNoZ7n5y8mkTmUeXjxftq
 efshX8/9mTfSiGz3Sa256cqWgThiy4vy9qZvnWqUpxvLtkqZkaOWGQYknwvT6Niacbt5A8sjvd6
 rxGJNSqa7RrQbzGzAklt/mY+Ku8p4vW1F089khBDNEz1Elci9iFH55T6Fz6CAmkdKtVY8jlneih
 llY83gLMgNLS68PFuLcFZ6QmQeSRd3b5w1ztX6YVpwIxYjVz91fUCucfKHwhR//rJEhHRxnBbsn
 ln2lnRQuFmfYXOUkIleS3x99FSzNac0p3PgwxY5Km8uOjN4jkYtEvY/hZ5h6rS7fMAM+wWuU3nA
 swodIzDxoWuPqgsIZs/+Oa+AZJAgaIPT7jnUniC3HGJgInFhlWBTzF+uv210TPT0V7ZUjKQed7o
 qUMmsHIOF10ML7UoSh25NjH23UgxBdURgJ3ZjkzTPa6iFhajEauXzSFcp2Xuv6u2s8jh/rYiBHl
 10THSDRKYOcfLvPZG0mdDfBlCxC/QaO2lxqGjwD2PM9ClZfy70IA/qTBE8VWcbgd2fr7fvSlyya
 TyfeyscUB8bQ96Zds4CQZKwN68RkQ8sQYNigVKxZGx2Vthc5hqu0TWwY31YpnwR7cv6vlOKg4gC
 X9GRx4JvEzvOigF7IcABghxo9EhtERlqX8h6SDwzR3kJtXScjt7KKCV6NY+MGF
X-Received: by 2002:a05:6000:2211:b0:4ef:e4fd:ad01 with SMTP id
 ffacd0b85a97d-4f00dee9f96mr14813570f8f.27.1798114220594; 
 Thu, 24 Dec 2026 04:10:20 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:20 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 10/13] spi: atmel-quadspi: add Microchip LAN969x support
Date: Thu, 24 Dec 2026 13:08:33 +0100
Message-ID: <20261224121002.254921-11-robert.marko@sartura.hr>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for Microchip LAN969x SoC-s.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Keep the unconditional clock header include. The LAN969x machine
  support provides an empty mach/clk.h.

Changes in v2:
- Follow the upstream Kconfig change that makes ATMEL_QSPI select
  SPI_MEM.

 drivers/spi/Kconfig         | 2 +-
 drivers/spi/atmel-quadspi.c | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 007ad5e7733..791c8c964ea 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -103,7 +103,7 @@ config ATH79_SPI
 
 config ATMEL_QSPI
 	bool "Atmel Quad SPI Controller"
-	depends on ARCH_AT91
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	select SPI_MEM
 	help
 	  Enable the Atmel Quad SPI controller in master mode. This driver
diff --git a/drivers/spi/atmel-quadspi.c b/drivers/spi/atmel-quadspi.c
index b2b96e1c4b9..62e6f1d9d4e 100644
--- a/drivers/spi/atmel-quadspi.c
+++ b/drivers/spi/atmel-quadspi.c
@@ -1311,6 +1311,11 @@ static const struct atmel_qspi_caps atmel_sama7g5_qspi_caps = {
 	.has_gclk = true,
 };
 
+static const struct atmel_qspi_caps microchip_lan9691_qspi_caps = {
+	.has_gclk = true,
+	.has_ricr = true,
+};
+
 static const struct udevice_id atmel_qspi_ids[] = {
 	{
 		.compatible = "atmel,sama5d2-qspi",
@@ -1328,6 +1333,10 @@ static const struct udevice_id atmel_qspi_ids[] = {
 		.compatible = "microchip,sama7g5-qspi",
 		.data = (ulong)&atmel_sama7g5_qspi_caps,
 	},
+	{
+		.compatible = "microchip,lan9691-qspi",
+		.data = (ulong)&microchip_lan9691_qspi_caps,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.56.1

