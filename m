Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18876606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cDDSGktB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=voklASTc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E37F741210;
	Sat, 19 Dec 2026 09:43:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L1mTFh2IzaHn; Sat, 19 Dec 2026 09:43:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94CC3411D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673422;
	b=RTNqEgBDCp+f+nkvy4l2HXNBPsDlpsc3aiZhsPEo1tbs2puwX82VkWQdyZ/1dzJ2t+sV
	 zRCwTpfZqPnxowkd90Yih10vkOw/7+YamoPM8GqWOyrjIZeo2bM6YrjwTeH080olT8IAN
	 UuMmOI3iXSjAy/TkvL+Rh0m0UcJ/xmIzfuuJJmBy5OAAdYTqUGskIbHhR5SWIVcGN+kP8
	 BH+X9EdVoieeinKLV/jm9n+OaklemYfajyKen3zqhsgs1nfsdZ9zcJPh3pldGdO98+Fon
	 xjIhFFF3+Vz16gQKgaDtIka25exOAIJZKfFA4AC4No1qmboZCnPTI87XziTWbseLb9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dhXDk3dspKacLt7Io6Kpim7cBNdTY5o7HaOk6HV6lbU=;
	b=l27K2dry57F6kBDpyP/iKKKu5YOIDNivrWnq7OOaacnrFgTvigigEjQxKx2G0mOdA+/N
	 JSYt1IOt3lgUneHT/+b2QvvW2Lb5obgm75q0L+ZPHczzKrXFAwYSrPda+6LfrCwDECvnK
	 /3nVh2TMLfOun/jOua6oSY9p26gKf6J8qumgi3Pf7f3t1GM6c9EdEuEn4v+QrL0OzOSMN
	 LRUP/r/qmvldFQX/Yzmp7vtLhnwpkkj5gZ/nn8DHU/lEPhIuEl3+RyAYyhL8OjcsPUDeG
	 nGMpPQkcbYnjurxfsAuGuaxbTvefm3MxXA+rA2LCjt/5anYfZEE1UsnqPCV0ydjUpOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=voklASTc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673422;
	bh=dhXDk3dspKacLt7Io6Kpim7cBNdTY5o7HaOk6HV6lbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cDDSGktBreeGft3M132pQaFnfaWX/op4TZLTDSnktZ1C+15+S7OL5rHm1r5kk8SwR
	 ITK05Owhx8L36vD0TrwoVvrgthDhLgqnlOMYzJSnCbd9UEkpqpFlSoO42zr7UgkKXS
	 N2hXSorpxMQeDVgakch3UuLN3GlIPM0o/pwT48ygoxYFShuzLqxa1QNFhtJNgyCkxW
	 oAUu0174fpptwCMA25gDLaDUg+dhPvkh9xUpO+n2dldjcjhTkhTx3j0RiFI+/xOE4g
	 u7PQFopMUs/Ib5zO+Jox8qs7ctsNpnqSxa1cuKrokItTGFy144MQjF5a9a3bHWaRGq
	 CRTvJfbfwfF5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94CC3411D8;
	Sat, 19 Dec 2026 09:43:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BA3F21A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 893594120A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KEcVT2wHa_b for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65F2C41218
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=voklASTc
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 65F2C41218
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:36 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso2068123f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673415; x=1798278215;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dhXDk3dspKacLt7Io6Kpim7cBNdTY5o7HaOk6HV6lbU=;
 b=voklASTcA8G8yTtP8u6jDcMFF+TOHqwT/Rz6FyoiNds1LBTaFgFUsE3bX6ffCYvLBU
 pz5K22v6tcksgxtmD8e70VlcjhM9moHjwxCPgiZetYriu6qX+W4htrP2RnZNZ1r7U7ds
 f+t14QE+JZJcX+aYnB7xIge1ZFa4k2lP4INT7BD/CUdMaRq1vokPxkvZStVQwo825tem
 MbGB5tzO/n1BHKq+aVxjVaHJsa//Llw2/2LAmx3pvTEl6XFxoZgL8AnUnMqK0B1MKrvW
 RGEQOzSOOK6NKBslU7nQOLCq/2pviSJtFOMnWWKWvWk6A4xZ8z47zbVebVXqz08GJtLs
 HXcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673415; x=1798278215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dhXDk3dspKacLt7Io6Kpim7cBNdTY5o7HaOk6HV6lbU=;
 b=yK4qRUa6HjbqVwxsPiAkgRwCDgecjtij0Y2Q5t/p+gYvXDjrNWsxTrv3mYOAIH00WV
 ZYxoD9bpHNkIVNQEu8onOlt+oDwCkutFp8L5cYWSB48QnfVhvf3PQu56v511MX0xRUiR
 d08ds3m8MLtg4zC0k+Eof4nec9oH7CzHjoVHdxKp0N35kENoGLZQJ2BGm8DtOAiCHvXT
 omMnAEd9g+rHpjXIhkGYhUaY76iYE9P3OFV1K6Xq7qtnEweT9AMtZyrFwAC7NTu+05qF
 5lbZoHMxnAR90/1LohRlkopQWD6owSV5ncdFX2cUkjnzQLVLUY+ghYjlylbciLMpIImQ
 rWpw==
X-Forwarded-Encrypted: i=1;
 AL+hErF2l6kqJd1Kf1lR1jPk3U+1iI6peCL3MqeAGrstSYYw6KQFH933rGtOXQjp2CbiVUnH14FBXqY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGT19ZXxpUiXbE9x7Aej67JMc19JsDHFRYZtLkOFA8CgEUbqCll
 epJ4xKcffXeV8kx36vBGJWDhXBFz9rO3aZSrAi8BltOiX78Jovl5dkg6je1clV+wxVI=
X-Gm-Gg: AZFdTZfR8pqu6bivs8OS345W5jqevPTuGcjOyohvASGrfj12zh6peRpg4uRsxhHHza8
 Lbc+RNdigKtSmalrJI5qOVyiQXwrqYIRlwn+t98lhFkK0D/TzEa8l2kUFe/t2sGn1fB3LDgOoyw
 Us/WzNouNUuUBRnNzvmDfNxfzOn0vnlycK51L9OUSzxE2s3VaSFE73DVwVXILa30Rcnzi3U9CxO
 QcfFV+N4QWWjwUCNj5zJheEjd+uCDx/86CQuTV/JbhyB2VEb8H4kxbNvE60oAvy9eBpalREXSyo
 TW4bgFp8fEjNbGFq0CJTx1jwBPB3xXWNa1qlA6OHTfu3N50hlW+TyW0zcylHfXYP4Ug0cYdZA5k
 goG9A2hRv0xuBDA+paxziEP8Jm4a4sltmJVAKrkaAedhXhg1rtmYx/Qka+QmxyaD3x95TrLeGt8
 YSI9nZo3wsAZ9awKS/SCnoe7N+TgYs3XJYt4pUqd8sPSIImTY9+zdTeM3CBNaxpBy4oMZz08WyG
 NR9VEoojtRFJnJcO2yGV9HQetFpVqxExptd9TIJqm3Fj/Lc4ajUkJdxyaWG60Du292F4ga5m+IB
 jdVAMgodG9SOjyAguRhVlozL2dhn9z+QOsGBmE3KK3fgYc2+7QxO6MvjogimNN5IOIC+ixyPsNR
 CMr8W+bnyCAwW2PI2G7Tn0D1DelayevBo89RAPNw8/XXYPA3Cd8l67E/XHZ2UjgRBS2CrkSruZ6
 aagal7AwT/ngauLVrUV7kADf2D825KH5ndQH5fG1NByvUe5GkPBYyX9bx83FZ5gql3OKJu0Iof8
 H//WocU1ygwQ2t7SLeHUqaMzPTKGsRdvt/27blb39suI4oHfMmA21/25W23QflST8FS2zfQL/qJ
 kLpwO+i0sc2rdp1YY/i77ycoNdhttQYl+bM/T8ikbyUWR0zJKNgAxEm5S87Gk/aR2XQ2SIRX2b5
 91ItofuDw6TwBK+jiUbCJqgUYV2bwUbozHxfnfgf4cmCuCrIsS7WCa8sTJ2vbnGFJUJSDgOjkCt
 vjSK8mwULDmg==
X-Received: by 2002:a05:6000:381:b0:4e4:eff0:3df2 with SMTP id
 ffacd0b85a97d-4eedba500femr2202415f8f.0.1797673415071; 
 Sat, 19 Dec 2026 01:43:35 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:34 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 12/22] firmware: psci: Move invoke_psci_fn() to its own file
Date: Sat, 19 Dec 2026 11:40:57 +0200
Message-ID: <20261219094219.1582403-13-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

invoke_psci_fn() only needs psci_method and the SMCCC calls. Move it to
drivers/firmware/psci_call.c, and the PSCI_METHOD_* values and the
declaration of psci_method it uses to include/linux/psci.h.

The EFI runtime will build drivers/firmware/psci_call.c a second time,
as code which must not call into U-Boot proper.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 drivers/firmware/Makefile    |  2 +-
 drivers/firmware/psci.c      | 24 ------------------------
 drivers/firmware/psci_call.c | 34 ++++++++++++++++++++++++++++++++++
 include/linux/psci.h         |  6 ++++++
 4 files changed, 41 insertions(+), 25 deletions(-)
 create mode 100644 drivers/firmware/psci_call.c

diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index 9e7b118b074f..102caef23537 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -1,5 +1,5 @@
 obj-$(CONFIG_FIRMWARE)		+= firmware-uclass.o
-obj-$(CONFIG_$(PHASE_)ARM_PSCI_FW)	+= psci.o
+obj-$(CONFIG_$(PHASE_)ARM_PSCI_FW)	+= psci.o psci_call.o
 obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
 obj-$(CONFIG_SANDBOX)		+= firmware-sandbox.o
 obj-$(CONFIG_ZYNQMP_FIRMWARE)	+= firmware-zynqmp.o
diff --git a/drivers/firmware/psci.c b/drivers/firmware/psci.c
index 2e3223e1c32a..ca4f431195d0 100644
--- a/drivers/firmware/psci.c
+++ b/drivers/firmware/psci.c
@@ -26,9 +26,6 @@
 
 #define DRIVER_NAME "psci"
 
-#define PSCI_METHOD_HVC 1
-#define PSCI_METHOD_SMC 2
-
 /*
  * While a 64-bit OS can make calls with SMC32 calling conventions, for some
  * calls it is necessary to use SMC64 to pass or return 64-bit values.
@@ -47,27 +44,6 @@ int __efi_runtime_data psci_method;
 int psci_method __section(".data");
 #endif
 
-unsigned long __efi_runtime invoke_psci_fn
-		(unsigned long function_id, unsigned long arg0,
-		 unsigned long arg1, unsigned long arg2)
-{
-	struct arm_smccc_res res;
-
-	/*
-	 * In the __efi_runtime we need to avoid the switch statement. In some
-	 * cases the compiler creates lookup tables to implement switch. These
-	 * tables are not correctly relocated when SetVirtualAddressMap is
-	 * called.
-	 */
-	if (psci_method == PSCI_METHOD_SMC)
-		arm_smccc_smc(function_id, arg0, arg1, arg2, 0, 0, 0, 0, &res);
-	else if (psci_method == PSCI_METHOD_HVC)
-		arm_smccc_hvc(function_id, arg0, arg1, arg2, 0, 0, 0, 0, &res);
-	else
-		res.a0 = PSCI_RET_DISABLED;
-	return res.a0;
-}
-
 static int request_psci_features(u32 psci_func_id)
 {
 	return invoke_psci_fn(PSCI_1_0_FN_PSCI_FEATURES,
diff --git a/drivers/firmware/psci_call.c b/drivers/firmware/psci_call.c
new file mode 100644
index 000000000000..8c347a24fb41
--- /dev/null
+++ b/drivers/firmware/psci_call.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * PSCI calls, used by the PSCI driver and by the EFI runtime
+ *
+ * Copyright (C) 2017 Masahiro Yamada <yamada.masahiro@socionext.com>
+ *
+ * Based on drivers/firmware/psci.c from Linux:
+ * Copyright (C) 2015 ARM Limited
+ */
+
+#include <efi_loader.h>
+#include <linux/arm-smccc.h>
+#include <linux/psci.h>
+
+unsigned long __efi_runtime invoke_psci_fn
+		(unsigned long function_id, unsigned long arg0,
+		 unsigned long arg1, unsigned long arg2)
+{
+	struct arm_smccc_res res;
+
+	/*
+	 * In the __efi_runtime we need to avoid the switch statement. In some
+	 * cases the compiler creates lookup tables to implement switch. These
+	 * tables are not correctly relocated when SetVirtualAddressMap is
+	 * called.
+	 */
+	if (psci_method == PSCI_METHOD_SMC)
+		arm_smccc_smc(function_id, arg0, arg1, arg2, 0, 0, 0, 0, &res);
+	else if (psci_method == PSCI_METHOD_HVC)
+		arm_smccc_hvc(function_id, arg0, arg1, arg2, 0, 0, 0, 0, &res);
+	else
+		res.a0 = PSCI_RET_DISABLED;
+	return res.a0;
+}
diff --git a/include/linux/psci.h b/include/linux/psci.h
index 03e418634325..21fb4a5fdcaf 100644
--- a/include/linux/psci.h
+++ b/include/linux/psci.h
@@ -129,7 +129,13 @@ struct psci_plat_data {
 			  struct arm_smccc_res *res);
 };
 
+/* Conduit used by invoke_psci_fn(), in psci_method */
+#define PSCI_METHOD_HVC 1
+#define PSCI_METHOD_SMC 2
+
 #ifdef CONFIG_ARM_PSCI_FW
+extern int psci_method;
+
 unsigned long invoke_psci_fn(unsigned long a0, unsigned long a1,
 			     unsigned long a2, unsigned long a3);
 void psci_sys_reset(u32 type);
-- 
2.53.0

