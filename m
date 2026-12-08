Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7051C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DBG28o2i;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nS/jsOZP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A046960AEF;
	Tue,  8 Dec 2026 22:26:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vPSk_lk6v-Zy; Tue,  8 Dec 2026 22:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1BC7A60B16
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768785;
	b=pZgxbJbJNnzVIeI3E2Z/1bJXxZlHUWtrm5YCicwxgGOOvCdhJdrJYJ6ZI6KC8/Ohp8ar
	 AAr70m2CnQjx9GAev6Xry9B0GUwUa30diuMp3d1xnge20Z3L+XJlrB04wi8ZwCvs55Gi+
	 a71MvFZx9EN7OAqlwe+45oSu6d/BfCEikJB0t5HYESCAQqPjzgX6fNt3GPGCwX0lcVwNT
	 s9qMI5skNy2fdLcHqJZSW3obDVY1cAL3idRTubLKleqIfwpt8qD6rQmUicLAe60MdbYCp
	 PEERX9npmHL02P4bCG4VSgF6xvI1TAh5XdlnslB97Yvm4G4j9B78SAnyeJXwvWozMkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LNIGtYRiI4+RreqGZEGOeFz0JaV+XfnOfBphbjIwvq8=;
	b=LGKHxSDFG+3bTwUTahMktkFDv2hj1nH/W21aS9dkpPWoU83L/3bvwwwCV1W6ek8ciogl
	 X36ZffPua8hzE0edGu0eOqkpPFs80BZUm95rP2xnf2tJZHaTKrblNpENpEIKoXmqD/fKT
	 klxkNhrc0HxmEOzvFHSSfmNK7WaiiXzpLxA4qrfuKM0dBpcqADMtpu30vrohzi+HvUdau
	 0Ic2DaWsyQSLqsSi2FxlJo2/OHqAz4hS++7soUutLGQt+WjJDe+AvLdNGBJhvCuLj3Mlg
	 chzF9FdZaV48lLzK6ruEfkU15//yObStzjhbfdpGf3upmkNE/yRlfMMh26WAkWeb/jw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768785;
	bh=LNIGtYRiI4+RreqGZEGOeFz0JaV+XfnOfBphbjIwvq8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DBG28o2i38l4Aqe4CIpwyW7eaIqQIhR90Vy1NH/xL5nb3Sh1yE/HSDq4Yqkon/hYT
	 Qx106/H3KgIQFPT0MTZDJqDtcZWqAAs34PHB2Xa5gOE8c4JdnQ81DHLjYHyPFw4+F2
	 ByxRh4XRJor7+nQg2e8Th9SWHi+t3aRFEIfJvlHQv7qeWVlFKCOXn9QdAJ00Z1NIOx
	 ZELLqeOnyOKkZP/swevmxg6Qo5alWmW/J7yilIeRtiSzSQyfv8VMGVl7NAxdQKWSJp
	 pIG9ulEwyex2nNSN+PAYzF36/4ziuxqoPUZX5VonA6OmkXDIV7BaU3BdqRX9gVmejH
	 vMpV/XXJCYTUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BC7A60B16;
	Tue,  8 Dec 2026 22:26:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 83AA025C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 697BF405A1
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TJXnyQzvb8ia for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:26:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42AA24059C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nS/jsOZP
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 42AA24059C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:17 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-8451a619da7so228867a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796768777; x=1797373577;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LNIGtYRiI4+RreqGZEGOeFz0JaV+XfnOfBphbjIwvq8=;
 b=nS/jsOZP9DpzuWKetQY4OfJ1sdhUutZHK2DwYIGsX6yQkXLItvxnHSuBnI54jAfTGt
 0IKy1+c94zHex16GvtX8l8T0ICCeCpcCRRwC8o/+CfULvWLlhf+NPXuD3Ha+0PjZsGs7
 u6n81Cmw6GUyoWo2is1Sr78O2RpJI8Szk4Ql7rvMetonG7mzPhuZxxHuZU3vDmjfn7l9
 B29XEbp47KR3rEiDtnz1FrUQHqdnuuBUIcOGXuRnBHoxw+mkV8SH1MnY8ZlmSdX6BeIY
 2FP9NtdAeSeo7HEZDY3AGHz6YxLjP3xmI3S4KwBsZj1O0Nk412lRVoOw950glRRiLDCU
 N2zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768777; x=1797373577;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LNIGtYRiI4+RreqGZEGOeFz0JaV+XfnOfBphbjIwvq8=;
 b=uEUtekI5DYXMexEkwOOBchNHOMNP4uT+oXQrVKDYQDZ9RMobSrV1hrMiiSwLomUiI2
 br3CuG4etV5VvQkh7cSKub3BY8WvWkGKiY751JuzuZ/KEjEzPeH3q98EB86PiiB1EDiu
 biW/+Yo7qNsl0xeJxLLdG1mLTIw+ZxzWgLkTakTfwOZlAntK+8oYa0UiPczfwsPAaoF9
 YMm0avOgNokIJSWRxofKR6wAt265odlGdnf3htexhXcVmiHFziSk6bsqUAVNcXEkV3Qy
 OzQDazR6tBre1lj9WomfK4iMOyWFMbtjguA1UOkVDKzsz7/XU+wmqp+XB8E4UFmsGi+k
 1USA==
X-Forwarded-Encrypted: i=1;
 AL+hErHr7pn6C0j+mM+y+LZdVU3oe7ZGsBoe1vhjGlr/DZwbNzcHgitzIznhmuMoOiGkgBvOXRydEFA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8pW4Ebp6eKkPPI9q+XjWSeZtEdwvTvOP1PgGWAAKQnjY1TWAZa
 8OXHMoxbklC2ma9GHVI8yxFazEb2unKWlpq8Zc/9dIKKIRFV6dmM0lUeth6P8gMutW3uaDcp2Px
 Xw3fu
X-Gm-Gg: AZFdTZfkTcXPznOrtwMsqGRcbNSJX3qtuBEAtpA1Mw6Q1dBXIT70y9oxvW6qS9YHRGM
 iz7qaJT54leBK+sUbLAhj+NeEDH7G20mK6Ft0bf+eAOSNFU2O0ESmiomlP9GMUFTBo9BURShsbg
 YeoF59Oz1nMzUMgpSdHi/c7awvwxx2ZZhQ9X0tdW61XB2hD0qxdXpX/JCMfCcBIjsSy9Bsz79+v
 it9U4f21Lt4x8ZQbbj9F2siWbQVa+A89WchjG2+ZRmIaSx6MDyO3wEOG2hx+3ZkszX7wMn1G/pU
 dRDOI3b43sJ6opVVy38E0JLblBgpf5MN3IoeYLvBdRg/Kza16hPWEJFG/4kpldkvbPdhN9QeOCw
 0iXNVhyaJYrURa2CM2K4df3o4XQk725QsBaYRJsblpSa7KSxrbbqEIIK29CgP9mVyQ67EQzA40h
 BOU1QnaaasfZabw3mZ4Ggbwd4mJ4tvKk56J8D7LwWc7KLE5rhd8ZTCSxfrUrEuTdhrkgl0nt9jC
 qz1gEer7EaqdzPHHro0wd1aMYi3ODnsgKt9BwU7PHO6JJ9+LdJ4UZPeUAGfexB5IlD6M1SOOMLx
 wW82hJw17u0J2tRzh1ZocDJ83HQ9LrOVCg==
X-Received: by 2002:a05:6830:4c0c:b0:862:b1cf:cdd5 with SMTP id
 46e09a7af769-8643c471feamr742142a34.22.1796768776972; 
 Tue, 08 Dec 2026 14:26:16 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d952067sm381117a34.13.2026.12.08.14.26.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:26:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 5/5] binman: test: mkimage without engine support
 must fail when requested to use one
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-openssl-no-engine-v2-5-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-5-b93d0d3f1986@cherry.de>
Date: Tue, 08 Dec 2026 16:25:50 -0600
Message-Id: <179676875092.2112139.3750799867159365206.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2447; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=qbLwXffdb5y8Flly/GA9+FrKFOwZedoyMCvI5DiuxIQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGIP/IqAj4zMUPn3mEy124L12ASUooG7uCtC/Y
 fam7xb/3h+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiD/xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AUwgH/13RYcPhTADwiBTKHtqH54oh5jIvGrMyBMJ2ndi
 Ap9Hev3M5eYfVxkfZvIKf4JpShvWSsHeE3hpgrUhC3Nq3J44s36fqtAP1Xo1CSSGUhf94vOlheG
 rVqDf17UoBySFnR0R3bwaUdPIfmhOv53pbDs0ERNAgaxZ8VvmXBPz6ZCvc0j4yY3tBVVTSYTMVs
 2IVfBuhRAudOJxll8TUdR+rZInm0P89IQX8DBxcJOvP4O+EKnHNKWIXZe4FVZaWl1eVYYRgoJ1F
 t3Okmx+zofmQhmAIaLv32Q+8Pxhr0mQkdletvVKU98Vcnl39/1w/VBSpJ1lVkcIR5noVF4yGAAY
 uplk=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a test to make sure mkimage -N engine will fail whenever mkimage is
> built without OpenSSL engine support as we do not want to be able to
> silently fallback to a local key when an engine is requested.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/ftest.py | 44 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 44 insertions(+)
>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 73551929bc8..14d44091d97 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8520,6 +8520,50 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          tools.run('fit_check_sign', '-k', some_dtb,
>                    '-f', tools.get_output_filename('fit.fit'))
>  
> +    def testFitSignEngineNotSupp(self):
> +        """Test that attempting to sign an image with FIT with an OpenSSL Engine
> +        fails when engines aren't supported
> +
> +        This is one way to exercise mkimage -N engine when mkimage is built
> +        without engine support.
> +        """
> +        if not elf.ELF_TOOLS:
> +            self.skipTest('Python elftools not available')
> +
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            # We are expecting this to fail
> +            pass
> +        else:
> +            self.skipTest('OpenSSL supports engines')
> +
> +        entry_args = {
> +            'of-list': 'test-fdt1',
> +            'default-dt': 'test-fdt1',
> +            'atf-bl31-path': 'bl31.elf',
> +        }
> +
> +        x509_pubkey = 'fit/dummy-rsa4096.crt'
> +        data = tools.read_file(self.TestFile(x509_pubkey))
> +        self._MakeInputFile('dev.crt', data)
> +
> +        test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
> +        # Make OpenSSL find our dummy-rsa-engine engine
> +        with unittest.mock.patch.dict('os.environ',
> +                                      {'OPENSSL_ENGINES': ossl_engines_path}), \
> +             self.assertRaises(ValueError,
> +                               msg="_DoReadFileDtb didn't raise ValueError") as cm:
> +            data = self._DoReadFileDtb(

This shadows the previous use of data and is never used itself.

-- 
David Lechner <dlechner@baylibre.com>
