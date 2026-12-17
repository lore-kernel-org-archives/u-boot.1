Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E370A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZgTQKIGy;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ynZpaZ+H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD9AF410A7;
	Thu, 17 Dec 2026 13:31:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5AmZ_gLQXR9; Thu, 17 Dec 2026 13:31:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 62BFD410EA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514288;
	b=LKJJWu9O/WfmLbjbuZZaB8U5ViXxGMaa3k0wxeJvTlaydYyBThFCa3uBCwNor2ORCMNH
	 8tbsCKQ1IKGrBkUEUWAhUC5/JuKwSgU+D6zyRy89lnAOlWAo3TC+nCKkDjf22oMMoPbi3
	 ouV0rzVjdzJ+kfoQqlqv4gYyw44KJtBMe8VcQEBH9gis7boAA46Br9rfGihJ06keO0K4K
	 AZgviTIcvT91Oj4PYi7IfPpsVGwoanNSB7dFh4nTaZI2Ldb51LxSixcYe8n4DRL8toScX
	 JHs2qCNS+qlCToU3NdOrjC1WJAEGum2kalkpmVblLxxdfy8aEbjG+OeeCG8xcXVKtmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gFeKVz05diCTwt0vJ0dI6Jt2+CesZ3q+Pcs8phddNXU=;
	b=Gl2WsWgoifazVEe4Eq6UpJA1C4S+c0ni8emJTcpNeRV9Ldt1BcYn79HU/6Bda/gRSnQc
	 MpDwKWTJQPo7RvmTWuAsNyKibAFsCMKf6DdYrwrb2QrOSNsHYslqmoG+ql6xkkTyPfkhw
	 aufWIg0TofJ8qAdTyVhnvZyCuAOZl/OF/xnWnI6xV54Q7yZzqCtiudWX2J65wtX/3dAoS
	 867zjtZytzy1WiTZwACL1aGXMSbhLureTfOU7h1uV6ohF2yWSH3vg7ub2mBjXkBJYUq4X
	 LJk/rzzZ9cmbjUNmlKlghx34gb2WTbqoHdXUMwgKtp9DP0ucoAk8HuQ3tNW5NW5F58A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514288;
	bh=gFeKVz05diCTwt0vJ0dI6Jt2+CesZ3q+Pcs8phddNXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZgTQKIGy33FYdIB/64DGlWXAjAoVXh+lU4TSguobsyBiz37tXVNhOwoBpLgtVeEP2
	 L2M4eUEnOBOEuDD80FDRDJKJvbBcZheQWoBwlrr80xKJLPJeDwNw2rsJTG/LDoiHvM
	 bf635MHdosw7gGePk0eOPf/YilXOprwVJoJCGVDjzWQqSVkWqnX0J0iPgQRRoss2ws
	 Jc6BRV5AiixZL4d2tTIdKww3yvpRN9Zd5uj/Lf5YD2COb7aDUwsi06QcYZzIUOxZfq
	 YKsJvBGBbDP2kQPRge6QvFyhmGYN6dJcZK8KrNE+8ZGPvkh9crbPmqFJTNZDi23sM/
	 v7cH5FqAqufyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62BFD410EA;
	Thu, 17 Dec 2026 13:31:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BB6EE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9960F81F65
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HINI6xJCNhsa for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B451881EE9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ynZpaZ+H
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B451881EE9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:19 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbbe954so57190a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503837; x=1798108637;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gFeKVz05diCTwt0vJ0dI6Jt2+CesZ3q+Pcs8phddNXU=;
 b=ynZpaZ+HXte0q/ocUsKc1jyUol9DOuvJBYTiIKZwrdA+CKdq+sD8VzC9lrO3xoQDlN
 AnelP6fd+Vn1vvjmlSTOU/mTtUH5wbKBAxT5tIg1glHZEaQZeueTKFAQsuuSUjTi37jf
 UkqNoc1kPxKFtU6ACBv9MIBBmSmev100uo2Ko2c4akgRl+31pe85z+P6mIrslw2TkBBu
 J6aR/SQbVGkY4JbQ98SvCaomCKsReJQXewM7hmFNDoAYYkOgY/q/Zp9MSBEOkzSDFslM
 j56kkWVCHNwuc5QX8ohUmCEh0hT4GmlqaPXjXtOQ7RN5fr9WceKDsChjUAKwcJkZfhpi
 f7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503837; x=1798108637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gFeKVz05diCTwt0vJ0dI6Jt2+CesZ3q+Pcs8phddNXU=;
 b=hhNxjfNVDOz6t8nF0DUd/HOzSUeKmjZYa9pusmvHr0TvuTRAqUOWMFH+TINSE7UYx/
 6QPZoy6oKaitngnA8eSV4dMSUGruD6/fhNPvDQNSWD8NzBVQSVxDoBua2ZkTaUa5j+a6
 o3u6ssHtY0hQnEFU4B82rf/hp0TbMAwWmXVz4tOuvbYiL7uhNYIZYAch7D6nooHg6z8h
 1509mwFa3jXqUdKV7OQ5vtLaDUAIK3ExhObMFYQAulPXa8skBRimsXyfItgBzPZCgDu8
 6BqiL6hWw9TiMM/tf6bEaTr4LQKzJdwLwl74RxBCgmnw8kXGFM5bVIiYgWFuox7F6sWk
 vsLg==
X-Gm-Message-State: AB4q+uGTBOndND0tRCJMAJifCuFxTXiwxyDijyHeSBoQE0OEjf0GEELR
 t99j3F5vh/3dLjgCBMaxB89GyCmwc/FfYa68iiTLYtRbdf7j+okZdFzF8hNM73RcjVlS8yTxbab
 G1j0Z
X-Gm-Gg: AZFdTZeSeebF1fSuMpwVM5QhLsy2dNuqhilnnqHknrdJ0xX5JOURo7bF/7bxw7uWds1
 BJgT0vaSVbt2MFScZAQmFKG9Sxm28hckzCnSt17sIXs2M3VmiAUds94uRHvgPKGJ+IPT47RQ5ao
 UJGNk+xdQC+OQ5UNKdMwoxB+8hbonV49/ZHPriMHH7pr5XObfaglUuvldvWqFp0ruHX0LE/lMv8
 9NmVXoCjCqjhlxQMmplwF5b1f966f4Igy7u9e1e2Yl6PQffPSVFlTRsmW06LHpNiMVzNUi/YB8J
 y4U4WsHEE0gSWQX7lGFYOwRqWbO8yQXuDCqTQtl5/TzJJx35yzYIEeinaJpUJzvcSTEBfJL99cE
 CC5WPERqc2/9df6N8A4SK3nlbwUIFgtMJv/xkhuD6O23KakhTIy56Bd7yJnKcq0MKy5OhsYRFcF
 L4sYFQWBR9iKOcgDWm/N4Xf/iQWZG2AVBYUgOzCFE1U+3l0cwZtGxdeCzGTa/oj1xy7ligxbG1y
 8F9R4mgrNj9dgfxA7n4NwtqJ0cR5G3MYV3yOErhT4GF/8hGOp+i6ABorl+TOKBKpVetYnykxkKy
 +Iokjq9keVu1Dzcqa+rNRMWrpJAPTP3f8kqvnt5bY4YTc2fCu8NqEkqztUxqvwMnI7vTyZpdSOd
 G9i5hew5TEA==
X-Received: by 2002:a05:6402:c51f:20b0:6bb:3e3f:2cdc with SMTP id
 4fb4d7f45d1cf-6cb34ba2b50mr833992a12.2.1797503837273; 
 Thu, 17 Dec 2026 02:37:17 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe82325asm2042470a12.13.2026.12.17.02.37.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:16 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 08/16] pkcs7: skip the unauthenticated attributes
Date: Thu, 17 Dec 2026 11:36:45 +0100
Message-ID: <20261217103653.2814395-9-anders.roxell@linaro.org>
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

pkcs7_get_signer_info() fails with MBEDTLS_ERR_PKCS7_INVALID_SIGNER_INFO
when a SignerInfo has unauthenticatedAttributes. Authenticode signatures
often have one, the RFC 3161 timestamp. So a PE file signed by
Microsoft, like shim for EFI secure boot, can not be parsed. This was
reported in #9001 for explorer.exe.

Parse the [1] tag and skip it. The signature does not cover these
attributes, and the parser does not use them.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/external/mbedtls/library/pkcs7.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 99656891d9b2..f29447f0225a 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -395,9 +395,16 @@ static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
         goto out;
     }
 
-    /* Do not permit any unauthenticated attributes */
     if (*p != end_signer) {
-        ret = MBEDTLS_ERR_PKCS7_INVALID_SIGNER_INFO;
+        ret = mbedtls_asn1_get_tag(p, end_signer, &len,
+                                   MBEDTLS_ASN1_CONTEXT_SPECIFIC | MBEDTLS_ASN1_CONSTRUCTED | 1);
+        if (ret != 0) {
+            goto out;
+        }
+        *p += len;
+        if (*p != end_signer) {
+            ret = MBEDTLS_ERR_PKCS7_INVALID_SIGNER_INFO;
+        }
     }
 
 out:
-- 
2.53.0

