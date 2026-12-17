Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4EE606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GXbaTK+4;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fPeUP9Az
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0448B80C74;
	Thu, 17 Dec 2026 13:31:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3PSKVOywxj7C; Thu, 17 Dec 2026 13:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5813B80CCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514296;
	b=fblhoZJkCaDhr4ouyDPAjy7Ak92aIIoUiUEWGbKcgdeYsZ4ik2rSREyiIUBLvxD9ONBg
	 tIsmTsbT/Kk1Jt6Nv1XxeySy9Dq645StxmXWtTyWLU5LlclOzO00fha2VkFJBEDl27kYn
	 bA9HxISHo5HgmOQGxwvYgtaGT/Gxm/4sbmHUNgLBQZmis41cPo7glyTjupMEVvimbikPY
	 I0jgJxJg9s97zdeiSzudFeMMDpWMpbR7YFzWuhRLHw6MTgW29d9itrj3A8oVRjj/mJ6k0
	 /d1Y9OMew5LshxFPwMP2tqiGCJCioDpursxfCqDJkqKSEsMta2gdS6ESPbfd4c7xe/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qq0QqGOJma2E1ewb26rLMbiPSgsYXPRyxs+5U0n2pZ0=;
	b=Bu1KADsyH6hSuohx/IG0wwjlk7Xr6xuFr32lFkaX0eAHuojZ1hk2PRD9RFpyWYdWqTsS
	 kKHwBKWQ2KI9t5GRsbGn0wyMarMGWzarwbK9gWvdJnbdP0rAOKrtPVORCHD5InD9QbadQ
	 dcj4gAuThWJ03NZNbe9uf0J21/3EN1rAnZzPCVqhjccdRE93HPdf2Cma63pe+zUUOtrti
	 TQ2Uquf+NPNVMkAlLmjNJrsBE5w6lYCmCNqwHgtGNT+bpcGWOjupsiq2KAL7fCieMPDMK
	 FH1B+mmDM7R6oZYql+rAWNKqYKvR6fO5kzVQT9xEFr0VphXXcdYgj4qDJezoTI+3d6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514296;
	bh=Qq0QqGOJma2E1ewb26rLMbiPSgsYXPRyxs+5U0n2pZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GXbaTK+4A1bjTuvjqZq2OTMf8/kO2pSql6CeVXJt9MhG6zssJI2KAKxFKmhgIruK0
	 OTFLBcvWcRWvlpIIRv7eTuSn14+lGHXZvFcngdvmUYWCVQc98+yvV4ai22U4mCe7tv
	 eM5JbM9gOFGxNebhZBP91N8gTW/bODRzkJBI3nZGtEdVl1dccuUy4QQpOTPAo8a2QW
	 hzgOdW8D0n/LBqNDh7ZXuf0EZLywh+Xsja1d27Q2b+lAts2ce8irHoryC6ZbOu7EeP
	 q31nAkVD5BmkMWrByHo6vYvkmDScOQhN3DPRJU1GK2b8Om7904dTJ9Ro8P/pbHPBy2
	 y0e9VOJM5w+Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5813B80CCE;
	Thu, 17 Dec 2026 13:31:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6428A111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 561E860EDD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6i2f-8Tg3k3Z for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7845560EF7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=fPeUP9Az
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7845560EF7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:22 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c565af87cffso8262966b.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503841; x=1798108641;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qq0QqGOJma2E1ewb26rLMbiPSgsYXPRyxs+5U0n2pZ0=;
 b=fPeUP9AzvvmqfEqeEl1sf3GIAvOk/mY4SprZD9yuG3SXRxKUhHCQaSh9ecFkxEnp/J
 vlJH0RBgmbWpDzPEWC3+YWSrq/3UFQ2YO2rtjx4/EQrleEVnSNsaLo+PgiNkTL12R5ot
 UW41XnXksFtwCfDbNqYy1U+cAmizvPoUoCs18WdSMKhjhuCxwSkvH9xhpx39jZimVx8U
 YMHI0n0suFhk2wR0UxGad9fBC3WaYOJAmH8jyWqDkBBCA+LFW+mtGOgaHAZ5QLNTATsI
 85LD/nwuU67lqaiFY5rg0ogr+2KehdaLjR2loEwe2cw3fNypbWtB4Gykcl6MeaozTK8M
 5fYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503841; x=1798108641;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qq0QqGOJma2E1ewb26rLMbiPSgsYXPRyxs+5U0n2pZ0=;
 b=WkGWdOo7V1WruFvKYDl9/DL3NGOb+uyeCyXh8/opaaN5xfQusK5LQ11aa/4Wg6j6un
 xEI/y989/0U8muDXFgmGN7XbYlfenpowkVcMUN4NCZd2a1Nfhen4WPinsHKTmaCmq55R
 HDX8EHHGEQdaXtC+8U0l339WpiiHnC/sCpLI+nciya+7vLuxVRFPjZECjOfKfoTWcgUq
 wd63f21c46JdN5BMEvU430SMe0DOp8qjRgM6r6KU1U2sZ3Jr18tSH1q+v7mm1OP+B/Dt
 zs1M7+I0/X5GprIsErW69xtGDz7dcAzzF7nZ+LpKRo+fMh7HW7s23uB3/tpgQOgXiv61
 zfEg==
X-Gm-Message-State: AB4q+uHlT35VwI6GYATYqbMIABAFkOvqBwpAtqvLE5kJAN9TXfpKfMBd
 CPjkd8dINv9ZitU7iREH+2sYiDF0NvWdB+PGDXog7mOOsa3ssySaMTm0l5lVfz7ae2owk4hBcme
 uNGJY
X-Gm-Gg: AZFdTZf6KyuH0RI7VJ+QaCcn4vPeobvHMrPMhDahWeQFJ85u94qozAxfpjDWXLJviZY
 N9kKJx0rWNlEcKBTDeIhsCN+sIiIzNfuQOSp/LbABN5S3TfmnqMvSwTgpksMGBtUfWgvgLCE9EM
 Qjgvn4dizA5qu9FOMTwfD6MgdnxOLm3UaHRkFE5VNnffSCqBCdCkTHB3t/O4qOBZKQCanbJFxO+
 2VccfYu/FyCc3pHm/WTxq3oVgTG4j6zRmiyGw17ftP+QeNjGTppZUdNoW84PAuukEjmwUc5RQpb
 Q5aidZDi3rXRBRkB+dezZWVXvFTtLO4XhtUSbHrWGl2OK3lQoJP7OkfRA4UKsp0wADHvSZobOjd
 WZ1fa+v5MjXfGfGhc2da/Mim7feRQ2EeHeF23PtZUdVPh/5oFmrVDyZZriAnp7FuCYbjadui6Ls
 d/+EhsIVjeZtPyyoeCNLqGEgc0PLMdRXbcqDvzzG6J/ZklOAWbkI9T1OtfM9CIrvQzuyhw8Yw9c
 sdOhMx7UH6nO9Fa913jm1Ps3ksOYQkbofxR1tTfktRzs45Aexk+p64huKIVo27jpuG8Mc99hzSj
 +Y8JmhCMyNeOryPv/JWd0XOncQj6tnaERHIOMeR34jpAMtWEnQE/JeDv3hGk9q8p1GefIxrQ/1G
 q5uB6Cj6BA7h2tst170UzKheFxZW3cKc=
X-Received: by 2002:a17:906:17c7:b0:c55:9595:3315 with SMTP id
 a640c23a62f3a-c56a36e5760mr92367166b.4.1797503840983; 
 Thu, 17 Dec 2026 02:37:20 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ed0da1sm163740566b.61.2026.12.17.02.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:20 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 12/16] lib: mbedtls: map the PKCS#7 content type to enum
 OID
Date: Thu, 17 Dec 2026 11:36:49 +0100
Message-ID: <20261217103653.2814395-13-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Mbed TLS subtree now gives the content type as
mbedtls_pkcs7_content_type, and no longer as the values of OID_data and
OID_msIndirectData from include/linux/oid_registry.h. That breaks the
callers of pkcs7_parse_message(). They compare msg->data_type with
those two.

Map the two Mbed TLS values to OID_data and OID_msIndirectData. Anything
else gives -EBADMSG.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/pkcs7_parser.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/mbedtls/pkcs7_parser.c b/lib/mbedtls/pkcs7_parser.c
index bf8ee17b5b88..b199a8f25e27 100644
--- a/lib/mbedtls/pkcs7_parser.c
+++ b/lib/mbedtls/pkcs7_parser.c
@@ -224,6 +224,17 @@ static int x509_populate_content_data(struct pkcs7_message *msg,
 	    !pkcs7_ctx->content_data.data_len)
 		return 0;
 
+	switch (pkcs7_ctx->content_data.data_type) {
+	case MBEDTLS_PKCS7_CONTENT_DATA:
+		msg->data_type = OID_data;
+		break;
+	case MBEDTLS_PKCS7_CONTENT_MS_INDIRECT_DATA:
+		msg->data_type = OID_msIndirectData;
+		break;
+	default:
+		return -EBADMSG;
+	}
+
 	mctx = kzalloc(sizeof(*mctx), GFP_KERNEL);
 	if (!mctx)
 		return -ENOMEM;
@@ -239,7 +250,6 @@ static int x509_populate_content_data(struct pkcs7_message *msg,
 	msg->data = mctx->content_data;
 	msg->data_len = pkcs7_ctx->content_data.data_len;
 	msg->data_hdrlen = pkcs7_ctx->content_data.data_hdrlen;
-	msg->data_type = pkcs7_ctx->content_data.data_type;
 
 	msg->mbedtls_ctx = mctx;
 	return 0;
-- 
2.53.0

