Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C408606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GhSFvGGy;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yAfdyodX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36FA14104C;
	Sat, 19 Dec 2026 09:43:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuYnljrFI5PA; Sat, 19 Dec 2026 09:42:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A26B41103
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673379;
	b=qh6Ddtctc1u6Z+EMkEQKo+jo5tHBdtpntw4C1uALQxZ5RqsuScRT7Y1uzu9CCyIWfFgB
	 HvCQgPLm25sCu1SaeXT43bhFNkmEGWZHIaTYQ/6gT3GXPHx8Ros5SA2wZxaL1fVsjVBGS
	 nXlXZ9XRbllRZ2vCYAKKu+ALAxa3WfdbIJ3CfBJfDc5m9rTwkrgGqoVrMLV4z0RRZ1M8S
	 vP31k4pp5RwQeyxzwKppUKqhXUvFbfaA9Od/eIlojYv9dCsV1WvZp47D8SwPW7+JI4N9S
	 KmZKcxQ1JX2aPaJQXRue5/LELwpY4kVrlN5EgRcusnGoIcMmytv6AzIoUw1kQKyCGWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673379;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/SGh0iRQbJnGNqPpduRMGp91tqxYUILl4bJQeOnwnZw=;
	b=rIV4ro9Br0Vok5LbHwavF3M2eSOrt+qhVaXC2j3kzCEY+Cd4uhuyFEpodX0P6mESijnY
	 Yr0nxr1nGC+JtE0lVtthkrsl5Tkq7xTSXcNTl7zOldNKJc6dR/lZ2RfL+E+8dFztjM/x7
	 9xBRTbimJCSWIshlA/Ued4pDld86XR+MTB1uyMt/QrU0k6Ln4bhf0dk4FOw1lIjzMcP3y
	 GLfrgwd1wTEIIUlul7cQzyo5Xoe59uStCMlDR/NaFzmIGGaTEFEHqxjIWuKijD79vUI+9
	 l6kXNdw8i2x3fimb54i+h7yP3uJKFnhvcKOu7NkGn5/9/GdOp0HG93+Tqs2RqE/oIHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673379;
	bh=/SGh0iRQbJnGNqPpduRMGp91tqxYUILl4bJQeOnwnZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GhSFvGGyiSFoItIiIwjNcKpofycv3kGRgjHELeO35J+1WS/LJVXXGamGZsd57buja
	 JwextWSwDEagYp8YT0rQ/vvVzYHVDijD9djGWdH6j5MgNneGZlgClzpYHk9d6G37BM
	 vt/N5o1OZlOxoQVLXH/uezwoyQv1MT4CVl2zCq63HB2SRdhNiQHboDfNUlqtq6Ca8M
	 6Hi6eGmL95NG19qRsv7dJm4ln0Dr2P3uX2kXvjmmSU4DegJa3XgQhusPuo/FXaYtla
	 BQe101aIFu+wNWkDX+0FoRZktLi6naZs/BEESiEZS/pfSJzGfXM4ulxeucjr0XYM9j
	 jq66eFGTIZ3Hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A26B41103;
	Sat, 19 Dec 2026 09:42:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79BD6F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6B654820A0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WquG9RH1nvr9 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5AE7982048
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=yAfdyodX
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5AE7982048
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:56 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so861960f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673375; x=1798278175;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/SGh0iRQbJnGNqPpduRMGp91tqxYUILl4bJQeOnwnZw=;
 b=yAfdyodXlE7qXl2APXz+CgnI4wH+/o3+42pZ2vbngvwFFbwMYAPkkM7ajyO+/Zm/Cn
 eY/AjUdhwkVzu17bsgU1550QVhmoggdSUePMikBMnj6DNUHXmhPdTmoDGwPxjZNOncEo
 VXMz2xmcqqr3ZvoxQqdr6p/KPQZUiAL3fY1qQVfWn1MkVFwTXmu+RHAbo61QA4CDMcJG
 lZaH4ijbS/wXYoRoISChJm4LQFTEOMDedLJ60oGcUeBL+mqDQJmp/GhGL0eVMMyyld91
 yibWaO6n0iHvUarGTyQHGrjrZ+1uQryH+8Y1QR0PO9Eqil6p89ufBr32vAlATPzC1D8o
 jDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673375; x=1798278175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/SGh0iRQbJnGNqPpduRMGp91tqxYUILl4bJQeOnwnZw=;
 b=ToOVw8j8tHPrPz94xAiaZhpgl9C4Ekufl4ZUJRUqe+VARPCdsxCJz/YiFtNtQWRSzN
 1H9z2OUzjF7xMFN6BR7jHgRWCVFlQc6iaMvOcypfGMlUvuebX9zWY/InIAl8fZDPRpGP
 lJR2dweqSoEw4rvh9M1YzCMTZLTZTS4iobWFM7DLUASiLydH1BaT4kxbTWhJJN89Zkc8
 G8skyqeGZk9aG6y7KHwBR7XJ8lP7HxKiqpVOpITA8imxOd2fhUJbe4NLZHtbNiH8v3dp
 1l6m4cdCYmCeTiZCo6Ua1FO4XAbrl9fUhXyvS/FQiDo3wCpmT1sr3iOpDJg73/JOyElr
 wTUg==
X-Forwarded-Encrypted: i=1;
 AL+hErEdEkwTyNnsDSKLWIdSbI9pqdOQq0o2u0bmHHQDWPg4tZT2hG27gt3MQMvXi1zHo67uJSEhw+g=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGyLh8xvI6vb40Sl6vv6R19f64UndomS/35giHywJhRkID/s1QO
 Jfi0gSJaqA7huJCrhVLaBH5kXRziC20u7ib6JFu6ERMMRLo74UjbCabcwkkPkcD0Z7o=
X-Gm-Gg: AZFdTZe1sSdVoCkFoWW14Fszeds8te3VHgI/hvH1plDfAEAATpRteD49XZ5Z0Ole1GX
 x23m34uSjs6unzDW4LXnZhq9Ds4oXUURApQ6E/cUkYH4BzlsFGopzdPQ8CU/RLHcsyEE+utgj6v
 2cKjC0qEb103v//OLxLrpPyLgzd8MGmjvuyjJJNoyUrqCd65z6hwZlDsXROMDZm9MQhhx2HNgzI
 CP4l2Wsxx4E7GjNhAgSxh2CPbRrir9ZzE5FMFmHxO8OAv5lZZMcX6meqVOOpPugJX+1jSNY9c2Q
 nrIiJRatD6hgU1S0y8zbZckCQ0rgQrWLfrIlh49CezNefjUEwjN02YUYmyuRsWVNev+TYg0bbDR
 6T68xQgMD5PWv8u4Uhq8wMi7X4UWdjsTO+m5K88TxE+sjhhKbwHpoDAD/tWewWr1wyfJUHHp83F
 XS9Ma/c/eXmehZ3iO5GmtiTwfXxs3b0a0TMiN2GVd0K04LQcHPp8fvTnEVv0YEMIFCNovhV4GWo
 +lOwrZ/TM7SVu0+y3oGHiUYelNi/IGaMxCOIU/OJJDz9TDHVjfcWz0LYt+x8OJ17os8piKyUCP2
 dVtLvTmEA8wpR9VorEhYsrsRviaRnSo2dSemXNBZGEanqq0usX7RbnEVk6ZL8YI72BGqenRMtF7
 b1Y06AUFBW9YSZD/fUpngmWwMXywgVD6amLPuhJGprxr18ijw8lGl7xmf40PApQlEO4P34G5Ctv
 DvVEoNc9PI+821kBWOSDFzS2hrw+riy2ahxSHu7KMHwnUxCWSrECq3NwsfgDceWB/7z6lYtSpZh
 Kr0JvgAq0dIeIivByRSSf5RuTc0Cbz6rxjN/wmt6ALa1SCWn2rThuORtazldG+TXeSuDSTkyiwr
 Ax/8zB3MOF8usJ10hF3rQFKlxk5zQZIpnyiI98CvpggnqM/ETn65gAYrCK7acSitc3EX/8geaSk
 fGylIbxiRHcATq0e1VpqaD5+LNRWFMRwm6hLvifH7ic2Oq8i+m5jRynOHrJdXZBuUUnJOcgZKPN
 78IscpWNgmLo9HLJ0xdigfYr5NfD2Qhlc=
X-Received: by 2002:a05:6000:2a08:b0:4e5:f447:426d with SMTP id
 ffacd0b85a97d-4ee52215dafmr3899912f8f.8.1797673375205; 
 Sat, 19 Dec 2026 01:42:55 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.42.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:42:54 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 02/22] lib: charset: Move u16_strncmp() and u16_strnlen() to
 their own file
Date: Sat, 19 Dec 2026 11:40:47 +0200
Message-ID: <20261219094219.1582403-3-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We are trying to compile the EFI runtime code as a standalone .o.
u16_strncmp() and u16_strnlen() are needed by the EFI runtime so
move them to separate files we can compile from U-Boot proper and
the EFI runtime object.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 MAINTAINERS           |  1 +
 examples/api/Makefile |  1 +
 lib/Makefile          |  4 ++--
 lib/charset.c         | 32 --------------------------------
 lib/u16_string.c      | 43 +++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 47 insertions(+), 34 deletions(-)
 create mode 100644 lib/u16_string.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 08da8a965ae8..f7631ec2a758 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -977,6 +977,7 @@ F:	include/asm-generic/pe.h
 F:	include/mm_communication.h
 F:	lib/charset.c
 F:	lib/efi*/
+F:	lib/u16_string.c
 F:	test/lib/efi_*
 F:	test/py/tests/test_efi*
 F:	test/py/tests/test_efi*/
diff --git a/examples/api/Makefile b/examples/api/Makefile
index be97b8015bd3..6829efa60293 100644
--- a/examples/api/Makefile
+++ b/examples/api/Makefile
@@ -27,6 +27,7 @@ EXT_COBJ-y += lib/string.o
 EXT_COBJ-y += lib/time.o
 EXT_COBJ-y += lib/vsprintf.o
 EXT_COBJ-y += lib/charset.o
+EXT_COBJ-y += lib/u16_string.o
 EXT_COBJ-$(CONFIG_LIB_UUID) += lib/uuid.o
 EXT_SOBJ-$(CONFIG_PPC) += arch/powerpc/lib/ppcstring.o
 ifneq ($(CONFIG_ARM)$(CONFIG_RISCV),)
diff --git a/lib/Makefile b/lib/Makefile
index 71b2e1ad98f4..0c4b4631d7f0 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -25,7 +25,7 @@ obj-$(CONFIG_FW_LOADER) += fw_loader.o
 
 ifndef API_BUILD
 ifneq ($(CONFIG_CHARSET),)
-obj-y += charset.o
+obj-y += charset.o u16_string.o
 endif
 endif
 
@@ -151,7 +151,7 @@ else
 obj-$(CONFIG_$(PHASE_)SPRINTF) += vsprintf.o
 endif
 obj-$(CONFIG_$(PHASE_)STRTO) += strto.o
-obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o
+obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o u16_string.o
 else
 # Main U-Boot always uses the full printf support
 obj-y += vsprintf.o strto.o
diff --git a/lib/charset.c b/lib/charset.c
index 8ccac4048c0e..5e26efb8c0a8 100644
--- a/lib/charset.c
+++ b/lib/charset.c
@@ -376,38 +376,6 @@ int u16_strcasecmp(const u16 *s1, const u16 *s2)
 	return ret;
 }
 
-/*
- * u16_strncmp() - compare two u16 string
- *
- * @s1:		first string to compare
- * @s2:		second string to compare
- * @n:		maximum number of u16 to compare
- * Return:	0  if the first n u16 are the same in s1 and s2
- *		< 0 if the first different u16 in s1 is less than the
- *		corresponding u16 in s2
- *		> 0 if the first different u16 in s1 is greater than the
- *		corresponding u16 in s2
- */
-int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
-{
-	int ret = 0;
-
-	for (; n; --n, ++s1, ++s2) {
-		ret = *s1 - *s2;
-		if (ret || !*s1)
-			break;
-	}
-
-	return ret;
-}
-
-size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
-{
-	size_t i;
-	for (i = 0; count-- && in[i]; i++);
-	return i;
-}
-
 size_t u16_strsize(const void *in)
 {
 	return (u16_strlen(in) + 1) * sizeof(u16);
diff --git a/lib/u16_string.c b/lib/u16_string.c
new file mode 100644
index 000000000000..9e1efcba5647
--- /dev/null
+++ b/lib/u16_string.c
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ *  u16 string helpers
+ *
+ *  Split out of lib/charset.c, as they are needed by the EFI runtime.
+ *
+ *  Copyright (c) 2017 Rob Clark
+ */
+
+#include <charset.h>
+#include <efi_loader.h>
+
+/*
+ * u16_strncmp() - compare two u16 string
+ *
+ * @s1:		first string to compare
+ * @s2:		second string to compare
+ * @n:		maximum number of u16 to compare
+ * Return:	0  if the first n u16 are the same in s1 and s2
+ *		< 0 if the first different u16 in s1 is less than the
+ *		corresponding u16 in s2
+ *		> 0 if the first different u16 in s1 is greater than the
+ *		corresponding u16 in s2
+ */
+int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
+{
+	int ret = 0;
+
+	for (; n; --n, ++s1, ++s2) {
+		ret = *s1 - *s2;
+		if (ret || !*s1)
+			break;
+	}
+
+	return ret;
+}
+
+size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
+{
+	size_t i;
+	for (i = 0; count-- && in[i]; i++);
+	return i;
+}
-- 
2.53.0

