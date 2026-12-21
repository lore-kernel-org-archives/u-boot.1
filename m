Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D9E606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q0stmtOw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOas+opr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 018FB6068F;
	Mon, 21 Dec 2026 10:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WIk1To8G8Wjw; Mon, 21 Dec 2026 10:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8EB2460685
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847290;
	b=FhkXm7oE1eyhEHPCiLD4A0kz1iCDBDtCiuy19m6y2SEmZfUrF+/1WPyZLC7ALgMYZM5p
	 PBpt03Sr3u5e5y4XzLypkQGuxGGdyH7a8Vg8rLRcOkZUmoUNK3g568lzh9NjU7JR9Hs6V
	 /gmIiXHyCawgbFqFo+YDr8j+1HvDTOWhHcWF7sO66SMyGdaJDT6yOVwfgLAsQQ/XaPeEq
	 B9NRtG2NWX0T4OM3uGG8R2f6ew0408wlqECl1kVCB74ZHBEm9ZuPBJzWFwMhYBcGvy9Is
	 t9GqLLJdFrpH3/6Yv/WQa0GFIhoXN0574wvsAaj4TzeuRQjA3qIAe4MV2wNqJJKRAvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
	b=cng/UslFScZuRUiwBDNCYppLnJ4a2aYdsGaAT/oKfLLwiXpsU9N72PzMyWt7Y9AC+dmT
	 PRqukrkRz5DXgM68PYuGokdiShFGY8YiZ10TKV/guBWJTFoto9s8W884oCXs1vJb2wC/Q
	 f9aYatZ9d+MWGvR6Sm9TE/jWNqp9VAbb0+MYMpgciIY/+/8sCu6QJnwKTOAB2Me+x0fEO
	 fpGFHgmhaND7ZHNZWdH3KuPYWYF13muKQvGj5ewYgmiuN5uUVCUykP+BOn2plupkzZIa4
	 vP2hjQWbY7G6Mg+kiASPj+Fm/5S3iH+oELjWo5VKMgbJEz/I+55n37bFBuivoeBbIjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847290;
	bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q0stmtOw/HI4IF4aawt/2cBTJ/nGsTjsJKGSsFYCHBt+p4w88zPtRBg4AJ82dHvzz
	 B/DU/MvcxeJyz7wkoTR7bn89P+KT7+po6BNR7Tygy/xH3yZTrFEmbSgpBdGragnaqi
	 SuDJRGv5gasfJGDaxxtWb6kwhH2Rri6POgotXQ/wkI833TVA9k9lJiTgs9r9jtJcez
	 +Oqb2mvwzuks8bCahEg6g9DOkTZzUcW/lPlQHeKml0xE5jHS+gO590c5mAf2M5Ngbr
	 xooNjtR8+kq8RdJqQAuv4n//oFDJeNMnT9UBIIVzF7Tzy/5AINS3LbiJUXvQ/z5nbB
	 czRh4BrEDaNpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EB2460685;
	Mon, 21 Dec 2026 10:01:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D21DE2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CFAB880CF2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LA9GeUYHZm18 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF72B80CEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TOas+opr
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF72B80CEC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:47 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso10305815e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841785; x=1798446585;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
 b=TOas+opr2aw0oi24BNXYFN59ySVxM7IwtuKgy3LC8Gqo/hp5m1Yzw5i00x3ejYkD/Z
 5Ag/5uaFIewu5YesKO1MuDNjmMoYgnzvr/eMC8aAFRrD6T1Ycn3HeWOdK2qVcfUApEP+
 7TbPQxH4S/iNaCMJuckK0NgzTVriSOvgzKyfL8lJVfYfhn6XDmP5oyTgeXhb3Z998nkl
 t1G/+tYcfsDXwCxQV/PhYOKYYJek+9gZpW4V3n26ViX5RIUPJA6gQST8KhmQ72e5B1qC
 mABv5N5JWd/sQqokcHH1z/Y984bShCcxAirW2+7Nt2EFrEJEZ+SoAIP0dhtOYQm6eDFY
 8sRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841785; x=1798446585;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
 b=cZ+x4m+Ow+dJfgJgrcWErVCAL5uS3gC0T9VybFt5o+pg3ekKpKDBssQRtswm2KYdr2
 6rK1hGsB1m/oMC2SrZxH2QTqDgDwcYVaaF+zHV7cbaaUielITXa9sjw/trsjKHlKymvs
 YwXPvnJHWfqd+iZOjgLhHdeUdFBXFI7zEzrXGg9YGA1iYxAlTFblkFvVRHLFAxxUdvNI
 NGVrLEsgoGUoH0gnkQ/wO25XXKSdsR+j+MtqdOHQQJ1bYXeN9O8+DjByszi+Bu9CkdBn
 0eebAj5ss6Vf9/ShDoiGYKjDa49hnY0ymUOZy5Pn7tNG+2IcFQoN5P8If5c1YKEcupuL
 F0Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErGaZBPKD2W1wj0YxH5c115wT9sZ6+P6G0nHZlU1+pZR48ZXbhHB/J6+wx6s46PMHjYlzYFLohU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGhJ8DohDFAdN5DxJFhL/XerntYT6PED0sC3cJVN/QFzCo/YhTf
 XTF1Sr10LJBtmAVFeYO9AGZvGndUfMuxhD5XKEgl+yNoaVZ0nscFs4wX
X-Gm-Gg: AZFdTZdNddH2pMDEuJdUkBVCNUzbdy2QhAovo+Ptn3CX+BU0mR6iiBU7CPY05jMuWte
 Y8gLbPFgvlDC8gpO94W91XyA9sZ44QHx4H18Fd8jkicE6CE2f5slzPtfa7C+UN/VMVOAUasXxti
 KAgjomSVbzaABmwMAt3Nw7YyDqoy/KwJ0mMAYsNB6OhuScOoTyiGUwA1NgPxgAHjAWUYBHYrAd5
 mnQ+0quDL+/GsETgWgBXIb+pRql1jOnorsdGjbqbQFjMEpqK14J4K137A9ZuNINqix+psAx/Zyx
 nusFmCXyMjWKtAXDnemdYvRwzKQB3zXnoobBpv8LZgl+9ZnpI8X9AbcruDWofigBuv/Ld+xOMkK
 rZHKDaD8LqWnSE3PKVJkgwYVrCodvCopNezeP+2e5YA5+Ld+fv/4HvDRCKq6Rkuz3ttnqsqPyrw
 kQGEEPfDiB0ZsqmiW6z2YJBTDkF/+S6C5g0DtU74Yj5no/XESjfT19BecQ0hT4d8+J0k49rdAM7
 HjPq3uAx0oAr3o1//solOzGqHwLY+3bNgw1UqrDJJracTThG4y9UJJ+fMANvxsa8pOJ2saUx/+I
 USnV27jXCCEwLEA8IKjBcjaT4SPgkKbCHiKZciOyxTttFtWPM3TcsXyJQsHWy/AFfwcEnUl3q7j
 xKGLV7wzuG7juXv3kDnZ6+kzWf/tpiKxx/pH+MwjuZLzltKskN53vmJ9IACt6LMzWG4NJdWRuHa
 U4ZQ==
X-Received: by 2002:a05:600c:3b8c:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bdb2556b2dmr99860085e9.13.1797841785196; 
 Mon, 21 Dec 2026 00:29:45 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:44 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v14 04/10] misc: fw_loader: implement generic
 get_fw_loader_from_node()
Date: Mon, 21 Dec 2026 09:29:13 +0100
Message-ID: <20261221082921.77478-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221082921.77478-1-ansuelsmth@gmail.com>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a generic function to get a FW loader dev from a node.

There is currently only get_fs_loader() but that is limited to chosen
node and is limited only to FS loader.

Introduce get_fw_loader_from_node() that will parse the
"firmware-loader" from a specified node and will search and probe a
matching FW loader device, if found.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/misc/fw_loader/fw_loader-uclass.c | 24 +++++++++++++++++++++++
 include/fw_loader.h                       | 14 +++++++++++++
 2 files changed, 38 insertions(+)

diff --git a/drivers/misc/fw_loader/fw_loader-uclass.c b/drivers/misc/fw_loader/fw_loader-uclass.c
index fe4933e07700..a6097e2851bc 100644
--- a/drivers/misc/fw_loader/fw_loader-uclass.c
+++ b/drivers/misc/fw_loader/fw_loader-uclass.c
@@ -7,6 +7,8 @@
 #include <blk.h>
 #include <dm.h>
 #include <dm/device.h>
+#include <dm/device-internal.h>
+#include <dm/uclass.h>
 #include <env.h>
 #include <errno.h>
 #include <fw_loader.h>
@@ -135,6 +137,28 @@ UCLASS_DRIVER(fw_loader) = {
 	.per_device_auto = sizeof(struct firmware),
 };
 
+int get_fw_loader_from_node(ofnode node, struct udevice **dev)
+{
+	struct udevice *fw_dev;
+	int ret;
+
+	node = ofnode_parse_phandle(node, "firmware-loader", 0);
+	if (!ofnode_valid(node))
+		return -ENODEV;
+
+	ret = uclass_get_device_by_ofnode(UCLASS_FIRMWARE_LOADER,
+					  node, &fw_dev);
+	if (ret)
+		return ret;
+
+	ret = device_probe(fw_dev);
+	if (ret)
+		return ret;
+
+	*dev = fw_dev;
+	return 0;
+}
+
 /**
  * _request_firmware_prepare - Prepare firmware struct.
  *
diff --git a/include/fw_loader.h b/include/fw_loader.h
index 56f5e3be6195..99c47380a172 100644
--- a/include/fw_loader.h
+++ b/include/fw_loader.h
@@ -6,8 +6,22 @@
 #ifndef _FW_LOADER_H_
 #define _FW_LOADER_H_
 
+#include <dm/ofnode_decl.h>
+
 struct udevice;
 
+/**
+ * get_fw_loader_from_node - Get FW loader dev from @node.
+ *
+ * @node: ofnode where "firmware-loader" phandle is stored.
+ * @dev: pointer where to store the FW loader dev.
+ *
+ * Search and probe a matching FW loader device, if found.
+ *
+ * Return: Negative value if fail, 0 for successful.
+ */
+int get_fw_loader_from_node(ofnode node, struct udevice **dev);
+
 /**
  * request_firmware_into_buf - Load firmware into a previously allocated buffer.
  * @dev: An instance of a driver.
-- 
2.55.0

