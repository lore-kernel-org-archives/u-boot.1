Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA96606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dTkgBS5N;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rb76K2ix
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB98282293;
	Wed, 16 Dec 2026 11:33:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W6wG3QN4R2Ev; Wed, 16 Dec 2026 11:33:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 873748223E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420805;
	b=ixpACV6gPpN2sEffZq3n+cvW22f3OgDHt1bGwO1uMxwapvmxYLigan7SrCks6WMzA0la
	 wO/XBh74SeYpCEQPD6fDQhlGP+0zC2ZhH2J+7gwQrQUI6Kv9c0kYWCJI7kynI/HqJ05fr
	 sntakxAMtZxWml3uUMUstDUEZqLFErnNhdxnx8ukSj0XXkxnPds5LrbQdpE/nQk9ZapKU
	 oaIgc0VQn6a3szwNtOHM/4xK1YFntzF8dKBw5uKls0oDc+tqb6JJ5FCFPrDbB9R1qbYRQ
	 tKLLrh71v0HJqc1WJC/U3mtS/T4CJqu11eWB8pYoEYlLJv7b+WIHVa0gP+KD0uSuJrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o69HOQp2TmgvhWhgVf/dxNtrAO9ZPA0YBmWF2jgX0I4=;
	b=nRTZrN1NPfgF8e8h2ju0V4fRX/S0xXlFvr4P9cmo0iJiXpaw8ElE1oHIHZHZfQ/tnOY6
	 65vbOjsX5jDbBhCiZX7+lIjcbKVzAJmQjGQrt191r10QTxsfvKJQGdK9vt27tG/VHv5II
	 Cd5u6I9tJG/TJaB+wJ/bbl1l77EHbzXHG715VFtvc1BFl5A5r800iLIZgszrtl+1iA0Ls
	 i9Wk43lOPoNj/OLQk6CJse9RpFU7J2HayIBoicjIyHvGnwb3aPSk35se/hLo42clZImCo
	 9N/8S8zoFpsXCDRw5FjLIwfWm1icsg55PgKQgrlAPBalRSl45QY+RqiQPwUFMOCnHYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420805;
	bh=o69HOQp2TmgvhWhgVf/dxNtrAO9ZPA0YBmWF2jgX0I4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dTkgBS5NIFJSjDDxiaoeTJBNkoq7KoiHb/xjKfGfVBxc+D2JgD40VfO2FztDRJBOT
	 +4puxYK2qP0MaxbF6IDr/TAx1tu8npyEJoRa8Oafgw0Ed/Ec0z1jo/udmxb+EqH/LP
	 CA0/Wd1DEpz6cUKi2xzVdTJ1l5yF+IwmKu/KzLAp+Kd/ZUBSifMnieVS5fbnn42xF4
	 q0qc9RaBO2OmgV1Zmg0pYOFyvThbNd0fy7xolGjoNbfPRQgK/xosDH4p1/DKua3Pfn
	 Q9vU2tEARd+cvqTuVXnhRFRNGDuuUrTJF7sJrPrb0Wvn5q+PmDf/sripH3GZk/DV85
	 BIm4rkmXCI0yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 873748223E;
	Wed, 16 Dec 2026 11:33:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D2AC1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 63BFA60DE0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m29VL7eyUhgH for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 678E060E53
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=rb76K2ix
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 678E060E53
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6bb20f5e97aso229125a12.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415210; x=1798020010;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o69HOQp2TmgvhWhgVf/dxNtrAO9ZPA0YBmWF2jgX0I4=;
 b=rb76K2ix6vB1qPuTYEN//OC5nqNgfgXHf+nDXD5yEAf/RQ3VNbwtPltqS5+qWICviG
 KVr7gsQPkmoDxMwiGMRmTKgMskEd8rI67g1vDcrZ7KMiCGuYzn3p/oTmQdge9GMyis1x
 PEX3uwi5/+3J1VvJXt0CZUn3g7YBWZvPeMybHZA8j5Q3/3zXmCh8b/583vXfz87U02Ek
 6aYDdnUcRToGyjjp5rbd1jyBZ50DVVnfLLuvFOqsxGJLbnLteYIqdqhf/f1X/wfvEmVT
 eVmRef1wo+oDE87jXXZub4ANutfAeEgDnMXqQrllJxkDw3+O5G031qtImEYdJHuEfoWW
 4vQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415210; x=1798020010;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o69HOQp2TmgvhWhgVf/dxNtrAO9ZPA0YBmWF2jgX0I4=;
 b=mxlPL3Lt8wNp8twzq3D/wHWonC0oQKxaK5L1n/IGnjBGp6owR1n0+kRmjWoUWSlXF9
 aFBnP/Km4vptjfC2mMftYg8TWR/7u+NrKI7wXbBlyW7OoUSfi77sHEifLPlPYnJ8PDyd
 sg9eJ3KGWyqE9jha+XLAB8n2nnXUMlc8/no5VvIIgd85GQLj9cjWMcmOqF3q6kk1D4xG
 z8YJ+IjBYE2Nr7mJjCg0Kl81jUuhnPgTS3zy67wpkFr1MQwnGfwRFIicHo5YthhY1jiB
 +Si8+XjAKP0aH8oDIZcfeebC8bQ9am6aqGYcaxtMEdF1zs5eGnyd5AGrzcycQ51uw++K
 FlVw==
X-Gm-Message-State: AB4q+uF1GSIjv/w6ZaQWjAFbf18MmZfn8tXYJyVD2zHKIpzBJRhVx3GJ
 b8nvJjoeubh0N3R7V3PPV3Qz/fP9fbjKVPSXxaD5i7sUE1/MYOKutzHwASfwAZhzXTyV28825g0
 w83Ns
X-Gm-Gg: AZFdTZdCtBsCpU2oBnHbnQCA8Rix/kNdEXkVylaKOBQgFgA/nc8wNOX3NBfAoZXxkf5
 QyEz0lKSPRs8KoikFDG/wKznee0I+90zf0MVzyRHBtPr2N/0EoWufgpyN1crfk4SBr+shU8jpwn
 +dBTjCUwTM/Cw+J5tgWmfO99n3Ge9pBL8DZTbQd82LMTXWBL/ftgHTSm9RrBo14caqlOEg8Auyl
 wJbCfnQ88IGpphVz53O/gWxxnMIq1QD2o7W0C4uKSLIc8QuUEXLeZZB3rJ94K0QCy6+/vA4MZd5
 L0EHyMNBg3CHvRyUiaO9JqmYdqbWDHUzup5zLqR1XK1IjdszqiTS3qg/eYlJAPtlBOE7bFwFAc+
 cdgn99K3IXw1MPeZNwE8FNwgig/N4r4T+TsWywGeFN4wM0ht/O39voJevTBZmVlW1bk52X7wW9V
 goKGrHFqmp7c5xqdNOCuqgUAGzWz4+vRktoClmHGZ04N0xU5BWopmFq/zCsKtREdqpLtMA0WdYs
 aLIqTE40/qAHDOn+UWftrUysB3DPUwjyDujzOrTCh9+0KpWNhMWaS79qafuSDbxeDOqdyoQW+SI
 DIA1r0V4iXMsIZgN77Gq2vFR9NtkDXHxzksErjVijbTq5Nkkeaq4sds8AP2hVcRcfFTRb6/UXx1
 oJukDz9zMJ3EjmL4zhhBNqYAg3paMoo4=
X-Received: by 2002:a17:906:c7d1:b0:c55:8aca:1aff with SMTP id
 a640c23a62f3a-c566e206ae0mr179749666b.0.1797415209804; 
 Wed, 16 Dec 2026 02:00:09 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:09 -0800 (PST)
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
Subject: [PATCH v13 02/33] dm: add helpers needed by the resynced DWC3 code
Date: Wed, 16 Dec 2026 10:59:28 +0100
Message-ID: <20261216095959.2079218-3-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The resynced DWC3 code calls a few helpers that U-Boot did not have.
Add them first so the next commits can use them.

These are not copies of kernel files. They are small U-Boot versions of
the Linux v6.16 API that the DWC3 code expects:

- dev_err_probe() from include/linux/device.h. It prints the error and
  the message on one line, like Linux does.
- device_property_*() from include/linux/property.h, only the ones the
  DWC3 code calls. They are thin wrappers on the matching dev_read_*()
  calls. device_property_count_u32() returns the number of u32 cells,
  from dev_read_size().

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 include/dm/device_compat.h | 11 ++++++++
 include/dm/read.h          | 51 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/include/dm/device_compat.h b/include/dm/device_compat.h
index aa9a6fbb5e3f..2ef619949c53 100644
--- a/include/dm/device_compat.h
+++ b/include/dm/device_compat.h
@@ -119,4 +119,15 @@
 #define dev_vdbg(dev, fmt, ...) \
 	__dev_printk(LOGL_DEBUG_CONTENT, dev, fmt, ##__VA_ARGS__)
 
+#define dev_err_probe(dev, err, fmt, ...) \
+	({ \
+		int _err = (err); \
+		if (_err != -EPROBE_DEFER) { \
+			dev_err(dev, "error %d: " fmt, _err, ##__VA_ARGS__); \
+		} else { \
+			dev_dbg(dev, "error %d: " fmt, _err, ##__VA_ARGS__); \
+		} \
+		_err; \
+	 })
+
 #endif
diff --git a/include/dm/read.h b/include/dm/read.h
index 12dcde6645c7..309be6ece501 100644
--- a/include/dm/read.h
+++ b/include/dm/read.h
@@ -1273,6 +1273,57 @@ static inline phy_interface_t dev_read_phy_mode(const struct udevice *dev)
 
 #endif /* CONFIG_DM_DEV_READ_INLINE */
 
+/**
+ * dev_count_u32() - count the u32 values in a property
+ *
+ * @dev: device to examine
+ * @name: name of the property
+ * Return:
+ *   number of u32 values in the property, or -ve error value if not found
+ */
+static inline int dev_count_u32(const struct udevice *dev,
+				const char *name)
+{
+	int size;
+
+	size = dev_read_size(dev, name);
+	if (size < 0)
+		return size;
+
+	return size / sizeof(u32);
+}
+
+/* Linux compatibility */
+
+#define device_property_count_u32 dev_count_u32
+#define device_property_read_u32_array dev_read_u32_array
+
+static inline bool device_property_present(const struct udevice *dev,
+					   const char *propname)
+{
+	return dev_read_size(dev, propname) > 0;
+}
+
+static inline int device_property_count_u8(const struct udevice *dev,
+					   const char *propname)
+{
+	return dev_read_size(dev, propname);
+}
+
+static inline int device_property_read_u8_array(const struct udevice *dev,
+						const char *propname,
+						u8 *out, size_t count)
+{
+	const u8 *ptr = dev_read_u8_array_ptr(dev, propname, count);
+
+	if (!ptr)
+		return -EINVAL;
+
+	memcpy(out, ptr, count);
+
+	return 0;
+}
+
 /**
  * dev_for_each_subnode() - Helper function to iterate through subnodes
  *
-- 
2.53.0

