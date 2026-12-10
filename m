Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE60606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E1HjiEWw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+FHMXg5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0ADDF40BD9;
	Thu, 10 Dec 2026 02:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HDz7WJn_KYmE; Thu, 10 Dec 2026 02:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4946D40B6A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868374;
	b=F44TseKV+rMyunzWGIWebpYyzLTw2V6oP5GG3khj4fJm8OeAmKLVtDv+a881eVHXC2iw
	 UAHlaLWecK/XQnH4px8gZ2xRPoxHfQIR2xPioCja71S65+l6VHVr+9apCsDHJSIokBW+0
	 WhQB5fH3WrcvFXvfCi9WMiwNaL+8y77yu+gMUfEDhLVxrhXC4z9zslEQHOxwRof3bScl/
	 aA4QfsQfF+9OT1T49DIi5qJPUth0NII+OxHAdj1EGx7DxWx8xKTviL2sqyBPRAoXi0ai0
	 xzDUJplQeUjFFtVV0dBheyg5XtMtMvMs7ynxqLmNWSPiOn6DH7VUdPGtihu/txn4Cvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ucaINW5F+HMz5FfcVWsr4l+/ucjGVWj8It4Lvelkmgo=;
	b=Qjx6BXhvO37UdzPkHXySouOKXg0JgzmCgQsZv9qKS5XIp6ce4/J0sAPOKXgn86Ml0DRY
	 5Dd9CeVsvfXqW8Q63xCMqyaPcgADV9eofeYNGvsiLzyToJlxW+dNBMZqwjJKw7m35z5P8
	 ETTFw/WkavrP/ynN9CfS3zItgSb34trJnj6HW5TNbmp1hI2errqOWQHnf6JZP3olWpUwf
	 Jm+DaSGoIEv9ZWPlsgaq4R9Yu6kX+ZPYDtyKVAUzHEI59gPM2yWeBq6zPDM0Ewvh4/CYu
	 ZrW8tq6uRgWrxCwD/IRsKqPfaEHdLsWsrL9OKV59NYhk3e3RZ1xV+djB3VIuLYh8hJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868374;
	bh=ucaINW5F+HMz5FfcVWsr4l+/ucjGVWj8It4Lvelkmgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E1HjiEWw2S6sOrY/YK9Zbehzt/SN4EJvmEsQfDvOTXQ2Ldr2jqYbohly1HBh9r9nZ
	 BwTA3sJER740Hp6htwc+sGbTL0lUtBaGIxt4pG1BWdtUgRb57hR3rjv1Q9Iq23LyYe
	 WDABAUFxnifoqPwkf+IYdeii7zGhfvWwWdC3+RVfMReIQtaeCBnkRMC1MQkMk40mxI
	 gVp9l959kz297RdQqvSoFdp23wcYX81P489YURhdx3SyuRtV+lmzbJbvEdr2+flggk
	 K8BiebGUwHwD15kNTXmdpAgH1DZSuiD9qFu4qvLE/geAvMDtqk/3kCaWOeweb3IeoS
	 oSd1laQT4enaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4946D40B6A;
	Thu, 10 Dec 2026 02:06:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 213CB317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0786A60F28
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YfowdeCkUftd for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:00:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F39360C01
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=q+FHMXg5
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1F39360C01
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:33 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so11478525e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796868032; x=1797472832;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ucaINW5F+HMz5FfcVWsr4l+/ucjGVWj8It4Lvelkmgo=;
 b=q+FHMXg5TnmNzn+Z+jGGfXIrPZEftOI0SNLi+oEDnjwwQso1IPECXu+vOJZvWwc3wh
 ffQ2Rz4R/IlftSKYi8jrfGpqBYSlMDT4mEQhw3E2Xq0bkzmGgnQ7xubAg3gUwHXtoSLo
 hK9BbEl7hRbQjMdkGTp2t//stU1N9rcyswdbWLfcJFKtWDJJ6muHZYNzIDyI3hj0kIAG
 kQuX0GMhqJ4m/fUM8dBcxUHttZtgNv90E7KzUbfQs3K0lGI1Nzj6fFhvqVUfDkNzSzBe
 tzuV60K510mm9j5BqKwUMBomAvBvLgjiZrMUaHRuzt4uMv6KBOJaJb9BDswiO0bXT/FH
 q2PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868032; x=1797472832;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ucaINW5F+HMz5FfcVWsr4l+/ucjGVWj8It4Lvelkmgo=;
 b=2GLjO5cpbl0Tm3XZTOaBhNssDLRoZA7S9AOfV7z9affHN3kHy32Dpzb9HwShAJU0gl
 jLpsx50ZxPO52hDQtQp00R7jAGQtl20GY39Vms/uM2zLNYps6cYfWDo0AzfbPpcf2Has
 YIsV9BZVuW1j+c/Atyj/f89aNnrtAtuijT12XH0uFf79ALdKs9u1c+QzwIbF4Kbcbvsa
 bcz3UPxIN9tabM+oxrHNkLtXypYEfK15b3zoBaToDXDPDTWeLzY46B2NUe+uE0zJgSlZ
 5rVU6/1E5VNhCMQ0ASmP9WsjJLsizqXucVPIGZiTqwbdhh4uN8NY9aIoOxa+aMQDY9OO
 uHVA==
X-Forwarded-Encrypted: i=1;
 AL+hErERN+eoGKB1in3Q3KIc82ZRygZ+TQgW7RClWswsHVwptiUlm6RbyrMJc4H7q7GidE+K3CPmDpE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+eP1v8ke4RHeTcaJoJlpUIugIlRi/i/QaMKfA5QfKVmSq6STfI
 fpeFft0eZGBRhUTj3b4c5z4atu9nf0adKdT6VK/m547fpm6dcL+/1aopSds1R1GOCfdxBI/P
X-Gm-Gg: AZFdTZdja1VMdhHwYH8fkyGwYDguIR4uN58gRARCV/eGpSOeQDJXHB5aIoVCbGGquog
 I3oRFwf5iEVMUjJDgipnLvvP/TvYvQJlfpdRMdo2ir/N/jWFvYYwUzKizRVxca05PRB7NtIxyYu
 X0yQ0Me2KaaRzaXZnFxF7ep0ulkoZD1YkghaApeijLLNU+KuZZ61WU210xKgem35BH2NSoeV0O9
 66G0ifh0pW4vG883j68DwjKbA0qt8Av8+n3JXlNNcFYCI5v/qWPInL+GxQM2WIKr15d6JpYWB9k
 89Wi+Vnj5R0jeBLArcrO6/3P27xo2hog35qvL1j3lMVVNhlFXj3ZY2DEXBNkOJKB8sLWPnTzUy9
 VvGStw/adKqIzRVcuhakvKBLFP4Drc7vwd/Pfvya9gccSs3toWoT6Yu6il6l1thHCRYBCCPqF99
 rheJTkqhNZlp0undEIQZjHgIKuGciRuvkPxlX1nmb57iNhw1/LaU5uT1KJ4gx8beHbuX8BWa+bW
 qs4DkFfujv0CNhKvspsKW/xql7b8/os3sAloVHieQeMd0chQTPHT8vJsDiF38ye91R4aXlX755W
 Nwwvilbw4wlBJqg6Js9WsGV/+cQYQ6RQ4PHQH8KDdHl/ZyXREeJf8w==
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id
 5b1f17b1804b1-4bc0ed2dfffmr89125435e9.24.1796868032057; 
 Wed, 09 Dec 2026 18:00:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167be0598sm3994172f8f.3.2026.12.09.18.00.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:00:30 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH 2/3] rockchip: rk3128: Bind GRF child nodes
Date: Thu, 10 Dec 2026 02:00:08 +0000
Message-ID: <20261210020009.323501-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210020009.323501-1-pmazzini@gmail.com>
References: <20261210020009.323501-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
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

The USB2 PHY is a child node of the GRF. Scan the GRF children so that
it gets bound, as on other Rockchip SoCs.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/mach-rockchip/rk3128/syscon_rk3128.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-rockchip/rk3128/syscon_rk3128.c b/arch/arm/mach-rockchip/rk3128/syscon_rk3128.c
index f81c57a48be..4c727eff140 100644
--- a/arch/arm/mach-rockchip/rk3128/syscon_rk3128.c
+++ b/arch/arm/mach-rockchip/rk3128/syscon_rk3128.c
@@ -16,4 +16,5 @@ U_BOOT_DRIVER(syscon_rk3128) = {
 	.name = "rk3128_syscon",
 	.id = UCLASS_SYSCON,
 	.of_match = rk3128_syscon_ids,
+	.bind = dm_scan_fdt_dev,
 };
-- 
2.53.1

