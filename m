Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383FA606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C/8aQLpz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPmhTRg2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 141A7805E1;
	Fri,  1 Jan 2027 01:46:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b8nm8LYf37pC; Fri,  1 Jan 2027 01:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6DAAE806D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768001;
	b=g3wcYJZhHBUGLI1SOU1ogERz+XN+H4ucPCGhq3ocKkFrOFo74at9PA5Aid4f7PWQHTv+
	 FKiQ1CYxAcZIShwH8O1PelN/fJBC3heMlrJ0jwEA1PddT8hHDQBtqcGoEFpziOtpnp4wq
	 Q9Suvavc0unsMjyOn8jpd7PV0TYYVMdgqBULcnh+GRiExyllmCRrQlIDJVtFVzqC6zTBH
	 SlXp5jNMDnr13niz8/Xtbg5yh4RwuHuJyoDVYoBvzOH5pA65HK04s+YnjEv3HL5LFsOwd
	 0QOCfx+0yMaIOq87DNCGWf/l0pjayDNidMcqtYtUppCrNnqUgBjogU69sSIFH6orXQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mezsXO5Krs8Tp6wH940N6arb+cXyXMWUGen+DyE5YYo=;
	b=RBO3quu4ieDFfdAGDg7QQCKa53xGImzQtfRty6JnCBSIeel/HIrFH9zezaEtOF+Izp2u
	 Da18TwbD4OqjdVdgBfJsGAf3UDy0pLNFGajdRwACN644r2t+8KxoFRA+dThwpOY52hl2U
	 mDI6Aq41mQykSRrqT6kVx8mAQkKoe2ttGmI98a1gOFSQg/MuBoPobbeB1m5TFJVuh7MVw
	 4uR7STY3UU8PeK1CXOwRtmqGA9z7M+wbZ+VS/rvwhN0kZeEqdgkiWqT1fo2KPoljFBJ1R
	 Y1J+v2BTKH+02xnIn0eUX/M6PHnqENi3itlxLwssKgDbw3MdLOVNeMIaC+dJoQeZlpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768001;
	bh=mezsXO5Krs8Tp6wH940N6arb+cXyXMWUGen+DyE5YYo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=C/8aQLpz9hmJ4IrE/1Nw6+908vpCH6M85ng3XeQEURRERjlBjq+/BcVOFOO6BNxT1
	 Mn0U0z45wSuOm5Cck3kIX9DGToPjSfIMG8mBTnnmLoEkMgbAJNsqrYSuOI5b7luqDs
	 yIhI9aHbq58FAz+9zYswrV9sl1vhXg62T3J3qxsKWC2lHkEept+yet/rKBNLcdIP5G
	 74/BzKcb1CRNCQoc9eLWr+wYzTqf15eky7sIBuHGP2M1cB9rRpg67q1GM84pswajta
	 sCt8z7t+TSEbWoiq6WNWQVrqAeLeFCNCpw/GSVMlj55yzGCG+TMF2c8DkPwz3ssXvb
	 ysexQxRIfHsqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DAAE806D3;
	Fri,  1 Jan 2027 01:46:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EE5A2DC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 22:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0062B40467
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 22:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QAKX8tmXJnal for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 22:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4E0E7404E0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::833"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::833; helo=mail-qt1-x833.google.com;
 envelope-from=paul.andre.panon@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jPmhTRg2
Received: from mail-qt1-x833.google.com (mail-qt1-x833.google.com
 [IPv6:2607:f8b0:4864:20::833])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E0E7404E0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 22:20:06 +0000 (UTC)
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-56036ab118dso111500231cf.0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798755605; x=1799360405;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mezsXO5Krs8Tp6wH940N6arb+cXyXMWUGen+DyE5YYo=;
 b=jPmhTRg2ZrF/Nu4L+pJoWQVEFBOeLhmgLVW2fouT/zYDsmo+sAwc+1887S56VAxIZL
 IxPVbb68In92rKFqtmzEL9xIUv0W4aPIqE9HagoQr1vumT5krZt2nxP1WB3QqM8HoAY+
 A/6Aqo+8AlqL9/DOl+0rjrdAUkzO+D23CzdRLxmS0KLfQowOiYHugDsG+5gNUdm1C5d+
 A5UI+BnW/L0ldfA/D8AIC2TgPcf0sCHa5FgQFEuXvjmqdRl3m/ciLyVCevdHvG594f9Y
 5iHDhIsege0YP2ds0fKcsU6+2gDB9faCQCzXWIOPs4MwI6aKhW7VkvpgCmAXQOOq2sQo
 4Trw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798755605; x=1799360405;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mezsXO5Krs8Tp6wH940N6arb+cXyXMWUGen+DyE5YYo=;
 b=xk+qa9DBRbFmdMh7PyzTUKb6Ybw1Ut4nai9gJ74TJLu9jE9pM/JVz6iVGlc9I8FeAr
 xuaYrzKa1qjbj6WwtGewarPGUJcqeCOPb9S/PVIfyFln6U9wUsqb3ULd+cBgb7155xQM
 X3fmgMFo5b5JOt9os9Eis6UXo3UFuofdQOZ/+3vGOvKx23uNBuNOp/bQGFT7L0QeT9vf
 M3qY+9uwyv1LUxqc7vFhc8D5Siy9EkWTsah2jokYDKdmP/3pAa9qZLpHYWQI4+8/o5Vl
 +sRI/1VleMAsfxuWCxaRhOnDYyMv1E87CJ9DrjOATDdLy00ORiJJTs4HmwQw4+JxQGVg
 xgnw==
X-Gm-Message-State: AB4q+uEk5dx7DPJLybW3bPRYL75PVmpe4Cas0T2Yk78Grs+ajVEEdJC8
 UgTzxgiBtDvCAPxY+g/5WIs6e98aADQ9b1W5Jbv8bbxpncc3Kl6Ywx/lWHas5UY6mUY=
X-Gm-Gg: AZFdTZdSAlpv9+t9/WIpcRX455KtQezQA3Pp579GnL5tq4zK0a2Luls3Ljhu1FNP4dh
 qYnsMvE/147fLdW6drJ7k665JU03moUtQaWEt3mYvj9x75tyXvSrc4za8HDemnoiZ8xmphjTYvr
 bG0PutXCHXI+NngwQynDBwaB8D1ojew7Xhoy6CPqrhMoPcrM91Z+r2J+lrvyQwlSbJ2OIrZWnjQ
 p3tkiurUdlhzHUqxSE6b+4e7ufAHT/AYClVpVbKEWwK2qTn8I6STGGSVacvzfAa7vsHhl8rD0dA
 AN4qjE0LKmZCD1Ordv7SFcZKHbS8BXYI/6wsQ/wr6y9ZjIURSVx2o7sJBItU47yNsltbR2/B3ko
 ALjnG+WKx6gMMUeh4MkTa7Dlxa3PRBTroRqp85jK+C50Sa9xvy0r7i1yKp8nujPctk8PxaKrPaH
 RFqYOoj664CYgd1O++zceJLyNyAME8HKwu4n6Cptd8dpAjYUTRq6gC1T2MFmWQkzHT9lw8ZRnpO
 vqcryZAaEwE+MsXCjqPYGvlpKODOQ+Xb5ljBuyaKOPVT0510apbVtMXZx3H4rbcWHLihWXRL7sU
 CIXdhm7a5c7A6DU35AC8IBw1ePysMcqZYe3AuYCz7MaMJOwrKTJhXqHFGZCh+f3BUX7zn/hBraf
 fVIWiOCqDl7FtTbLf4YrfSUeORgU=
X-Received: by 2002:a05:622a:5c10:b0:560:2700:e181 with SMTP id
 d75a77b69052e-5608c9a029cmr484085471cf.24.1798755605523; 
 Thu, 31 Dec 2026 14:20:05 -0800 (PST)
Received: from whiteygu.panon.ca (67-225-93-68.sktn.hsdb.sasknet.sk.ca.
 [67.225.93.68]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a6824a1sm296135241cf.23.2026.12.31.14.20.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 14:20:04 -0800 (PST)
From: Paul-Andre Panon <paul.andre.panon@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Paul-Andre Panon <paul.andre.panon@gmail.com>
Subject: [PATCH] console: fix NULL write with CONSOLE_MUX and no
 SYS_CONSOLE_IS_IN_ENV
Date: Thu, 31 Dec 2026 16:18:29 -0600
Message-ID: <20261231221938.134984-1-paul.andre.panon@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In this configuration console_init_r() reaches console_devices_set()
before console_devices[file] has been allocated, as only iomux_doenv()
allocates it. The device pointer is then written through NULL, and all
three console files share that slot until their variables are set.

Allocate the array before using it.

Seen on a NanoPi R6S (RK3588S), where the board fell back to booting from the stock firmware on eMMC
instead of finishing the RAM-loaded U-Boot.

Signed-off-by: Paul-Andre Panon <paul.andre.panon@gmail.com>
---
 common/console.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/common/console.c b/common/console.c
index 54d1249422d..0f289a2dff1 100644
--- a/common/console.c
+++ b/common/console.c
@@ -248,6 +248,12 @@ int cd_count[MAX_FILES];
 
 static void console_devices_set(int file, struct stdio_dev *dev)
 {
+	/* not allocated yet unless iomux_doenv() has run for this file */
+	if (!console_devices[file])
+		console_devices[file] = calloc(1, sizeof(*console_devices[file]));
+	if (!console_devices[file])
+		return;
+
 	console_devices[file][0] = dev;
 	cd_count[file] = 1;
 }
-- 
2.43.0

