Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B027C606A338
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ffzHZ6n9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auwfRSwF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 868AC40C25;
	Thu, 10 Dec 2026 22:37:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v8JmoDWWUF9A; Thu, 10 Dec 2026 22:37:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3F90440C75
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942226;
	b=BDw5qphX7nmhx97oXq+QZ9PI7Hl2o7JAvRBa0WjpAYtmhpToMDteaGFGFxWzoUsp7OjZ
	 KU3/BrwjgJiTocLf+qAkzMzx5oP09XpCoDX7iCqt59FShc84iA5fRqfuT3q/ODPsboppE
	 coJXZjrTOvKdH7SBfPUklEmf8NVRWShs1NpC5UliTiTE3Qngtwskp5IyfJ/3k6d+ArAkC
	 LA+eZahlqtKT6+KsZAZbqyOG4Tz6O1n4/hl0MwG+Ho0sRpm2I5iGDk9qmFYXcxCPv3JtY
	 e3yHEcLNGDkQKBb7pvf7MUprw+n3myIGthEq3xtBpxiCirQ1TLEX1ZnrKN7O4ui6xdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=wKtbIninv2cJiCW+HliRpAzvc3fbs6zVxbR0Bd2K7Aw=;
	b=WQ6IUZGSdl/0n2z1+fBECzat8BzHk8iim92DRznm4llUEFrGKKEstvc+yROMGM8goQrz
	 YAZDR1rZFpciFs9M3sILpLfgYLSEBQ0STBKLk89NQI37V56+KCMTVB1v+eM5fyOuGS5o2
	 9Yr2BxaVn9Bd7zbYCGM6UGl3A4N0b9SyWexeSN9Oejjui0cuifkHV7W5GOdq4E5NW45JR
	 AzvZY9aCspSAY8UuPmhu+Fuc12eiL8mPZ7s7W9ApbzIbwiMlQtLmjAaw71OJ0RXK5zp9e
	 7RIFrwcLs+44TLpwaNdGbazuHnmM5VImDflLUoasNxnyXF0WCWWL0j3MzXY4bcuRUOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auwfRSwF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942226;
	bh=wKtbIninv2cJiCW+HliRpAzvc3fbs6zVxbR0Bd2K7Aw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ffzHZ6n9HaJsUyLuzb0kJEZhAQRXE481jjSzl00abUeJSLv4bRJIkV1xs1K+8W2V6
	 ZW3HEhF3m4xBF0Suzd3ohivobBeG9hvSXtK14VgUtV0bzk7HXETO85ftftcBz+/xeJ
	 mW1YcKrH4rrGNLqnxHDpUANhJo+WX5b1KfOAYOmp3WhAfy4q4M+Byl5AfKGztceO+N
	 YqHJSU6BpCUeEzi1iGWcNlAQUuIKdEw46Ri8GA7h5VnUp037iGf3Fm8pirEbTRoDrb
	 XURg2SqBGXt0tqPxULbWafhuE63rIBeSks2o9eyYl5jqSJGRSuHcFUM4vdSwfwuRzT
	 vp8tGH2C9u/EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F90440C75;
	Thu, 10 Dec 2026 22:37:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F1D3364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8F1A540BD9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndHZP4QUFd2y for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A689E40BBE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=auwfRSwF
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A689E40BBE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:57 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so100270fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942216; x=1797547016;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wKtbIninv2cJiCW+HliRpAzvc3fbs6zVxbR0Bd2K7Aw=;
 b=auwfRSwFTjGVcvS0S6QiEV0JDF+BkKUqqIALzyT+kJYFBXS02gX8JNtGIDtWB2gXyn
 IXOKNcbQ2EQEIAnY03lm/7uhaxyfYvWrZ3yKyXRk+ab5We7PL5fttTIahGcfjBF1IquY
 EqDMg/WGNzPdEmOjM7yKrJSdzidioAQhgKowyOJerbgEVoQs0tsJ/RC7aLIhhc3TA6lM
 iYa0yO1FyVB7dD5t6UqSBpEGL6917S6hNhAVdY4L/UsAAnZAUI6bjwOcPX7HV/KqGeZQ
 eDWZpXSV7tYnGFx8vTjgcRirKn2tpJWEsngJ9QRZvuMko0FcR+EWWIfDuhfCLUXDJX1V
 lgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942216; x=1797547016;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wKtbIninv2cJiCW+HliRpAzvc3fbs6zVxbR0Bd2K7Aw=;
 b=0F4baDNXkyNT6SPO87to0wEL7RRJQJzWmHH3quNz82tInpaN7eaZUIZi/cHTFt2txs
 P8STPGr8zfPX75GJOgF9pT2dyqPuqtlhDVFyX2WVgkcNZDScxysdgX07TB434Ao6IBaX
 pXZZs10KPxdOkEi9UrhrVA4XWUQR+IhLlfPOkLomOBNC6n8aycXC/zoDyiOTdBMix/zn
 LKzcQ7owa4vd6Z/kW8VLhBfiaS4vkBF8iE88kzxT/zIo36nQfnoEmFR+nFxFiy3FawY0
 VMq7flX4YEWnnlKDzll8w1txEfTrIZLgrVnI+IovxmPAh5He9pY1QFytg5f9fX+Hfyvl
 mR/g==
X-Gm-Message-State: APuU4Z+M8/XFImMb0scgOaPPmXdMLrhVWISUjnZ580B5mBTGl9+77FUr
 uTb4LjnT2105pACaPI+XVsacQRYQX88iugITCY8iWdEOus+7QT7pLcaJ
X-Gm-Gg: AZFdTZeU8EL5bgpwEiNg5jPv0xO0BJE9pF/dWFyIxrdfHHDhQi8EbOlTFudjc4tRPjC
 QeJhMOlzuePjrZzw72KwiYvIrwtxqRkYEVlZn1AJHf6cx++lW0JvmQB/W9FhD5IORgB0C2GRaH/
 SuWeI9eVZOACdj4y3ivTQIX3hYV8RSTAY9xEjQpXYMkMY7atSV4H+hc03XW68b9HzDLsLAL1BRJ
 EKbtJhxUpZXbF4dtLN7hTr0VA6emzsJyxspGvkVUSovY3S4dO28Cagt5lCDNfI8NEvLHBmtiLIu
 Oa46Ph15F2bD1IFK2GD+IJoLFOEkO3w9Yawf2JJphYTWKyYLSfleNVEOZpVM6hW/5DsAomOq30g
 HQvvy++3Q9hU8bJlmndaggIRGG0UruHwov5ibejgahOganhJpIaBK+jHssPVba4qe2j19+1Wiji
 ojcS+Oub4nqaKnPH0DW9iwvMRJkfAlSbAzD7rA6XM1UsemOziC/NTOX7kxtrLWwuOugzMDYZBg6
 djMGjm/xRbBal/CG7KSqRm03UDDyIt0OWIuaJT416o88AEQ5HNX+geW+rLGZbbyMxWwn8zZtsQL
 oiKcLfpAF55XXJvuPruz5mQeG3pqA17hdj0ANvT1vqYlhG18Tr4lbo62JNeFCPYB6CjVTzbJC5k
 eRcNdn5IsYJkrzKvB+Dsthfbw4L9oydGCqmx+HQoJW77g8Qp0QD21CMSmGTZ6Lmv1n6t12oW6w6
 q+mbI9bgfaBT+1DkCamwCR6N+4A68pncvQCIgpM2U8TsQwYSuNxqaHr38+yoUJqg1C1pXDICkPq
 o9oghdC9DdBpy9rVW/wgXFbLw==
X-Received: by 2002:a05:6808:c136:b0:573:7a6b:f32c with SMTP id
 5614622812f47-57fc630fa1dmr1018470b6e.50.1796942216434; 
 Thu, 10 Dec 2026 14:36:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:05 -0700
Subject: [PATCH v2 6/9] nvmem: add node-based cell lookup helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-6-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

Some firmware-described consumers do not have a corresponding
driver-model device. They still need to resolve named NVMEM cells from
their own device-tree node.

Factor the existing index and name lookups through node-based
helpers, while retaining the device-based interfaces as wrappers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/misc/nvmem.c | 36 ++++++++++++++++++++++++------------
 include/nvmem.h      | 41 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+), 12 deletions(-)

diff --git a/drivers/misc/nvmem.c b/drivers/misc/nvmem.c
index 33e80858565..736b59bffec 100644
--- a/drivers/misc/nvmem.c
+++ b/drivers/misc/nvmem.c
@@ -95,8 +95,8 @@ static int nvmem_get_device(ofnode node, struct nvmem_cell *cell)
 	return -ENODEV;
 }
 
-int nvmem_cell_get_by_index(struct udevice *dev, int index,
-			    struct nvmem_cell *cell)
+int nvmem_cell_get_by_index_nodev(ofnode node, int index,
+				  struct nvmem_cell *cell)
 {
 	fdt_addr_t offset;
 	fdt_size_t size = FDT_SIZE_T_NONE;
@@ -104,10 +104,8 @@ int nvmem_cell_get_by_index(struct udevice *dev, int index,
 	struct ofnode_phandle_args args;
 	ofnode par;
 
-	dev_dbg(dev, "%s: index=%d\n", __func__, index);
-
-	ret = dev_read_phandle_with_args(dev, "nvmem-cells", NULL, 0, index,
-					 &args);
+	ret = ofnode_parse_phandle_with_args(node, "nvmem-cells", NULL, 0,
+					     index, &args);
 	if (ret)
 		return ret;
 
@@ -131,16 +129,30 @@ int nvmem_cell_get_by_index(struct udevice *dev, int index,
 	return 0;
 }
 
-int nvmem_cell_get_by_name(struct udevice *dev, const char *name,
-			   struct nvmem_cell *cell)
+int nvmem_cell_get_by_index(struct udevice *dev, int index,
+			    struct nvmem_cell *cell)
 {
-	int index;
+	dev_dbg(dev, "%s: index=%d\n", __func__, index);
 
-	dev_dbg(dev, "%s, name=%s\n", __func__, name);
+	return nvmem_cell_get_by_index_nodev(dev_ofnode(dev), index, cell);
+}
+
+int nvmem_cell_get_by_name_nodev(ofnode node, const char *name,
+				 struct nvmem_cell *cell)
+{
+	int index;
 
-	index = dev_read_stringlist_search(dev, "nvmem-cell-names", name);
+	index = ofnode_stringlist_search(node, "nvmem-cell-names", name);
 	if (index < 0)
 		return index;
 
-	return nvmem_cell_get_by_index(dev, index, cell);
+	return nvmem_cell_get_by_index_nodev(node, index, cell);
+}
+
+int nvmem_cell_get_by_name(struct udevice *dev, const char *name,
+			   struct nvmem_cell *cell)
+{
+	dev_dbg(dev, "%s, name=%s\n", __func__, name);
+
+	return nvmem_cell_get_by_name_nodev(dev_ofnode(dev), name, cell);
 }
diff --git a/include/nvmem.h b/include/nvmem.h
index e6a8a98828b..94205fc2763 100644
--- a/include/nvmem.h
+++ b/include/nvmem.h
@@ -6,6 +6,7 @@
 #ifndef NVMEM_H
 #define NVMEM_H
 
+#include <dm/ofnode.h>
 #include <linux/errno.h>
 
 /**
@@ -85,6 +86,20 @@ int nvmem_cell_write(struct nvmem_cell *cell, const void *buf, size_t size);
 int nvmem_cell_get_by_index(struct udevice *dev, int index,
 			    struct nvmem_cell *cell);
 
+/**
+ * nvmem_cell_get_by_index_nodev() - Get an NVMEM cell from an ofnode
+ * @node: Device-tree node that uses the NVMEM cell
+ * @index: Index of the cell in nvmem-cells
+ * @cell: Cell to initialize
+ *
+ * This is the node-based form of nvmem_cell_get_by_index(), for consumers
+ * which do not have a corresponding driver-model device.
+ *
+ * Return: 0 on success or a negative error code on failure
+ */
+int nvmem_cell_get_by_index_nodev(ofnode node, int index,
+				  struct nvmem_cell *cell);
+
 /**
  * nvmem_cell_get_by_name() - Get an nvmem cell from a given device and name
  * @dev: The device that uses the nvmem cell
@@ -106,6 +121,20 @@ int nvmem_cell_get_by_index(struct udevice *dev, int index,
 int nvmem_cell_get_by_name(struct udevice *dev, const char *name,
 			   struct nvmem_cell *cell);
 
+/**
+ * nvmem_cell_get_by_name_nodev() - Get a named NVMEM cell from an ofnode
+ * @node: Device-tree node that uses the NVMEM cell
+ * @name: Name in the nvmem-cell-names property
+ * @cell: Cell to initialize
+ *
+ * This is the node-based form of nvmem_cell_get_by_name(), for consumers
+ * which do not have a corresponding driver-model device.
+ *
+ * Return: 0 on success or a negative error code on failure
+ */
+int nvmem_cell_get_by_name_nodev(ofnode node, const char *name,
+				 struct nvmem_cell *cell);
+
 #else /* CONFIG_NVMEM */
 
 static inline int nvmem_cell_read(struct nvmem_cell *cell, void *buf, int size)
@@ -125,12 +154,24 @@ static inline int nvmem_cell_get_by_index(struct udevice *dev, int index,
 	return -ENOSYS;
 }
 
+static inline int nvmem_cell_get_by_index_nodev(ofnode node, int index,
+						struct nvmem_cell *cell)
+{
+	return -ENOSYS;
+}
+
 static inline int nvmem_cell_get_by_name(struct udevice *dev, const char *name,
 					 struct nvmem_cell *cell)
 {
 	return -ENOSYS;
 }
 
+static inline int nvmem_cell_get_by_name_nodev(ofnode node, const char *name,
+					       struct nvmem_cell *cell)
+{
+	return -ENOSYS;
+}
+
 #endif /* CONFIG_NVMEM */
 
 #endif /* NVMEM_H */

-- 
2.53.0

