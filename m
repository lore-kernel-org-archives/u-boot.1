Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA60B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ayfaa1FL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a2TwxIXK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3B0D410A5;
	Thu, 17 Dec 2026 13:31:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5tN7auzRQ2f0; Thu, 17 Dec 2026 13:31:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DC0D410AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514292;
	b=Qhpul8/1pkTlMdTYwipqW298OQLkOR17EHLfCFDhll/B5YP7OG3IjhLzm645nw7nc9Po
	 PMWqv9QAbm/lqEZnP4keNDdEjpkiNbAUzR4vTGvpskzoLOkWRZylc0H4Kn9KM+8Z6Genj
	 J0WB+7RNnfNyPkKFTJYssjqnYlZuXHS6itLgoI+91UEdLHe10bLoZBzlua660A0siJ4kU
	 XO4WAhViDHidkGcC9OS6Z2Pk9SHkOETrekA+lRn1ja+NF2tG0pP1P63q3lcpeMxtAuZlY
	 KfW74tRuVMtiO1gScw7hFscb2OBSgTg4/4AVmdb9/+a8L/OgdvyzsLjmGqSB1b23aDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GW4j26IEqwR3ITSkHs4V29uRULNZ3nz284MnlPBpu5E=;
	b=oKA4D5L9QeucOlfyVJs+N982LBba4y0fSogUvgz6p6NGoikqapjsTs5AX+PgV6NvJjU5
	 eKxKNpN03A2k0M92B0palaSXICAAU2doXGMTnLZcsdfpNxVqu6kNDzfpKFimozKEYGKEZ
	 BS1sGY33lx7myb5rY7+gcwJJxXOJoPr3+PhNbrUEj7X+OZ5C2/JnBT9CcM83g32iONxvN
	 5nZFsI7KdPKt+HjjCWsZiOnjG3foFpFuz1ReHwh+piuSe274FGVQTkaqe8ZJqrVA/Sgef
	 3tkVJ8tKD6bImUWYB0Ch6fBZpc4YL8SPw+SMmWfqBdkhrikBBK7fQCN1rpNCKRrc8hw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514292;
	bh=GW4j26IEqwR3ITSkHs4V29uRULNZ3nz284MnlPBpu5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ayfaa1FLBkus3eaEGU6vjSRKf/X10JKyKizbSeiehmDXosIq3NUNoTHZX1YJ39iYJ
	 9z453AQ/zIGJQB68LqFpN2WGaSYwd1u1c4AEz7NjY/0NWgWcX3ul3WpTzw+30uPbkL
	 9+EMDO9CddXMtmUgD7msDNUbhPa5Jth0jeSSagZWCn1V5hxacr/eW2KBuWB9XxfbTs
	 ZDsTiIyqZ56+F+qae7xw9iEDJXk3H5GozzvIQNJSzWHfgeIDfVPnAkOvv08yYF+/wp
	 z30FypVryaslbrRDss/HSk5UIw0JT82WtVmRA1xeCEUECljQSlFkeNIeQ4Y0W8ZPH/
	 ZFWz5kkqKvqTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DC0D410AC;
	Thu, 17 Dec 2026 13:31:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E1E3105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 800D260ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vv8DD8WFCZJa for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A451C60EDD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=a2TwxIXK
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A451C60EDD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:21 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c52b17b9a08so7617966b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503839; x=1798108639;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GW4j26IEqwR3ITSkHs4V29uRULNZ3nz284MnlPBpu5E=;
 b=a2TwxIXKAPzn1c697DI29R7rviTA1ab1hB6p2QpEEuJcHKF9Ait60W038hoORby3x3
 lFsvCkyeXy821NnaR+ZJ/U4HvgJtXEaMddbUXPie894ZmoUxsXZQYlBDSfs9J66U+ai2
 Oz+7zC2rvAAdYC4eLwcDdC49D1OrW1ztOJ3T4DsKwjT4yvjBRCARi6+CMR1W5TSNKFW0
 Gt7ZN2igRiUCJSoCyvVHkYaQTKwofl5lnHwHpXkqtowbD8XrkFWl96BriGJ9yKIpuzVE
 pxgMD1isZUFurqYIRegzrSILuA+rG2VdxS7lD2kUo1BzeAmXuq5aCjaML5hylnl//Uub
 M2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503839; x=1798108639;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GW4j26IEqwR3ITSkHs4V29uRULNZ3nz284MnlPBpu5E=;
 b=vEmfuDESJ2rsUqxclMVF/CzCrUIlcB75oVzYzJ4WST1gV+HyhT8NvRkCSKSK72FYzp
 aqRFpZ3fVnDdm6uOoUnVxoKDX49ahDWiquRIQDPHQ05+ZmrqmdWOjfQl6+NezmIu+oRI
 U7XWtatz0aKbK5TPXtbs/2Qxx9q2M5N4+nQYPZF0UUSjT4WDaa1bzyBcepiZTkND/W5n
 IekbNaPAr7wXEKnLvAcWoFycNqyAiHdKZ6KWwC/mrjBPUrSctcilTbHs+kRLCPuAJo0P
 t2DprJ9Vuab3Gk9ubafHVGsg8yAXCsJaOT9T3F8HmZ+JO9iOEbtvh7Rrfqkm5jzgjBNI
 teaw==
X-Gm-Message-State: AB4q+uFGPJS7ju9180vX95OoPlVoTeofY3gIei5bYmU1sVCjVbgExEDi
 S8xBgmEtROQpTm68ORfaMJuE9Fpu0qZFClx42Z49dY/1jfTJqH7GmVyU+lSj/g89FZHcZEPgCrz
 7TUEp
X-Gm-Gg: AZFdTZfg5IauhujtqkuUgttfNophhMO5iaSEJO3M09R0ZYIsLfUrizYC/79le0Y5asl
 vs4OljVbdZ7xyILtiqPixKxbFkLJltZkxdvJYccLa/lMEYtLB5zJsivPnPRaRp+y1TfwK8Qvdw5
 HdaGnPEuFvkqgIx3Am01qYs3LpXje0wL6pmhMbW1dNttijaY9sIi5Sim9hOsOTg3ghChKc9QCB/
 ORowIWXfiwPymg+N2iRcPqENK4xKicSNPkSJO8sONOkwMKaNyMXmpmUDyUZ7z4YoLCVHwXZr4pR
 7pgXf/qwpXha5xyDDOW/Qa6ZXUVk7nKLk0guTpfcTpNwEcE7CWwldh7vM6A2t0vzdR9O0UYVzj2
 sWbrv+VXhfPJ6Y/sVpXeW4L3i03+KNXBiwkz7LNDbaU8N0kGCLML1bQqYpuU14VJH/0w0kp3gcl
 xFfDWnINdijY7o3RcPuxYDWoAmKRpW7ro10vSWLxD3WkkoevFb7AoAU51dMrdnL4srqcW4tley3
 kPSApeX76NAuV3DdbMIirhQHDna8m8akkxV1GTKj3fJLK/2LAv6ori1+1eicLlc9IMUOezxMqrh
 h9eqzuhj9rQqN1z8vvKTKyRSE/6iGIQNn0kP5ZNTxwyhBmQ0NPU5TxTqp1EfvDun0vHp7FCE1R0
 rKM9ym/iC1g==
X-Received: by 2002:a17:906:e211:b0:c56:92e0:9007 with SMTP id
 a640c23a62f3a-c56a36ec7e7mr100729066b.4.1797503839344; 
 Thu, 17 Dec 2026 02:37:19 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef5eb7sm160564466b.76.2026.12.17.02.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:19 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 10/16] pkcs7: fix the typo in mbedtls_pkcs7_conten_data
Date: Thu, 17 Dec 2026 11:36:47 +0100
Message-ID: <20261217103653.2814395-11-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

Rename the type to mbedtls_pkcs7_content_data. The field in struct
mbedtls_pkcs7 with this type is already called content_data.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index 1bd9481d7a95..95246ff9caee 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -148,13 +148,13 @@ typedef struct mbedtls_pkcs7_signed_data {
 mbedtls_pkcs7_signed_data;
 
 /* Content Data for MicroSoft Authentication Code using in U-Boot Secure Boot */
-typedef struct mbedtls_pkcs7_conten_data {
+typedef struct mbedtls_pkcs7_content_data {
     int data_type;  /* Type of Data */
     size_t data_len;    /* Length of Data */
     size_t data_hdrlen; /* Length of Data ASN.1 header */
     void *data;     /* Content Data */
 }
-mbedtls_pkcs7_conten_data;
+mbedtls_pkcs7_content_data;
 
 /**
  * Structure holding PKCS #7 structure, only signed data for now
@@ -162,7 +162,7 @@ mbedtls_pkcs7_conten_data;
 typedef struct mbedtls_pkcs7 {
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(raw);
     mbedtls_pkcs7_signed_data MBEDTLS_PRIVATE(signed_data);
-    mbedtls_pkcs7_conten_data content_data;
+    mbedtls_pkcs7_content_data content_data;
 }
 mbedtls_pkcs7;
 
-- 
2.53.0

