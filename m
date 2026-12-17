Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0E7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ftE3Y+z6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QWrT/PoH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1954821E2;
	Thu, 17 Dec 2026 13:31:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id trkT-CPipgJz; Thu, 17 Dec 2026 13:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C2B48821CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514271;
	b=gZsQhQ0ZbCyQty7IyuUXCDCM+zE89qld1J+lHxYq7KgXGem6R0bS/at4vC0USQQsFqlR
	 xCVY4Q/ynDOEMwo5jW1kAVzMAlomK89ognhUNtfYqvgW30Q+/E/Qwk/wMFcMsGOGspcy+
	 qIqkcLpLzG5hO8+KWqdvRx4ay8Zl8sBpkj0BIK3fB8cuY4B4Jb6AIS027GBU7bPWoLtWg
	 TInuWzmwWtku7qUF7X/Wi2OwIebUbvDuCH0rGFaBSW+UGTbJOOtGfS2bsfAfhtYTUcQlP
	 f2DtRFJawfbmngojIp8tahAdLET5IuHYbmCXxbMMxcMV/7QMz494JlFFYOyghZtXGxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514271;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7TJSJSkW1Hm8Ia9DvbFVNpIE3dFCPJ7v4NIaSmTf/uA=;
	b=d6Jgd5wA5UdPX2RHd2sdl6bfdfLLGGU+24yxMGXO+czv7Ul6itsyRjjrMKuY5zjzKQKa
	 HQTjvNuQDQaCDPKsaAqCXr7dv3EYu+VCvZWKJY4t06zIErJotbumoU9wipHl4l4KoZxOo
	 66sYBLZwmvfM6nH/PzaI5cbNMHhfz7BH0XS6KSsJ0NfkCR/Es7ZdVTYGqgmfFjCwr9uuy
	 WM6qFkMVCdfXBGTdGLrfTT8nWEJEtX8H0ZRYeirytBIF2M/5Y6jgm5M7DpKc8uz9qGLDx
	 q09Le7YhCxhBKlW5cslVJaat6YZB79X2ejuPR5IfR0XddZg22izkmsEzTxbMW+UfHCA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514271;
	bh=7TJSJSkW1Hm8Ia9DvbFVNpIE3dFCPJ7v4NIaSmTf/uA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ftE3Y+z6Mv5B28COUaIbLQc7DgQsQyLdRyrBJFyUh9ft6U33UBaFcychL1n/PdsUA
	 B/MtqflopTe2F0iG9Y+da6USy1QB4lt/xPuaTMDi4TIw7ielUZHPTccfvwtcdETFRE
	 r0zgk1EKM1VJmtLDXcCLxwhgfDSSXKVrRvxAf52meadYldAE9kwAn3O8xn7Nj5nEQO
	 vCicavxeS9kIQ8/ZVyThPmopN6Uqz5Kk2+iaROv3go/hFwkaFFcuSGOl6MG30KaMwq
	 aPJW5XSaN503xdb6lbmzeZOzWPKaLnW7Qx3OAqYJxqwb6k+e/0TCdoBDgQKCVY9nhe
	 sOkbNOhc/dqIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2B48821CF;
	Thu, 17 Dec 2026 13:31:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73CD5D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55A9A60EFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6PwLYkiYHJQY for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E7ECE60ED7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=QWrT/PoH
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E7ECE60ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:12 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c558d76a3fcso11299166b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503831; x=1798108631;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7TJSJSkW1Hm8Ia9DvbFVNpIE3dFCPJ7v4NIaSmTf/uA=;
 b=QWrT/PoHIetqNVvBYBgXIp8pYRFV3AsNFDgNxw/7kOr7Gq0VQZCcbnWZXaN3IL0+lq
 4w68aw1NFpHeViqJUmqd0gU73+v93HSAl6CV3zXR2rMaYtFMVZUszRN/UcaPTPU5oDHV
 kJz1nSOO2yvs8heHk4k//OLzxYlQbFcjAXk7EaZDgHw4HxIzkEmjQZkA5F0woVdfhAMT
 TTMxweVJnvFxpKc1LjZUBHVyZzNbwt1gps4Na88OtwnsgXCmYmhiRvsRuU70hwB3pnmj
 NssSxzghkpeo5DP+itRsl4ZedpGP/9WOv/QYOB8rWrWxe27Hfsd8zShTS1PY8OMloPZd
 ahvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503831; x=1798108631;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7TJSJSkW1Hm8Ia9DvbFVNpIE3dFCPJ7v4NIaSmTf/uA=;
 b=sRTiE79IAAIk+h+2oTkT1zN2yl7X+FYRFP8PGC51Wd2EfEm1a/QKx25zjjOfcT/v5M
 c7NMgUqdOSaT8gUs4YJW2Ua0vdesKMwveU1XjNYtSi2Wv1Vp93xjqmNDZ+ys3G+bHFjr
 +ZT0EQMkHvlqpNmFfdaihwxna1p0pOUUXdTlid+E1BFQot24/yWns0IlJA0sj97pExTM
 VaAveTIMIAM7Its1kp5t2ve/vSNikfbPHsTGF6+K8XK9q+2OnuxiB5OVC3IgT/GEJInR
 HHaY5hGNRV2oas3DFj8tanEkFIBMoCjnlRS4RDTm9QCV6BNAKs6KC8nRlrV+I3BD4abr
 defg==
X-Gm-Message-State: AB4q+uEz/3uvlOwz/EMn9U9SM50qHcFuHqyZo72nOMt7LXhVbvQ4Yml+
 L7u4OI2kfTaLg7vDugAh5bkvluLmN2fwbLBjkeu6KByX0adO6oLSIhBsc3uPNGHGGKDhnL9lQ/l
 iyXqQ
X-Gm-Gg: AZFdTZfiAVS2hmJklVh8zug5Tw1cnTr9iWviWDtzgN7dFjtNJ2ApVvTNFdH4XbOiVhc
 T5LwIxW6dkxnPD2FURd+G+vH7n6Bw3WW/VNT2UvSHFKue8t6AY+rtytNjLUGq/mRsBjgjPoDope
 bmJwlUxGCvCxW4k0/UT7bWQFxZovOq1urkiuNedz++Vef9gvuBZWNx1z8hsPQvKUSFlEeN+fM+u
 2YTKdeNmzKWSQozh0dfbgsXIn9hhP0tW/FP9xpvpMDPQo8sz0JBZVxb2owXRtYCRb3PhhECo198
 GHFUbJjtVo8wQzgNmIQiRjY3q8CLIPz/e1avugIxP5awWF/B/VdPV+TI+j8FVA/rKzaF7AQf2Ue
 zAaMSzD7kUcpe3dWrsHgQvLYRoO2GvFtA88kmP2qQEnEqiXUasTcc5wflvJCAYBOBlbqKvSKjNV
 0bYNxLsYzHWyXX71u9Y2qipmLKi3m7vi6TH7u6HR3DOtpf44bPUv775kEFUrysxHZfxIsNVnsLs
 5AqKxVTDgM4KIJrr5hlP7IwcIKq/KGlI8FX/HQf2byPyckB/wxxTT9F0Y2uwjrDV48OINi9/D8X
 M/friiEF+sEbglhfLkFQ25mlqeRSHVUERMhThHRPeEkGi9xlCqIiYr+f+rRZQ7yANdLuXAiCLU8
 AdTQhecmeAg==
X-Received: by 2002:a17:907:b9d8:b0:c55:9192:ebc9 with SMTP id
 a640c23a62f3a-c56a36d9b69mr105524666b.3.1797503830534; 
 Thu, 17 Dec 2026 02:37:10 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm158782266b.83.2026.12.17.02.37.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:10 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 00/16] lib/mbedtls: update to Mbed TLS 4.3.0
Date: Thu, 17 Dec 2026 11:36:37 +0100
Message-ID: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series updates lib/mbedtls from Mbed TLS 3.6.0 to 4.3.0. In 4.x
the crypto code moved to TF-PSA-Crypto, and PSA is the only crypto
API. TLS 1.3 comes later.

It is an RFC, because first we need to agree on how Mbed TLS comes
into the tree. The whole branch, with the subtree commits that are too
big for the list:

  https://github.com/roxell/u-boot/tree/mbedtls-4.3-rfc

Subtrees

lib/mbedtls/external has three subtrees: mbedtls v4.3.0,
tf-psa-crypto v1.3.0 and mbedtls-framework ced31491c5ec. Why subtrees
and not a copy?

- 3.6.0, dts/upstream and lib/lwip are subtrees already.
- The next update is one pull with tools/update-subtree.sh.
- The U-Boot changes stay commits of their own, and a pull keeps them.
  With a copy, someone has to apply them again by hand.
- The scripts for the generated files are in the tree.

The cost is size. U-Boot does not build most of the code. If you want
a copy of only the files U-Boot needs, that version is here:

  https://github.com/roxell/u-boot/tree/mbedtls-4.3-copy

The build makes the generated PSA and SSL files, so it needs python3
with jinja2 and jsonschema (patch 15).

The patches

  1-2    riscv bswap helpers, drop the secp192r1/secp224r1 vectors
  3-4    update-subtree.sh and .gitattributes
  5-14   the PKCS#7 changes for EFI, one commit each
  15-16  the Python packages and the port

The branch also has two series that go first: 5 fixes that do not
need 4.3, and 4 PKCS#7 fixes for next.

Patches 5-11 and 13 change Mbed TLS, so they should go to Mbed TLS
too. 5-7 are Raymond's Mbed TLS PR #9001, which has been open since
2024:

  https://github.com/Mbed-TLS/mbedtls/pull/9001

8-11 and 13 are mine. I rebased all of them on the Mbed TLS
development branch and added tests, so I can send them to Mbed TLS on
top of #9001. Raymond, is that OK with you?

Known problems

- EFI secure boot needs an RNG now, because psa_crypto_init() fails
  without one. I have not tested this yet.
- 4.x has no secp192r1, secp224r1, secp192k1 and secp224k1, so a FIT
  signed with one of them does not verify any more.
- U-Boot does not need PSA_WANT_KEY_TYPE_RSA_KEY_PAIR_BASIC, but I
  have to turn it on. Without it x509_oid.c does not know the RSA
  signature OIDs, and a normal CA cert fails to parse. I will ask Mbed
  TLS about it.

Tests

This series builds sandbox and qemu_arm64_lwip with no warnings, and
the test/py tests for EFI and networking pass in sandbox. With the
TLS 1.3 patch on top, wget over TLS 1.3 and EFI secure boot pass on
QEMU arm64, armv7, riscv64 and x86_64, and on a Raspberry Pi 4. A
Microsoft signed shim loads in sandbox with secure boot on.

Not done yet: a world build, a size compare and a full CI run.

Questions

1. Subtrees or a copy of the files?

2. Make the generated files in the build, or when we update the
   subtrees and commit them? With the second way, only the person
   who updates needs jinja2.

3. The commits between the subtree pull and the port do not build
   MBEDTLS_LIB. Is that OK?

4. Is it OK to carry the Mbed TLS patches until Mbed TLS takes them?

5. psa_crypto_init() is called in six places now, for example in
   wget and pkcs7. Should we call it once at init?

6. The port changes altcp_tls_mbedtls.c to use PSA and not CTR_DRBG.
   Can we keep that in U-Boot, or should it go to lwIP first? (Jerome)

Cheers,
Anders

Anders Roxell (13):
  riscv: add __bswapsi2 and __bswapdi2 to the private libgcc
  test: lib: ecdsa: drop the secp192r1 and secp224r1 vectors
  tools: update-subtree.sh: add tf-psa-crypto and mbedtls-framework
  gitattributes: keep the Mbed TLS subtrees as they are upstream
  pkcs7: skip the unauthenticated attributes
  pkcs7: fix the value of MBEDTLS_OID_MICROSOFT_SPOPUSINFO
  pkcs7: fix the typo in mbedtls_pkcs7_conten_data
  pkcs7: use a public enum for the content type
  lib: mbedtls: map the PKCS#7 content type to enum OID
  pkcs7: add accessors for the content and the authenticated attributes
  lib: mbedtls: use the PKCS#7 accessors
  lib: mbedtls: add the Python packages that the build needs
  lib/mbedtls: port to Mbed TLS 4.3.0

Raymond Mao (3):
  pkcs7: support MicroSoft Authentication Code
  pkcs7: support PKCS9 Authenticate Attributes
  pkcs7: support decoding multiple signer's cert
