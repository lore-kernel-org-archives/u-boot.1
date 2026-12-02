Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46FF606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u/OuUrCw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QPwB0x/d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DF2460821;
	Wed,  2 Dec 2026 15:38:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jq00iK2WK_Vv; Wed,  2 Dec 2026 15:38:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68993606F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796225897;
	b=gJqZJRfHRTfz3NAiqys2kCjaIGtCvyy9ZUHh8M5cb7eQj251xmrQ0MD/JFvbGoOJ5hpl
	 3vPjrOHaUMKzvI4znW3XLO6GIbzblZWTjdrtRhcyiPib8sfJfGNAcomibR3Z0VMKITstW
	 PAo7YzZov1TxrvnU/Pl9pWIem4SL1ryFhLQmr4ULCbOKpTS9kqRSXDGVMGdhQKRHoMKvN
	 v2Xm2WgzOMDOY3orycSsdWD+L56pPiP9O5f7E2A5C/cix13Rc9YuctwUyKnC9Ie+Qmig2
	 HZaW/Pw+yUGtZslkxnkWfm30+QjgyCKvEXCRqWmy3PtziHprfOlRb5qCwANM8Q6hujQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796225897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fB4g4oTzE+IWmyFztBuvbW1fRHqem0FEJeZHcRZM+QA=;
	b=lvxjVuTepCJ3GO6ZnILrWonMnLtYXu1J1iSba+Pi1Qmajl6oYUkha/IyQrPt3UL9hbaj
	 5nfxuBeHImJb8gYWaZGD8KtOWnrvNcS4de4GvQli0OPmcDxIZt/MVou8lR47zHBpusJFZ
	 XEIc4cUqSQ3lepl7eXMtfSJ9/IAZNww++NATXa89zFd2FkKLj1iy8sQkkPHUxLEFM27af
	 Hl3mJcUZFO+vhnzgEip7Z/dl9Lk663bK3EelR5Cd8oqVkookM/APcBsh5vJnFZFbCBrOc
	 gkI/q1Z6LGrQjslj80Ma9CA0Ys3GRpQaGowaB9DRL+RgVqtJ4ZZ/K0MtgXcErotnO8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="QPwB0x/d";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796225897;
	bh=fB4g4oTzE+IWmyFztBuvbW1fRHqem0FEJeZHcRZM+QA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u/OuUrCwlNoEx2Pbu+xFg43ldKpP1d4AMGyqCtUNQ+e8AtH6Tu4yNoRv+a79fRipR
	 a8D2OhfiOLpPgD0fevVnT04OAO861Ci+WbE/BaoRNrw8rnL3yMUmlrwsaLuhEUwqqu
	 To9x7qU2tE1kfSA3ugncbZSxd2iwP2Ee8hjTRnuRorXr/jNPQRI9dCWb2GJAyGNHhb
	 YfucXHedOcQxmduRe40gEB39lWZLbJUWnB+AYLoj1Lbjgz9uRE1Qd2qceIiUIObfDs
	 Ul+rAPDIiR1klXM8XduETJcOM1u7FklxKLcvjwniQVYYr6SgX4q1Ph/JTx8uAWwAtW
	 t/eoUUyRgnZlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68993606F0;
	Wed,  2 Dec 2026 15:38:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F8233D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31716606F0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bkmBwY_D9k4a for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FEF2606E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=QPwB0x/d
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2FEF2606E1
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:12 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so11933388a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 07:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796225892; x=1796830692;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fB4g4oTzE+IWmyFztBuvbW1fRHqem0FEJeZHcRZM+QA=;
 b=QPwB0x/dj+XDXp4vbrRWe0XQr94++gwZ+FhGTrjmDrdVEnFAj8cvq0ImKxp/dsm6nU
 9Tb6gNzL2JAjZBeX8EoBBIu/UxLNT2/rxWn82YioTas4cTqLFyQTvoPiMrwZiCExd6Db
 T8uXgz4IC4BfgtEs/ST0dlaiK0s/t6jJzPWpNyqMZV6KnwZ2r4o5W0805M+rYo9fbeGr
 q/T0WlaHObL1Ga+zsVtZWkAvqTi2b+NuHc8FBD9Zd+RCdUdd/O84vypcpbVRux/vghUm
 3tlP+sLmVSOaZzVFuN4vylK+2Fz25gzotv3YhSRkV1imr60yqRLW1kXkaDspKdjFfic0
 /XcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796225892; x=1796830692;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fB4g4oTzE+IWmyFztBuvbW1fRHqem0FEJeZHcRZM+QA=;
 b=OKcsvPPD0Xjw1OZnr/t3QTPwf45qtV5MHWW/2SwFKv7au6u4KjNLPXm0TxvNFF8YfK
 XaloqeYReniMdRiw1XF98bAO8AsZmMqtDRBfDZ2skZkqLjVxLEkACzS7t0zPo2RGxBrs
 cxYM7byHB3oXyxvXp0uDLC4TLy6TtsZ8WrBqeHVSPB3WgD+cd40vSO+2KPxlHXUN4ZJq
 I0RM4QKRiWfpbhx4k1st8npFUOF4aDCE0u7ksb0dgfl6adbnP3MO6fJ3zlaFC+KuYMF8
 WPKSWBog51ctneI/xUhMf9uXwIeDsW0M9/ZhsAPCwbaj79h1W07mZCLmUfDcBVvEvSDQ
 vKkw==
X-Gm-Message-State: APuU4Z+ZHaq4eY+HKIET93bKcDu4tbgXsx4TAkKcQxVRU3FkSzSNR4Bo
 h8xFB/tWplGyW3v6c1wHyetjID/+0qTGkOesC+LCEFYM8ahxlWyCTmgVBV8OcTESAuI=
X-Gm-Gg: AZFdTZeqquLtKkPwBQjJ4JchYFrOPK5CE9w66/gfB/Yjn6p5gQhlNtJ0erPGFs2RlUG
 tt9u/S32E/QRHatbU6bEcUM+o8y5IaCb2hj23yRgDenSFG6exkU57CO81ygzP7PgW/4mSUPi1dg
 N1hQzGt7KSMOsjDXWdeQ/kdnFlNTLO4YCZ0unHIKzF6A6iHpspNFyzUcMramq6KWFS6q9ffA5mS
 5dNucBKi7wlsi4/IS8GiuoOBKgvoSMjXaFRUMp83RZdYDmwpvcn4UYDqy65PQTcQQY6tO7tzqTI
 iEs/8C3E6hwej7QQ5ZtrpiYBXZcz7pKPTw/X0+CxGPVi39dLAu6KAGxn4wyVgUlUM7sQoY5djMv
 jyLNeAeyXxnU0VUmsp/welqQRSAJ22pfoNWsXxg8haw5Qllo7ecvPs7yj8BCKQ6fFAt+bWj2+tj
 L0ZYlDvmchGI/MF2op3GCtvUBrDdxco7BPCM4dnrLeywwdyf8kLpFIRIciXE1tSUo0VtwyEF5SU
 DySEvX1QCwnMKrgsIgQ6zw+yRnXOnZV6WhsBK9RkG4OcQB3yxfm7OrFmhI1AlHSKauDxQnI0D1K
 o3mLiKl35bNAFaRRlzV49SJZSRbb4I/RAg==
X-Received: by 2002:a05:6830:2b2a:b0:861:5b79:820b with SMTP id
 46e09a7af769-86315b17475mr39889257a34.30.1796225891623; 
 Wed, 02 Dec 2026 07:38:11 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86392f8d28dsm13631044a34.12.2026.12.02.07.38.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:38:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/4] binman: pre-load: Test signing with an OpenSSL
 engine
From: David Lechner <dlechner@baylibre.com>
To: Lorenz Kofler <lorenz@sigma-star.at>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 upstream+uboot@sigma-star.at
In-Reply-To: <20261012101054.2104707-5-lorenz@sigma-star.at>
References: <20260917065545.1989088-1-lorenz@sigma-star.at>
 <20261012101054.2104707-1-lorenz@sigma-star.at>
 <20261012101054.2104707-5-lorenz@sigma-star.at>
Date: Wed, 02 Dec 2026 09:37:51 -0600
Message-Id: <179622587134.3054856.12788361747703317619.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3423; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=CFju+r4wix2JfzuKxEoSf/AzJKgK5rduJ8buc5esHTc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEDtZM1PR0dxca5YRnDmzUbwcu7OGPINV/miDw
 /sSjGL+BAWJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxA7WRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AWo4H/2tGF2GTWwja8qWo7CVip14uC9Z1CuzG9teLv0P
 mmNXswZfWRI/wOFPcZDLHu8KMcrXfjC93k0Hsam0q3kyfYgxmCOyVnH3wXXFSCWf/rVg9Khhy+I
 F08e7U+m4ZxwOXaT1Nv+3r785AbOsjcl6NDBP9vyoijuheIHqHqfcDw7mctiuKFTVwAo3HOMwl4
 vqyc/UxF7qgHhaNbF8mlbYILY+4WyuV3xvA8zW98Fzt5baqBJ1ZCeLzOyfQk5j+w3BVNYI2TsVo
 YHgeZ/3g5P2CI7GedBfbayxJjW/DejHWbLhyBisoVLdPWEKay4mITNFND43ZtFdlDqFts/zed/b
 UmCU=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Test pre-load signing through the pkcs11 engine with a key imported into
> SoftHSM.
> 
> Add tests for:
> 
> - PKCS#11 signing with PKCS1.5 padding.
> - PKCS#11 signing with PSS padding.
> - Reporting a missing OpenSSL bintool.
> - Rejecting a missing engine key name before signing.
> - Rejecting an engine signature with an incorrect size.
> 
> Signed-off-by: Lorenz Kofler <lorenz@sigma-star.at>
> ---
> Changes in v2:
> - Use the separate SoftHSM setup refactor introduced in patch 3.
> - Use one device-tree for both paddings.
> - Add tests for a missing engine key name and an incorrect signature
>   size.
> 
>  tools/binman/ftest.py                         | 88 +++++++++++++++++++
>  .../test/security/pre_load_engine_pkcs11.dts  | 24 +++++
>  2 files changed, 112 insertions(+)
>  create mode 100644 tools/binman/test/security/pre_load_engine_pkcs11.dts
>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index f5eb895475f..c498e4c4959 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py

...

> +    def testPreLoadEngineMissingKey(self):
> +        """Test that an engine requires a key name before signing"""
> +        from binman.etype import pre_load
> +
> +        data = tools.read_file(
> +            self.TestFile('security/pre_load_engine_pkcs11.dts'))
> +        data = data.replace(
> +            b'key-name = "pkcs11:object=test_key;type=private";', b'')
> +        dts = self._MakeInputFile('pre_load_engine_missing_key.dts', data)
> +
> +        with unittest.mock.patch.object(
> +                pre_load.Entry_pre_load, '_sign',
> +                side_effect=AssertionError('signing should not be attempted')):

Do we really need to patch '_sign' here? The test will still fail anyway if the
exception is not raised.

> +            with self.assertRaisesRegex(
> +                    ValueError, 'key-name must be provided when using an engine'):
> +                self._DoReadFile(dts)
> +
> +    def testPreLoadEngineInvalidKeySize(self):
> +        """Test that an engine signature with the wrong size is rejected"""
> +        from binman.btool import openssl
> +
> +        def sign(input_fname, output_fname, key, hash_name, padding_name,
> +                 engine=None):
> +            tools.write_file(output_fname, tools.get_bytes(0, 128))
> +            return ''
> +
> +        with unittest.mock.patch.object(openssl.Bintoolopenssl, 'sign',
> +                                        side_effect=sign):

Why are we mocking sign here? We have SoftHSM, so could do a proper test.

> +            with self.assertRaisesRegex(ValueError,
> +                                        "don't have the expected size"):
> +                self._DoReadFile('security/pre_load_engine_pkcs11.dts')
> +
>      def _CheckSafeUniqueNames(self, *images):
>          """Check all entries of given images for unsafe unique names"""
>          for image in images:
> diff --git a/tools/binman/test/security/pre_load_engine_pkcs11.dts b/tools/binman/test/security/pre_load_engine_pkcs11.dts
> new file mode 100644
> index 00000000000..eb4957c35b4
> --- /dev/null
> +++ b/tools/binman/test/security/pre_load_engine_pkcs11.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: GPL-2.0+

nit: GPL-2.0+ is deprecated, prefer GPL-2.0-or-later

-- 
David Lechner <dlechner@baylibre.com>
