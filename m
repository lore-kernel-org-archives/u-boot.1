Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8AF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 23:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LOdrOLSX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGlYRCNi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4DF88220B;
	Thu, 17 Dec 2026 23:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r6R5wwHq0uOi; Thu, 17 Dec 2026 23:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70D2682250
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797549215;
	b=AY1bUnVCY9JTMi0mJ1i5T/DeAHwmTs7LvN71ctqdMPj/yUw21xXv8E9OwDabQEVLUqXP
	 xZdyMqB4W+TxzIac91YsMEn8IpxWcaT2s9tfuEqPGQxFmnTKSrXvv3vRqgsbXVqdCpFzU
	 g/iOXS8hil8hu8OstrJyQnrSuGjwS/QXfNexSZNWb+Y2uVXziqlxkTzSkwLu3eKnFRSA+
	 U0exKIZz8lc5ZGb1wRyhOeGGpbM0KRUAnFOwqrmER9QpWxDUT6HQ1gx+i3cGWAtmjAEWA
	 H0r9y83rSC8VGEfQItFk9a1tesSlIBVE7N2f5opmv1QzMngxwPKvrhiCBa1UBP+koGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797549215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f/kMlHC/FXiFWZhL/2uAJ69GAu03g6vPa88hsKJqRcw=;
	b=Soofg23cBrMvRXNCa7MovMLt6k/2Pap33wZjU11WJiExdaPnHYGYR8EcjZMIgAFiwzEQ
	 okzZkmNPBTZcWDE4pvGX/eYFexpd5fV3XkoDEj8Gsq2DHZ1nw0IKpsgsEhY9n6rOoHUpa
	 zvfjqDuxLCvDJ0RjzhlZSL8ae82eTDGyZbAUeFGqSX35guFzBhpk65qi2Y4uzfd7IiA39
	 k9/UQwYNAajgWYZew+3xr6f/BcAdFkTMcO1p6px4+PLJT5uVH6NYojPvwVkA5h3SbTXgM
	 UBClzl+U3JxxLO/E8VwoDHPodX/QVRefl6/Zbl+SBUbMG97DETLUYyHwEWt03Pa/Klg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797549215;
	bh=f/kMlHC/FXiFWZhL/2uAJ69GAu03g6vPa88hsKJqRcw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LOdrOLSXunBHnJkhdtGFgMNjvjor2z6G6rCpopUBQ9Ir7BIdsab7SD6hPRT6MVla6
	 MbCfu0R+ul7WJSJPmIfIHS5h24SS0E3kjWUFrtDk9Hwu7DlD82DII6+iupA7tWl211
	 Y79qGbMv6+VQ3KiS5jRSTA20un6CVMxCPnY1kF9AZRfRyXsO07FBixq2cHELdSQA2+
	 prv+ex639y9+mL1N13bySEWpKIQOcfM5E6+m+ngX469+lrNwspJyZwiA02tdaakSdM
	 N9SltwMPmVZ6QpEMaYGu7N0vtCtaOcT8yWd0Bfg8tHc4MmpX02NkX6kk3ErwuOAmm6
	 RBu6qtsJyFJLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70D2682250;
	Thu, 17 Dec 2026 23:13:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED4452B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 23:13:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D300240B91
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 23:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9Em60d8Yq9F for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 23:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAC5840B5A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e2c; helo=mail-vs1-xe2c.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UGlYRCNi
Received: from mail-vs1-xe2c.google.com (mail-vs1-xe2c.google.com
 [IPv6:2607:f8b0:4864:20::e2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AAC5840B5A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 23:13:32 +0000 (UTC)
Received: by mail-vs1-xe2c.google.com with SMTP id
 ada2fe7eead31-7dd7794a8faso321880137.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797549211; x=1798154011;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=f/kMlHC/FXiFWZhL/2uAJ69GAu03g6vPa88hsKJqRcw=;
 b=UGlYRCNirCac0AnjYgXhZCI4XnZx9oKj4Ft8sYSRv05RYsG9BE7ZEF3uSmEzmSGwBR
 PX70DED/LI3ukYRPUOVlf7nc9YoN2k6YNLRP7l5LD0NpSa8XSXM0CAx7ci7w2tb4Z55s
 IYZmcV9Nenzv9gMrK12N3lrYmaj1vNbYApxoGRJJrqaSsLhi4GWdpDOi/Lwz59Bql9px
 DvRtARNR78jYNPEhHuY0Y6FpDLzhMor5kr+zK932qbdmgmEXqIQDdipvwlYGhHxfIynk
 Sw91d4ji3S5T8j7XqurCtXg+Uqf/t8shcBVgxfMBuBBj2CoQ+FO0EaV9/9scPQg0+Wyy
 kjhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549211; x=1798154011;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f/kMlHC/FXiFWZhL/2uAJ69GAu03g6vPa88hsKJqRcw=;
 b=DtuX+EuIiS8FoOZHbtHpecdk6gyuBXHxMzEfTedBXvOzIVnadLVS7NM0MY8vlPcQH3
 68mjZ6se8WaC7PaQ8x0HA8TMLY8jvO7ms/oU5e4oEkkOGr2bG4+rvHF7hi4ubccv06SC
 B7jvC/E6QfHDv8/X3xqKtet6X3G+yZ32ojDzTG99MIWw704ZYoZI5Hq5CDZ7AFqyA9Ut
 PrbdP6gRRCc/K4BwaGnvD7wEcxD00O1VX9ZGucF8CDSYKfkb05tj9gva3A5JEIKjpX5t
 0syI23BYkdNNxk/e87jFbJjNwbJkUjCWAvjEFJL+CXOQlAn2O6dNAdy1a2jEbG6yi+PI
 4nzg==
X-Gm-Message-State: AB4q+uFXOvTu5l8gByum1kOpTnuXeT1WW6ziCQRJBWqNHN+K+zNKw7lY
 vLJKeD2Z6moOnXk7gMWfVsF6IcCY3sa0fTM7NIEeg3raN3m1w9Fw1uUb95SlM7IrJq9Gh9ad9Mi
 SzgI/QIP0bVpG9WR8+ya484jX7hY1CMnGdtFe
X-Gm-Gg: AZFdTZfBlNZI48zQNqEMDeM4Xio3daMuk1pGynRzObgWKnTVtXcDJmNKHIibLfGTho4
 053nn+ErkKr8WxFr8YzPMKjwzfBv4qDSZVI2DnO/FirhPvoFEWnxWjI51CpY85I9QCfgXYPJPSh
 xVPOJj2yIPD4CtfXY+D1Y2/7JCNJAEVN/JFImuYM0AMHZ8opw0t17po484jKhL5w0KweU1CijpQ
 ybtMgxnQ3gcVwupt6jIm1AmVqLCCbujPw9fAzSqUaSnkqTB9JXwhA/BnPiauy/PKTpq9nOWAjhc
 xWvgL2TlAY0pX5CilP5iw3FJRuWKFtXxSLbFv8T+tZ8Ww3goKwWTkGzHEFBATbtw8UPTn9j3NZn
 wSlfWkRFTlRif6VOEUhASCiN3Rh5jbiKThurTrAnP3o5CBHXSLfI/mHTx9ckIFazJGgjHZd2LcD
 k8Fw==
X-Received: by 2002:a05:6102:3c91:b0:7cc:115:ddf4 with SMTP id
 ada2fe7eead31-7dd6c35a9d4mr2017640137.25.1797549211036; Thu, 17 Dec 2026
 15:13:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
 <20261217222424.834621-3-raymondmaoca@gmail.com>
 <20261217225846.GK3263933@bill-the-cat>
In-Reply-To: <20261217225846.GK3263933@bill-the-cat>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Thu, 17 Dec 2026 18:13:20 -0500
X-Gm-Features: Aa3M54oJF2pzr-dXpp9G5kmN9XLy6OjjZNELx6B9g18vTd37TM4qrDrsS8qsr3o
Message-ID: <CAMDkj5wjU=7Xc44t0N-y0wWNL7N4EFDq15VvuzxNDi8=d4YTdw@mail.gmail.com>
Subject: Re: [PATCH 02/25] mbedtls: Split the TLS and TF-PSA-Crypto
 configurations
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, 
 Philippe Reynes <philippe.reynes@softathome.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Thu, Dec 17, 2026 at 5:58=E2=80=AFPM Tom Rini <trini@konsulko.com> wrote=
:
>
> On Thu, Dec 17, 2026 at 05:23:59PM -0500, Raymond Mao wrote:
>
> > MbedTLS 4.1.2 delegates cryptographic operations to TF-PSA-Crypto
> > 1.1.2. Select PSA algorithms and key types from the existing per-phase
> > options. Keep the protocol and certificate options in the MbedTLS
> > configuration and avoid enabling the upstream defaults.
> >
> > Use ephemeral ECDH for certificate-based TLS 1.2 connections. Static
> > RSA and ECDH key exchange are no longer available. Keep the RSA key
> > pair option needed for the X.509 signature OID table.
> >
> > The following patches update the build and callers. Apply the entire
> > series before building configurations that use MbedTLS.
> >
> > Prerequisite
> > ------------
> >
> > Before applying this patch:
> >
> > 1. Update the MbedTLS subtree
> >
> > Run the following command from the U-Boot source root.
> >
> >     $ GIT_CONFIG_PARAMETERS=3D"'merge.renormalize=3Dtrue'" \
> >           tools/update-subtree.sh pull mbedtls mbedtls-4.1.2
> >
> > Enable merge.renormalize to avoid conflicts caused by the CRLF
> > to LF conversion during the initial MbedTLS v3.6.0 import.
> >
> > 2. Import TF-PSA-Crypto and pre-generated files
> >
> > Starting with MbedTLS v4.0, the cryptographic implementation
> > has been moved to TF-PSA-Crypto, which is maintained as a
> > separate Git submodule.
> >
> > The official release tarball contains TF-PSA-Crypto and the
> > pre-generated files missing from the Git tag.
> >
> > Download mbedtls-4.1.2.tar.bz2 to /tmp:
> >     $ wget -O /tmp/mbedtls-4.1.2.tar.bz2 \
> >           https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls=
-4.1.2/mbedtls-4.1.2.tar.bz2
> >
> > Remove the Git submodule entries and extract TF-PSA-Crypto and the
> > required pre-generated files. Exclude the upstream test framework and
> > unnecessary generated test and example files.
> >
> >     $ cd lib/mbedtls/external/mbedtls
> >     $ git rm --cached framework tf-psa-crypto
> >
> >     $ tar -xjf /tmp/mbedtls-4.1.2.tar.bz2 --strip-components=3D1 \
> >           --exclude=3Dmbedtls-4.1.2/tf-psa-crypto/framework \
> >           --exclude=3D'*.generated.data' \
> >           --exclude=3Dtest_suite_config.psa_boolean.data \
> >           --exclude=3Dtest_suite_psa_crypto_storage_format.current.data=
 \
> >           --exclude=3Dtest_suite_psa_crypto_storage_format.v0.data \
> >           --exclude=3Dtests/include/test/test_keys.h \
> >           --exclude=3Dpsa_constant_names_generated.c \
> >           mbedtls-4.1.2/tf-psa-crypto \
> >           mbedtls-4.1.2/library/mbedtls_config_check_before.h \
> >           mbedtls-4.1.2/library/mbedtls_config_check_user.h \
> >           mbedtls-4.1.2/library/mbedtls_config_check_final.h \
> >           mbedtls-4.1.2/library/ssl_debug_helpers_generated.c
> >
> > 3. Complete the subtree update
> >
> >     $ git add -f tf-psa-crypto library/mbedtls_config_check_*.h \
> >           library/ssl_debug_helpers_generated.c
> >     $ git commit --amend -s --no-edit
> >     $ cd ../../../..
>
> This belongs in the cover letter, but probably not the eventual merge
> commit (and I'll ask you to send me a PR with it all, when the time
> comes). The update needs to be done as the first patch to restore the
> original codebase, the above to re-sync, and then this initial patch to
> configure things as the starting point.
>

Thanks for the quick response. Yes, you are right - This part should
be moved to the cover letter. Will do it in v2.

> [snip]
> > +#if CONFIG_IS_ENABLED(MD5)
> > +#define PSA_WANT_ALG_MD5 1
> > +#endif
>
> Why define foo 1, and not just define foo?
>

TF-PSA-Crypto defines PSA_WANT_* macros with a non-zero value
when the corresponding cryptographic mechanism is enabled [1].
This allows them to be used in both #if and #if defined()
expressions. I'm following the same convention as the upstream
psa/crypto_config.h [2].

Regards,
Raymond

[1] https://github.com/Mbed-TLS/TF-PSA-Crypto/blob/6315e1554bc28fddeb1d8ef7=
646fc06a5da6aa8e/docs/psa-transition.md?plain=3D1#L496
[2] https://github.com/Mbed-TLS/TF-PSA-Crypto/blob/6315e1554bc28fddeb1d8ef7=
646fc06a5da6aa8e/include/psa/crypto_config.h#L67

> --
> Tom
