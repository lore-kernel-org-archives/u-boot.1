Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0EC606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 23:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NendikFM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvD6YXql
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 638D3605B1;
	Tue, 29 Dec 2026 23:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9eSKANpXfm5W; Tue, 29 Dec 2026 23:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF73F605D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798587593;
	b=MtrQetBZ86w2RHLy69qmOUYN3PiM/nQfxmuxU7v5MGrMefcGNQvy8tw+BgrD31T0Xy00
	 0lG1lMpWpGfNFabwQg48wi0QXtavauk4dggJODDQPVeUr4Av4gb3Y76Diw8XxqJNSzwip
	 yo6nNNPm+vVxm4LK58XN6xH5VZFY67mQtjQuhyU4RHLfEIfWquPbsbQcMn3+NTo5Aar5l
	 lAPXYllPaic6fSBGAcN1vlj8JfnB1C3ja3ZR5r6wDt5YKqXpvHqvtf54kkHb4m2dxER/S
	 r6aZWXRb7DIBe1ZpOPNSynic8GWAlQ22w4ChHkttc7vT+JaGJpVhUTJIVYRWCSAxkRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798587593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+EjIZBv8fyvHtORLda5SON1glglKnl8zhEk33gl2O9I=;
	b=DPnSN6erMgWn1fU113P6NptcMaJoYhPsGjK3vjaylC6RFhPzllmMJP/vxa3Q1DXYchud
	 h7HBuSeAzNgNz7SZaRTu47fM0Hb/p5Uf4Pn4uOR0QPi/PkVgn2EYFfIUnAWGprM4jlxMo
	 gwZ/sTLLY9hinmuPoQOx8x1+zy2/0Mg+0HXf5pwqlL8HDPSQ1PDI7w1+BXjb0VIeI2AMH
	 SqfVjOoE8ECmOpy7hG8pCSaLQPRBBPw/zktYteVcDlCnleevcwn9uKMXFrqmuf+J7fHgO
	 /0j/wuK+DxuJ0otNEgOya1hj1Xl8Nav1yrrcZP42LzSbw9ZMb1K0YZZwraniM9nQfPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798587593;
	bh=+EjIZBv8fyvHtORLda5SON1glglKnl8zhEk33gl2O9I=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NendikFMj9qQiZBxgsX/ChmQxwebW/rBscnmm4OIh3WigHeDrwulxVf13GfaI3M0L
	 /kmAONZ6AJfOHowukfitOdPzS8FGvxfIMKs1Z/SA8siC4SAHxqt5gGjLErvVEvmAT/
	 wXghOEsJcu+lDrx6ROD9YOCKH/3r78IcqFJKu9G9AXnDLKZXbg8Ans/0OLEy/xaCgj
	 VzSGRGWksqa4KlID9OCEaY2UlE1dhiucliZqJyEweS7m35fXoTmrV/JOXgmuS44i/t
	 ZKZqe/Wv/CtWnHviOiKBHeJ+1yBawTahW+AWzFDi2onG/oAJW0i1d8jjPHw/+ADUg4
	 /UwfVR+TY0wBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF73F605D2;
	Tue, 29 Dec 2026 23:39:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 57F7A1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 23:28:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49D3C401D8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 23:28:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bP7xtDFY12tQ for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 23:28:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4B1D540149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=iamtambaru@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=YvD6YXql
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B1D540149
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 23:28:57 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4f1506ad89cso2124731f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798586936; x=1799191736;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+EjIZBv8fyvHtORLda5SON1glglKnl8zhEk33gl2O9I=;
 b=YvD6YXqlzlKIa3+0LWduTJDcRZim2K/iEgklt4bAjms1H4bVUdqd853ujLWvBcD1BN
 qDumbLUhVtFdCjoUcQp8XZOI2AabG1kqE6MOftMcDaohBwQSfsHGklLmKqLplf/7xpt8
 WET/UnWAdrC5NmpRbKNcnt/hHZCf6ztzezpWauRm+xX9DXqNqzwLFV8GSbpVV+YWQ1eL
 q4vZQygMvrLAIdlbztfHyS8frwYIibIwTTXbhNIwkLYgzy5X1Q7TSLoPQcfKF0b8zygp
 k/9kpTDP285x8psLVsEW81OMBGRkS/83csf5vbQbikqBZTBSNBParq7SPAlKWWNPNKd5
 YNZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798586936; x=1799191736;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+EjIZBv8fyvHtORLda5SON1glglKnl8zhEk33gl2O9I=;
 b=P+TKJNpjgJFbpWC2WNPmlti/29ccMNj7i754LQdiVRvYUn3De6Y5FNAZGl5mKNDqtk
 O2cmBH82xhBAZXdzU8DzOdRhluwdaD/pNI+HraHkNX/GUzWQ6kTQK7p+th98MND1mepC
 fybMixXniZ1nedNuO12CG0L01XwTOMonfPWy4sh4xM5aWOmXeEv8HjT/Sc1mZPiBrBuV
 F0Kn6dfpl5jU/HBARSVo/x6lvoGDGqZ14bWlADzOxA6rJsw/bl158YavSDyrqRNkGq8D
 7DFwMPWK/Spom+BoJeknhj2AL/QjnuM3XidcW64HDIOJzVuSlq+PHTElgz8p/Ylh/Aki
 9IBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFx6WlLQdz1E5B9WznV1CivIm/6fFnLxywKelc9wS9UdI4XS5n6lAbVhV83uB50TZv8jht7bGE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGTcY9B5uGh/ifkv4aCOlempDhw7nRCpFyu1s3Q1JgBxznK/knv
 7Rhe1qEK1UIsZEr/4+xCAuBdHB2uvupzLNlztfo9n9BoUuhzPw7uno33
X-Gm-Gg: AZFdTZcGUaPVfkzXt3efss1ETUhiZG4ITzeJHUxslsvnfcFJ3r8f5A9QFXWnz/dpzE8
 0eqC6qwB/JIYXabUd0guXobY5BpAK1L5UTkrbOJxjvLjRtRiiwFLFuBIx7YdO1FG4t6j/GePf0W
 kzN/z1qBHNDwqVxiU1CbzCGRkp0mOWLLTsEJh+r8uHRg6g7AG8v31jL4lWzvKhigvn0GklYCVXY
 fy+bV9rrJLenSnAPX+04l3mV4DuTf5Ls45aRuQ938eTgZNsJy05NprCp/Gm3dQwIUzAJB2BZWJ/
 6rjD934VNkzjzOVQ1sdbsdfS+cHLe7swBOA4fYxOZu8U62F1FqrO6LClBfr8XHq+vp1ZI+yK28t
 kh62GLGoTpBlTOndUABGbsu88VwVPElv2X3cbnmhuAFubDhsHXGyKLl4965oR1Y0rxxCJDkdy1u
 5Per6wZ/SUPRQY3C7X7F47sZbaHv2S9lT91dQ1k6sa7ATvQR0o46meF6uNtnb5Gr70Uy+pRoQC6
 n1qnzG0dAlED01n2OuVjvugPWhG7/TA5IWhawozno2sHtXUb/GTU5F+zE6RhWpLSUgo3Tb7Q1kf
 6JhzEpvj7WMb2+NenP+1xnsBIURRFo9J
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id
 ffacd0b85a97d-4f154936057mr23734597f8f.37.1798586936085; 
 Tue, 29 Dec 2026 15:28:56 -0800 (PST)
Received: from [192.168.1.2] ([2a12:bec4:1bb0:b36::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm54076706f8f.26.2026.12.29.15.28.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:28:55 -0800 (PST)
From: Tamerlan Baziev <iamtambaru@gmail.com>
Date: Wed, 30 Dec 2026 02:28:42 +0300
Subject: [PATCH] mtd: nand: raw: zynq_nand: Avoid dereferencing
 uninitialized dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-fix-zynq-nand-uninit-dev-v1-1-7afd62322ec1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB3QFLX0KuIiJhOdLqaaGKmKd
 2+syw/e+w8I5JkCvLIDPK0c+CMJZZ6BGbUMhGyTQRWqLtWjQMdf3DeZUbRYjMLCC1pasXHPptL
 WVL0zkO6Tp7T9p9vudoj9m8xy9eA8f++gATd8AAAA
X-Change-ID: 20261230-fix-zynq-nand-uninit-dev-7f875adc5bfc
To: Michal Simek <michal.simek@amd.com>, 
 Ashok Reddy Soma <ashok.reddy.soma@amd.com>, 
 u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Tamerlan Baziev <iamtambaru@gmail.com>
X-Mailer: b4 0.15.2
X-Mailman-Approved-At: Tue, 29 Dec 2026 23:39:50 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uclass_get_device_by_driver() returns an error without setting *devp
when uclass_get() or device_probe() fails (it only writes *devp on
success in uclass_get_device_tail()). Because dev is uninitialized in
board_nand_init(), dereferencing dev->name when printing the error
message reads an uninitialized pointer and can crash instead of
reporting the failure.

Log the driver name directly instead of dereferencing dev->name.

Fixes: 45397a6ea385 ("zynq: mtd: nand: Move zynq nand driver to driver model")
Signed-off-by: Tamerlan Baziev <iamtambaru@gmail.com>
---
 drivers/mtd/nand/raw/zynq_nand.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/zynq_nand.c b/drivers/mtd/nand/raw/zynq_nand.c
index ca1aff25a52..a00188a3115 100644
--- a/drivers/mtd/nand/raw/zynq_nand.c
+++ b/drivers/mtd/nand/raw/zynq_nand.c
@@ -1297,5 +1297,5 @@ void board_nand_init(void)
 	ret = uclass_get_device_by_driver(UCLASS_MTD,
 					  DM_DRIVER_GET(zynq_nand), &dev);
 	if (ret && ret != -ENODEV)
-		pr_err("Failed to initialize %s. (error %d)\n", dev->name, ret);
+		pr_err("Failed to initialize zynq_nand. (error %d)\n", ret);
 }

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261230-fix-zynq-nand-uninit-dev-7f875adc5bfc

Best regards,
--  
Tamerlan Baziev <iamtambaru@gmail.com>

