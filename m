Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC7A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tXxHDidO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3AEYIHK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE6E460FBD;
	Thu, 17 Dec 2026 22:27:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZH9XASb8e9f2; Thu, 17 Dec 2026 22:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29CE36102C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546437;
	b=T/kNjAeCrJ6Hrz5lQ7uPX7oMWMSsI/qneSSq3XQKd8oP497yaPPI0YDGZ8+wgZVWTgqc
	 aFXIuqWxPkMJpd0aGIybcMVd5wAPamgbyEuHLOJP1FksQznVxvOdHwzkeTYAip1qISzIQ
	 7QbL70mbmttqckojYIs3CYQ5gfU25ykRlFiHh7Kq3jOI+TxnhqtCrbyCjuwl20SIaZ2x+
	 N4jV3+1ZP099c8JRDo3ERyc5YZSX4A4Ev1la/rqmbflt/7/ruLeQXyGHp09Re7Ij0gbl2
	 ROeUIVRCNnjnt6RzQ5e8/hEMt7vfIqtO+O595toPNjlXddTi4vp7MdmZqsNWMvIEr3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5wltkVysAR48TEl78GFb/AXCbelB/WMIVn4XwuWLCm4=;
	b=jHrKBUBCHYF17DWddiuVnKH3IS9jUEcI8epoXYm9V2+InV8JKJgLv7JYlSpcmi2D6pJT
	 VdxTjMGtrjTxK1l2QFgbz/UhuTuLQdwMgMq+eTHoTCGAOHTBDQwTvPgWsVAuwyd07YWw3
	 wy4sCGgsDHJSc1Y06rNMc0YDK+EAnOi77B2h8DdkuRKN4t6INzP9CLeB6xDhQpCvbqElF
	 491TqnrrkZl+ZUn+G5QufwWNUl+k5weOCCQJGYJAN86u0SPl6vpb7gs/cbOCAZpIkS91n
	 2+QPwWr0VCH751Px1+U132w4DmDVZCK5NGrPchFNQuEbvAaF3IrNYM4lQ5ydOKDrxGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546437;
	bh=5wltkVysAR48TEl78GFb/AXCbelB/WMIVn4XwuWLCm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tXxHDidOKlhQnh7/2jfMOsYHyfoy84m8qwT8YmnH8gWczS6ARrn/gD6MyeJlO6dXV
	 Sw334+Q0uJhn2OJyzp7fe0SHnCPBNEu1Dp0ujc/0neKOtso4zNs5+fhmM6pK70Wxo6
	 PW8M8WCfFipBXbvi0964wn3z1yJJ7v1F+3KVd1i8u3LKUnU73qqB9iTUGAzgN56gid
	 0SH5VqeSkRmPG8NlWFFlPSl4XZrRboVV3gl6mVNmk0yFxKorZ31wm0ltM160gbjuRZ
	 cha4kCeb1hs58NOif70QQRSWUl18aD2I1cNs8F46ylbZVDB+mNCM7cxMEH+aCLcNLq
	 M4xOQlKeHDfwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29CE36102C;
	Thu, 17 Dec 2026 22:27:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C33AF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8DAD4402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h2l7y3_flpzU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:27:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C2C6140286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=l3AEYIHK
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com
 [IPv6:2607:f8b0:4864:20::732])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C2C6140286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:14 +0000 (UTC)
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-94a08e4f95eso125833385a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546433; x=1798151233;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5wltkVysAR48TEl78GFb/AXCbelB/WMIVn4XwuWLCm4=;
 b=l3AEYIHKHiVbsVq4kE8EtfxNEQCszNsjht33Mx727KgZ8XAPfrtpv0Gi6jVgtbKMu6
 a1WGOpBN3yHHuB3N3yLzLEnybbpEKmJDPZQB0ADr2BQDG7JbHZWlFQLMyoHH9XYxSxaC
 46eKcXHqrTrghr0EiyhYRNWmc7+dNrOaRk6iRs6oQbY0oTSLZvbILjm4pk35ZCx3YP0i
 z99APTCO6JIGLU8PdTHGtgpsK6VaPIRttOAp1/2wneG+3aemWG8s/IaaLCr166rxPy7i
 ix+3sHrWjy2khXTQO4yYfi2zq+DTdtl3G9XURvPlQ0m2c7Xi5RJp7uzSObxrXbvHrbZI
 YkpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546433; x=1798151233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5wltkVysAR48TEl78GFb/AXCbelB/WMIVn4XwuWLCm4=;
 b=juKJIcENO5n9zhlUvMUgG8Lxa2TRsIFPgtlItAX2ZU4KR6MJ/N/3aantsmDWxUGA7z
 JcLYzFLz4tR0siyKcju3GrS98bsR2Xa+FSScZ9wIMwHdq2iPr/gRng5q8AJ298pYIDQi
 GCm35chdpS6Z9+/fBDSFRQKI0KO3yuuINMQjPF9uUQtMF82zj3s5LkexzfjPCu9L6A6r
 ETFcBy2tqFANzNArv8U0IVOEuUGjyjVUkrziVOYPDYvdkx+WVPri8hamXn2BgEM5PYVL
 nq+SwdKhSYGnFgWFhcScmkaNQKkYjUy8ffOF2WO/onOAVJODo+mBdYHDYWcFS1y23Elu
 JJyQ==
X-Gm-Message-State: AB4q+uG6g990To7nOMXa19Fb433/B7r5axtOARXBq7VeZAegfwtTpiVI
 7GDRSqiLovyb38kDb+263Hxt4IHIXDdyl36f8ZULTYKgfCMf12o52CycMuXWdA==
X-Gm-Gg: AZFdTZfIIJfKedEVgtxQkfk+vs3amrGs2eecLFm4K67+hoacR6jjFBhjQD3gT2aEgol
 K0ojxfEcWIPsHHPYWlGHf6b81sxsYVQY2rQ+/sElxYCAB0pspUX72Ezt52WjpIpksBM8GPZWpYx
 6xpjrAPV7jO8s6hhiVq8NybHUCB+Zl4YTbXFz23aQM+86qsodsbKF7HdTBqwScBHSMccH4faaLz
 PCBQKW4cQp38Z//fhYl057bp9ACMlyC41Zy28Y+vgqn7xhhGaUfIUzI3D4VIL0M9Ufzf7K5u8J+
 ywaINtR5H75yKIXFLd/eMYKIwHTlsdcIIS4T9ZU/xBG2Bk0mjz4HEBoLjGbhqq49Qm+mhyGFu+q
 p+rin7t1xsfio4DBCC2D+9eB13XKOWS+sT0Ku+HIwBuUPSgH5b0gEaSwuhO34kYavrFUIrf64PD
 Ghjs9jvt5Ug1PvhjVDnrV4judgrXt+08aIFmqumr7b1q2rekgzkwRLe5REgTB7QM5xXzm6Msk2v
 dWJGmrsZ7Z4LxIxZbHiEKfzRUAC0QMJSZ/dkAREu3koVmtBKxffE+kcV4c3O0t4mMjDPgw4hgDn
 KhrMzpjXmeefCc05qRDx90tPiFrr4hP0YEFJvnpDXVyTVPJkxLJu1Kq9bNS4Kdip3pMSFw==
X-Received: by 2002:a05:620a:a8d0:10b0:94c:9233:ed61 with SMTP id
 af79cd13be357-94f126ca42dmr491500685a.40.1797546433396; 
 Thu, 17 Dec 2026 14:27:13 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.27.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:27:12 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 25/25] test: lib: exercise PSA hash recovery and malformed
 PKCS#7 input
Date: Thu, 17 Dec 2026 17:24:22 -0500
Message-Id: <20261217222424.834621-26-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compare multipart hashing across block boundaries with the one-shot
result. Check the empty digest and reuse the operation after a short
output buffer. Verify malformed PKCS#7 returns a valid error pointer.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 MAINTAINERS             |  1 +
 test/lib/Makefile       |  1 +
 test/lib/test_mbedtls.c | 67 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 test/lib/test_mbedtls.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0e099ab379b..e6dfe72aec1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1208,6 +1208,7 @@ MBEDTLS
 M:	Raymond Mao <raymondmaoca@gmail.com>
 S:	Maintained
 F:	lib/mbedtls/
+F:	test/lib/test_mbedtls.c
 
 MEMBUF
 S:	Orphan
diff --git a/test/lib/Makefile b/test/lib/Makefile
index 9fc4a1a9b5d..565b133bee7 100644
--- a/test/lib/Makefile
+++ b/test/lib/Makefile
@@ -32,6 +32,7 @@ obj-$(CONFIG_UT_LIB_ASN1) += asn1.o
 obj-$(CONFIG_UT_LIB_RSA) += rsa.o
 obj-$(CONFIG_AES) += test_aes.o
 obj-$(CONFIG_SHA256) += test_sha256_hmac.o
+obj-$(CONFIG_SHA256_MBEDTLS) += test_mbedtls.o
 obj-$(CONFIG_HKDF_MBEDTLS) += test_sha256_hkdf.o
 obj-$(CONFIG_GETOPT) += getopt.o
 obj-$(CONFIG_CRC8) += test_crc8.o
diff --git a/test/lib/test_mbedtls.c b/test/lib/test_mbedtls.c
new file mode 100644
index 00000000000..16ec15c37a8
--- /dev/null
+++ b/test/lib/test_mbedtls.c
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Exercise the U-Boot hash API across PSA operation boundaries. */
+#include <command.h>
+#include <test/lib.h>
+#include <test/test.h>
+#include <test/ut.h>
+#include <u-boot/sha256.h>
+
+static int lib_test_mbedtls_sha256(struct unit_test_state *uts)
+{
+	static const u8 empty[] = {
+		0xe3, 0xb0, 0xc4, 0x42, 0x98, 0xfc, 0x1c, 0x14,
+		0x9a, 0xfb, 0xf4, 0xc8, 0x99, 0x6f, 0xb9, 0x24,
+		0x27, 0xae, 0x41, 0xe4, 0x64, 0x9b, 0x93, 0x4c,
+		0xa4, 0x95, 0x99, 0x1b, 0x78, 0x52, 0xb8, 0x55,
+	};
+	u8 actual[SHA256_SUM_LEN], expected[SHA256_SUM_LEN];
+	u8 input[129] = { 1, 2, 3 };
+	sha256_context ctx;
+	size_t len;
+	int i;
+
+	sha256_starts(&ctx);
+	sha256_update(&ctx, input, 0);
+	sha256_finish(&ctx, actual);
+	ut_asserteq_mem(empty, actual, sizeof(empty));
+
+	/* Force an error and restart with the same operation storage. */
+	sha256_starts(&ctx);
+	ut_asserteq(PSA_ERROR_BUFFER_TOO_SMALL,
+		    psa_hash_finish(&ctx, actual, 1, &len));
+	ut_assertok(psa_hash_abort(&ctx));
+
+	ut_assertok(psa_hash_compute(PSA_ALG_SHA_256, input, sizeof(input),
+				     expected, sizeof(expected), &len));
+	ut_asserteq(sizeof(expected), len);
+	for (i = 63; i <= 65; i++) {
+		sha256_starts(&ctx);
+		sha256_update(&ctx, input, i);
+		sha256_update(&ctx, input + i, sizeof(input) - i);
+		sha256_finish(&ctx, actual);
+		ut_asserteq_mem(expected, actual, sizeof(expected));
+	}
+
+	return 0;
+}
+
+LIB_TEST(lib_test_mbedtls_sha256, 0);
+
+#if CONFIG_IS_ENABLED(PKCS7_MESSAGE_PARSER_MBEDTLS)
+#include <crypto/pkcs7.h>
+#include <linux/err.h>
+
+static int lib_test_mbedtls_bad_pkcs7(struct unit_test_state *uts)
+{
+	static const u8 truncated[] = { 0x30, 0x03, 0x02, 0x01 };
+	struct pkcs7_message *msg;
+
+	msg = pkcs7_parse_message(truncated, sizeof(truncated));
+	ut_assert(IS_ERR(msg));
+	ut_asserteq(-EBADMSG, PTR_ERR(msg));
+
+	return 0;
+}
+
+LIB_TEST(lib_test_mbedtls_bad_pkcs7, 0);
+#endif
-- 
2.25.1

