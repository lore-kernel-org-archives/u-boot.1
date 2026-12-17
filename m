Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D62606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yhjUVyQh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt+j5NH4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE02760F29;
	Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rq5wDlGzNs4; Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 08ACE60F8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546409;
	b=MRTctEG64qhRPoceBBT4exN0W1s0vdX8qVvFcqoVFnHw1GtT2zTR+YU9JUPCVIjpWwKJ
	 thzP8LFX7uzZySQPABKYtdJ19JSxsI1kuW+iASwiLbh3/P9LzhjDniXYyoy3HGQYarl3M
	 20G/gJxvjMJQ+edC/+rFjhB0Y52F/VSgAR+ZKa9tCEP5BdXa0wpSYtjMwKMC6wuWdNEZl
	 f6FQzeEXOusNG1Pa8+dggWhhNlnJoLWUvEVrQUtS4SyiPh1kn+HUYY0lPKDNi07DUXVw9
	 8dKUMNsmUtUmjA4regjIlt2Ydwllxn9UNc0GkQ2Qyw+/ikN7i96RFs8d/A/hwihfPcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Fufa98rksRM/303Q8EOEseS3zfd4xU5doW+XJq0M/7Y=;
	b=OkFKI3sxWfS3ltCRbP27+zeEro8SWVn12+iMR15IqTgdHDe2mtunVn94vUGvbmH4iIrh
	 qEgXecDzteyk8pJ7aAKooNq4K2KbowwnwTfR+R34Ws3WdSeziln2kRGIQIUpSBV78tGR8
	 YN1OOVrU25Fq3rOGVcmuD6bXAVhskmwPubB4pWtjapqXgV8cjfwtmr1mi/D4JipE3WFJ5
	 lrtYaRkneBKCICYcel5LgtP5YzaxGlHwE5B88sBt478l6xZZJnZbqA2lM7wODxxYouYK1
	 RPKjxi6uAJ/QY8Victj/3vWD+vnfwwBQo10afHnQGznudH/9GgFJXTi+DP2D0i2b6ng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546409;
	bh=Fufa98rksRM/303Q8EOEseS3zfd4xU5doW+XJq0M/7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yhjUVyQhMGPF6euP//UhyYnQ1iGhB0IpsrSm/LKI4Xe8/i2qdNYP2fSIZwdt9OWX4
	 0+EUbrjOaT/0dluvRnIahWvClBxt4yZAirEa0DarAP/V32hLYOkx/yWQdXwoTCkVhr
	 h4bj+DDugaqyfagV2eEit6/Jc5+sTMiKXjvJ2aNq36pME7g6qnOfkSuIbQLGHQ8cVw
	 ok0FIg/FXZTIqrb1TgDbcXJ1rQDTn6pMrV/RKf7strco1uMTj+/GJsylSCd5Btsj7H
	 CU8t5TV34BCi2Y1wdzkTV4aAgT8XxMhX0s9XLZCG43/wqZ3UAJhqAno3rx/fg8mwVN
	 v6wvuB+VTuVSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08ACE60F8B;
	Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8960D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BF1FA40D3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xs5hMreoYFDC for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 12AEF40D3B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zt+j5NH4
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 12AEF40D3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:46 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-94c649bfeb0so122386985a.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546406; x=1798151206;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fufa98rksRM/303Q8EOEseS3zfd4xU5doW+XJq0M/7Y=;
 b=zt+j5NH4xc1l0EHOXjqe2kmLc5sIbR3PjHz/U+4f7ttEpCGKj1NQLgwdfIQbDOZCpr
 /MOncWW3aF0EBGjog4Ey0oMY/P7oZRkU6bb+Z+oA8gXQe9o6BmLxxswCd/Uxa7qIPYvG
 d+nr5wnroSW83zH0dhwX6M1bndKcyCRokF7O4Eiu/Yjr0wWuGPPeViU2irn+Bx8zS/WV
 8HumV0mG5g6xGrB0xqPUqKrOh9Sb0VmqPcDxZ6SExbT1S6HBKWe1yoKrTsTrMBtJ9Rms
 TGKmER2lBun7A8CTqvRSW7pF70kop+1q1a8QIIeVEF1UBvT0kZXD314PRcEtyhqRE85o
 OerA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546406; x=1798151206;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fufa98rksRM/303Q8EOEseS3zfd4xU5doW+XJq0M/7Y=;
 b=jDS9T0aVYpzUrYE4/Qu1+r/6jS3+AjCoQDTOasbiU9gQwkOpZOXjza4kTKG6L9uodD
 Sbzy/uAoep+SY6R8BaxEN5AlqogSZkYW+k6X+xOK16XupjUGA1DiSUup54we8cGqBuws
 bUz7phIFUKLWdx1R8BEd4UQICrROaT00DHA1o2riGIga86502wTavNUXhZpdiBdHQZkD
 HEm2Fvlhyv14cUt9EqYMbNQuzPxJxanUdqMovkUUW5nqKNG2q6cgyYTnYiwgcha3+Coa
 F1Oj52TBYT9Y2YbA5GtcFzdtjX3dK+emYh+JgsiGG/A6T/mTenqlXBg0o357RH71zP9Q
 GMeA==
X-Gm-Message-State: AB4q+uHLjJ28VJLSIJK+mjDZ3VmYayxMTbi26N+fkys41Wxgb0H3+LNQ
 XK/DMKyml++eBnMS1Nevm6em2dWR4KmP6uuN1Tg0iI9RVT7LIGltQxJ+xO7T3w==
X-Gm-Gg: AZFdTZcCaAD3ZDmCREx7S9VkQ+1eqPRsM7X+/4D5Zl9oeNQiDtmCcCED3pJ1g0Zrnq+
 9zccv4/jfxgM8mY4CGvbWybbXiiTnxX67pVh5EPdrNRfQkLsMJ8mbMJUzCQQYCRqHjeK/rY8ZMw
 UcUDgg8xkpWgtPbukB1a9Ffpfh84mvuB6Ee+lT8UiDaSfjIpdQWiwSSMgU9S7w+j9coSk3zCGbC
 puc7bWms6fxkoit7sc5w+/J6thJ70FYEbNPt3eQlm3cV91ec+bC3D8U1mbWO86kj8S/9bf2NuRf
 lm7H6K+rJW/lfSXwmvt5h7MWVkk7oinRgSV9Tfh35G1iAJp840WWfNnL5cVx4vnujh3SQ1nLaks
 s+tMl07iltA4EBRLDY573KbUjHz+DaGftRr2d94HMfLw3Cb+V3rkA5/JO/ypYF70spg7lITkCDY
 RtJqookUUj7McXweJFP35Qy97F+JfwUBNY43UC4vPRWjIxLIiVCGSxPfCHlODoA9a2huMJl9MnN
 6XNzQilAP9FxsMNw/4JNSzPS2g9+ECAdBqnrfOSm8AyViQ6xuIK5K1FbTYG7DbbIPvdKY9GuBwp
 Yvz66CSn9vhVgw9Vmo2TTsRWM+5ou8w7lMlQxgfVumluDt1znTpCDqTZZlQjcLKxCuOOiQ==
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id
 af79cd13be357-94f12d95310mr639270885a.65.1797546404246; 
 Thu, 17 Dec 2026 14:26:44 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:44 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 16/25] mbedtls/external: Expect successful parsing of a
 certificate set
Date: Thu, 17 Dec 2026 17:24:13 -0500
Message-Id: <20261217222424.834621-17-raymondmaoca@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Carry 6b0d26caf11 forward to the upstream test data layout. The
fixture now lives under the upstream test framework. The parser
accepts its multiple certificates and returns the signed-data type.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../external/mbedtls/tests/suites/test_suite_pkcs7.data       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
index 381bc5238b9..1c1a8f2809a 100644
--- a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
+++ b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
@@ -22,9 +22,9 @@ PKCS7 Signed Data Parse reused object from multiple signers to one signer
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
 pkcs7_parse_reuse:"../framework/data_files/pkcs7_data_multiple_signed.der":"../framework/data_files/pkcs7_data_cert_signed_sha256.der":MBEDTLS_PKCS7_SIGNED_DATA
 
-PKCS7 Signed Data Parse Fail with multiple certs #4
+PKCS7 Signed Data Parse Pass with multiple certs #4
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
-pkcs7_parse:"../framework/data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE
+pkcs7_parse:"../framework/data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_PKCS7_SIGNED_DATA
 
 PKCS7 Signed Data Parse Fail with corrupted cert #5.0
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
-- 
2.25.1

