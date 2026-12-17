Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5C7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sdjnBvoT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwF95eKr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1867821F6;
	Thu, 17 Dec 2026 14:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KunIjZgJ9QfZ; Thu, 17 Dec 2026 14:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7CDF821F3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518950;
	b=frntizqvpJ9jbbenMmtO3oq/RY2+RBwnCS7R2nNC3nkj8LHb+ovAZBSZPCRclolLwmWq
	 FoXHR+mmzZVJatAJTfFjrlB/knAumx2+z1ULOy5+4EhEDK/9/XYlXpFO4Au+Ngq9C/TGB
	 1/uwOQeUjt13Oif412GoCrGKWlmYbpXM7ZNCAV0X+2efqzwnzfsUC/UiFVSvWHky1/17n
	 htomS2MWjIcIgF+UuwO2WGPf0qXN2rO77sKwbUs+l7exdtMIikYQAbEiuKR5qcHospuH8
	 yDGdg9UmUbNmgytH6tQo8hqu2L59KqdG8Vqgas2PZZigmWPX4t3cbb/zgGRe4eWjwkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uINM6fK5xpdIGTW0TH37ZfsIxV7ZQZAZKMKJJ6H7wlM=;
	b=VXwXKrf3KFTEJj6gU3zgBQu+c581LMz4fvI0vSWYdQk6STX4X/VKmO/urL3mn6d1VIVg
	 iNM3ZoSroSzkQGvKLrjKZUW9F/+wyhiI29VNOG6agwNbEzeQtzRvpquBbsbNdK5T4vONQ
	 ZyINdcDsnbyrwl2T7hTr4qawreqD8tl6gQDXNyCOWowBTgqtUXKdpt5aVZGL0dF9QzGyv
	 zvmAX0fOZ0L4h/wBZV2Lu5FRCS6N/DH6L00AD3jikih8g9SEJNzGzUjnNVOh1mPhW5Gdo
	 NUY2jdbCELWg5yFg5Akt4mtw/AjQuO0IkSXyjjBB6nkkffJFqg1BWnIBiGdbpXfo4kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518950;
	bh=uINM6fK5xpdIGTW0TH37ZfsIxV7ZQZAZKMKJJ6H7wlM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sdjnBvoTiz3sr059r7m9gtFqflAYsLy75Bswi0Qp12rtBRcKCDHr19144XIo6Ty5j
	 ofHP+Ja4WKfUC11gScCjGSXwJ5kZPJNAJQIDtJ20iSZpPprEpgVUl6BnmGEAPZQ7do
	 oBsDJY2/z5fUZ9P3Wckepx6LDxNAGnRTtRaN1aFXuRWSZxLw9Khqcyjmc2IYGlZN74
	 gFapQDzszgb6bdRf8A2V6SpGD+pEnETe+HEUxacR18XEjYUt0cuTtNQHsS6vjWaOhj
	 O4cb1Kvy8A3nQSV3cRXHnQneZyo4wL6bOddfUeXlEyPfhL0KYOFVzF7D+GsS/gcrYA
	 PuWCy9xL0xkPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7CDF821F3;
	Thu, 17 Dec 2026 14:49:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 29C8C105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:49:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1049960F36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CJml8UYLuMEB for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD89860B56
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2b; helo=mail-vk1-xa2b.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EwF95eKr
Received: from mail-vk1-xa2b.google.com (mail-vk1-xa2b.google.com
 [IPv6:2607:f8b0:4864:20::a2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BD89860B56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:49:07 +0000 (UTC)
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-5f19b562441so447334e0c.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797518946; x=1798123746;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uINM6fK5xpdIGTW0TH37ZfsIxV7ZQZAZKMKJJ6H7wlM=;
 b=EwF95eKrPJMF9cTcqqqailMyEDNtHFIwRKTaedbcT+LWyD4U9xe02lxY1CGB5fyJ8J
 NgWtT7UFKe1vluu95P9PQ3NPlHrzbDrMBrhMA/P3vIYH2eU2TuKpt5Haw+Y6WvlNZHsP
 yztiZY7S3ej+4SA20/nRgjtoX5BRzjqpLzYwxvuNjDqcsye1NCnbbTRYYHgz6Yp6AIhD
 BiFhT9jTHnRw532xuJg5cTjiW5gbZqNOM4HYx3qXYDPL24IBJJc5b2ckgJ963U7xmB5N
 OSQ8daQRU3aavcOj3UAKtJ/vzwc3bKSJH5MYz43vstEo1jue04ceJ2Fy+/b/Q0ReVOCa
 7lKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518946; x=1798123746;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uINM6fK5xpdIGTW0TH37ZfsIxV7ZQZAZKMKJJ6H7wlM=;
 b=tr5CiKRiSBEfUEogxZqdbyiZPrWt+h/8FKR232T0TFVKrzUgA3dy5neBm4xdfVkxE1
 33wHzKaT+y66U9w7GvT+SnLncqqd5OveLtk54UTuZ5tZ4o5oteAubB11oF0zaIVwbrIm
 +GW+BXKYW5f5CAg7aCJ7XNmcbfw6AdFZLGsMjDZgTT5JgtTDlDV4rL8aKTkg+29wVoTA
 oq05lH5Rde2h/oWVoRFX5jBrnuBZGe4fa22OOeT8tFJtoCp2OWyP7793kYm4BygZ+nah
 VdV/C0DUUjYml3M8VCzX2tU1JOpeh1uNCJ7F0bGQ0DCHtCvjW7GXLd6ZRR6BrrCNYIy/
 QzdQ==
X-Gm-Message-State: AB4q+uFANhO7890U9crfr1GknV2Vjds5eOs8+7ao0LW8STavFxdLBw9i
 zgD8fKh3ljsEF9W2u/Yh1GWqFzOHfee1A3/2Z1e7VAGawn6m+T0V1IlkTo04eMZzyDUaazHOOs0
 ChN0YIcOih3jcclSewegFvjRfRy/CmJ1jj3IW
X-Gm-Gg: AZFdTZdLeDJuby+p206x6epI2oDdxmymtBCTrXIcSvH58CYXUnLM6Beaqjbj1xKA1QF
 0iU0LdWGTIzVlEWQKRTxt0748+4KYgL/cODql+415j8WgdKWvGj9ZOGVCERB9w81u4b85bKC3hG
 Y0pEXCDWUxYN/a+UYHGhDCXlaSEoQwxjvuMIbuuBo/l5vsJFis8wWlNoSDtGpFZIPr7Hy1AYXQj
 qf5Oik4j4SCvX1kVr6uX9xrSShdijb/zb6XoPuQnGhA0eoxARkMbbmQQirsrH2sgRwU6IVJs5S6
 N68zB8gBgPpJjrIqXNoK00DQMnHFi0UAoHqIX9gaxDGaBgQPEvFqUyPtlot+aAhbZHeoCyncvor
 pZMLoc3dV/AJtRAgdhKJHWe9FGStIVAUsqytG+EbrzMYdRYjink/im3m+
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id
 71dfb90a1353d-5f1bf8fd13cmr942900e0c.0.1797518946080; Thu, 17 Dec 2026
 06:49:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Thu, 17 Dec 2026 09:48:53 -0500
X-Gm-Features: Aa3M54piuR7CHzPceCb6F402yVaxdFJKTZHvQcdP97NGN-6X07tQnJGXITslP-Y
Message-ID: <CAMDkj5zFYSWdZv7Ry2awYkQ1oOOEUJfm9VenM4NcYo58aJUnKA@mail.gmail.com>
Subject: Re: [RFC PATCH 00/16] lib/mbedtls: update to Mbed TLS 4.3.0
To: Anders Roxell <anders.roxell@linaro.org>
Cc: u-boot@lists.u-boot-project.org, ilias.apalodimas@linaro.org, 
 jerome.forissier@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anders,

On Thu, Dec 17, 2026 at 5:37=E2=80=AFAM Anders Roxell <anders.roxell@linaro=
.org> wrote:
>
> Hi,
>
> This series updates lib/mbedtls from Mbed TLS 3.6.0 to 4.3.0. In 4.x
> the crypto code moved to TF-PSA-Crypto, and PSA is the only crypto
> API. TLS 1.3 comes later.
>

Thanks for this RFC. In fact I've also been working on migrating
U-Boot to Mbed TLS 4.x. My series is based on Mbed TLS 4.1.2
(LTS) and TF-PSA-Crypto 1.1.2, and I'm planning to post it early
next week. I think my series addresses most of the questions you
raised below.

I would prefer to stick with an LTS release, as we did with
Mbed TLS 3.6, to benefit from long-term maintenance and security
updates. Is there any particular reason for choosing 4.3.0 over
the 4.1 LTS branch?

Regarding the subtree and generated files, I believe we should
keep the existing subtree approach. In my series, I use the
official release tarball to bring in TF-PSA-Crypto and the
pre-generated files at update time. This avoids introducing
additional build dependencies and the need to maintain a separate
mbedtls-framework subtree.

Another difference is that my series migrates the hash and ECDSA
shims to the public PSA Crypto APIs and retains support for
MBEDTLS_LIB_HASHING_ALT.

Given the significant overlap between the efforts from you and me,
would you be open to working together on a combined series once
I post mine next week?

> It is an RFC, because first we need to agree on how Mbed TLS comes
> into the tree. The whole branch, with the subtree commits that are too
> big for the list:
>
>   https://github.com/roxell/u-boot/tree/mbedtls-4.3-rfc
>
> Subtrees
>
> lib/mbedtls/external has three subtrees: mbedtls v4.3.0,
> tf-psa-crypto v1.3.0 and mbedtls-framework ced31491c5ec. Why subtrees
> and not a copy?
>
> - 3.6.0, dts/upstream and lib/lwip are subtrees already.
> - The next update is one pull with tools/update-subtree.sh.
> - The U-Boot changes stay commits of their own, and a pull keeps them.
>   With a copy, someone has to apply them again by hand.
> - The scripts for the generated files are in the tree.
>
> The cost is size. U-Boot does not build most of the code. If you want
> a copy of only the files U-Boot needs, that version is here:
>
>   https://github.com/roxell/u-boot/tree/mbedtls-4.3-copy
>
> The build makes the generated PSA and SSL files, so it needs python3
> with jinja2 and jsonschema (patch 15).
>
> The patches
>
>   1-2    riscv bswap helpers, drop the secp192r1/secp224r1 vectors
>   3-4    update-subtree.sh and .gitattributes
>   5-14   the PKCS#7 changes for EFI, one commit each
>   15-16  the Python packages and the port
>
> The branch also has two series that go first: 5 fixes that do not
> need 4.3, and 4 PKCS#7 fixes for next.
>
> Patches 5-11 and 13 change Mbed TLS, so they should go to Mbed TLS
> too. 5-7 are Raymond's Mbed TLS PR #9001, which has been open since
> 2024:
>
>   https://github.com/Mbed-TLS/mbedtls/pull/9001
>
> 8-11 and 13 are mine. I rebased all of them on the Mbed TLS
> development branch and added tests, so I can send them to Mbed TLS on
> top of #9001. Raymond, is that OK with you?
>

#9001 is still pending upstream. Please feel free to submit your
patches on top of it.

Regards,
Raymond


> Known problems
>
> - EFI secure boot needs an RNG now, because psa_crypto_init() fails
>   without one. I have not tested this yet.
> - 4.x has no secp192r1, secp224r1, secp192k1 and secp224k1, so a FIT
>   signed with one of them does not verify any more.
> - U-Boot does not need PSA_WANT_KEY_TYPE_RSA_KEY_PAIR_BASIC, but I
>   have to turn it on. Without it x509_oid.c does not know the RSA
>   signature OIDs, and a normal CA cert fails to parse. I will ask Mbed
>   TLS about it.
>
> Tests
>
> This series builds sandbox and qemu_arm64_lwip with no warnings, and
> the test/py tests for EFI and networking pass in sandbox. With the
> TLS 1.3 patch on top, wget over TLS 1.3 and EFI secure boot pass on
> QEMU arm64, armv7, riscv64 and x86_64, and on a Raspberry Pi 4. A
> Microsoft signed shim loads in sandbox with secure boot on.
>
> Not done yet: a world build, a size compare and a full CI run.
>
> Questions
>
> 1. Subtrees or a copy of the files?
>
> 2. Make the generated files in the build, or when we update the
>    subtrees and commit them? With the second way, only the person
>    who updates needs jinja2.
>
> 3. The commits between the subtree pull and the port do not build
>    MBEDTLS_LIB. Is that OK?
>
> 4. Is it OK to carry the Mbed TLS patches until Mbed TLS takes them?
>
> 5. psa_crypto_init() is called in six places now, for example in
>    wget and pkcs7. Should we call it once at init?
>
> 6. The port changes altcp_tls_mbedtls.c to use PSA and not CTR_DRBG.
>    Can we keep that in U-Boot, or should it go to lwIP first? (Jerome)
>
> Cheers,
> Anders
>
> Anders Roxell (13):
>   riscv: add __bswapsi2 and __bswapdi2 to the private libgcc
>   test: lib: ecdsa: drop the secp192r1 and secp224r1 vectors
>   tools: update-subtree.sh: add tf-psa-crypto and mbedtls-framework
>   gitattributes: keep the Mbed TLS subtrees as they are upstream
>   pkcs7: skip the unauthenticated attributes
>   pkcs7: fix the value of MBEDTLS_OID_MICROSOFT_SPOPUSINFO
>   pkcs7: fix the typo in mbedtls_pkcs7_conten_data
>   pkcs7: use a public enum for the content type
>   lib: mbedtls: map the PKCS#7 content type to enum OID
>   pkcs7: add accessors for the content and the authenticated attributes
>   lib: mbedtls: use the PKCS#7 accessors
>   lib: mbedtls: add the Python packages that the build needs
>   lib/mbedtls: port to Mbed TLS 4.3.0
>
> Raymond Mao (3):
>   pkcs7: support MicroSoft Authentication Code
>   pkcs7: support PKCS9 Authenticate Attributes
>   pkcs7: support decoding multiple signer's cert
