Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BBB606A33E
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gzc2HbGl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EHSSbrbk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59E96810F8;
	Tue, 15 Dec 2026 15:59:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zTeIy2uZUiea; Tue, 15 Dec 2026 15:59:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E8331810F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350381;
	b=k1HChLeeyyucRy+FhXY3pVRwkd/MkTaoyfgARSk7+1Pm9Jwvg/iDtLrsg2j8waFfntFF
	 MSxu8B36SZjWrfVkmy7t/+a4V+sPl0tvBHUNxRSuUwt3qy/E6GpweVKy/l4Y+0hj7uOq1
	 2AQiwlf6lUW5kYqPIaC0YqgEy51jvIO9aIahGKJToICSLYrpmV/w0WhcErEtr0I8ThQVq
	 3Oq1hxjJ2uNzdN7kiIKzC18pW5IaWZjPg7yan4e2TLDRvMW7qdb22yPSGY9xcdXJn/4sX
	 PMA9hHbbVa64VJqAQoA9EZ/RhzaC77+J4MujKgl3ZjgHIbvuTn7bq1wYPi9YWzPMUxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350381;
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
	bh=qI331l5dSj4HM4dnRgDU55xnJWaukpi7XYu/kkoTYNI=;
	b=BI9g5OVOvjW/ZLXQIBYktY27ih5l3BTd2jw7Ye2WeT9qt0EPJCFj3MyktrC37OMHDwcI
	 nW+XEonDT6bgwT7ekB1CPR+AFrKSzrGkZ3ra9xY7slRLyNZKZps96iigOD63sMLPU52r2
	 vWGSS5kLkOzAj0//UM0lxioE/W7s0l3LGH2VN1BPzgWhrS+Ph3u5LnWAurnwo3bpSZZUd
	 9fA1gUorfRQTfyGwgA1E2X6Obe2Fvlff7H1wW48n+DM3t3hcdzuSKV5uuYrIk1wWUCmUw
	 yvTcWcu7KGDYVl0gECkEFHhM6jwTQQQTaX2GpqrElh86OUnsNjuj8k4GSzODHe6zNrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797350381;
	bh=qI331l5dSj4HM4dnRgDU55xnJWaukpi7XYu/kkoTYNI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gzc2HbGly+14CR8RGNComLo+jK7f/j8kGSCertiaRBDNE16LFqkbhqKjHrEEsflTN
	 EO7xiM8MHqnurHwncNsZ5A9t/ls7Vx8oaAdgc44wmFNVizZqLBTFavhvZVffBZui6D
	 Ko6Hiz7SFb/p7yvzgV0SluABVHV0xfi+2n8JCdciFGFDAi1K4G4Vx27Vs/EjtFoXUV
	 zTqDzqeCd+AFWI+1Y2rCnz0cK9uVY+YQEurpgaooFJBO+uTWJwtdnkO7OJChWb1bZ4
	 Boc8CkTjPDpKtWh/n0dayixY9eOt+/MUN4JxQZD/GQcTnJOvq/PT3d7bNJzgghU+a6
	 2i3RY3kmUu4sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8331810F5;
	Tue, 15 Dec 2026 15:59:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B104372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 609F440A77
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dNvzGNC9AD6p for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:59:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 921BA40576
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EHSSbrbk
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 921BA40576
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:37 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-86588998470so601527a34.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797350377; x=1797955177;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qI331l5dSj4HM4dnRgDU55xnJWaukpi7XYu/kkoTYNI=;
 b=EHSSbrbkkF/8+dPc+F4Ew815AXTvRiaJ3/y88kZqvv0DM3PZbfgdzPj26MFj79Qwr1
 2OvM8dHE0r93WGN/MxWZkk5RDsQeUTnjmwSWhGdg0okzxPTFLS5aU7u7QX2eS1tSu32q
 GtUdjLChmlJnyO0kf7Li+/2A4NZEbs1TGIYqaLndpKV4PqevKoue0BBKHu/Ml4eiyUlG
 2j6Ugg5TkEdLT2eEEBnbNB3lvOD2CADqkpTVKFne+G8zSAipxJrjYjf8qPI8O4SltdRY
 lGplgHssatKkRG2dnW0SdwhQ3TyjMMOe42rg6caHhZstJ7qjL47Byyj8siglpUeMPUPY
 JR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350377; x=1797955177;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qI331l5dSj4HM4dnRgDU55xnJWaukpi7XYu/kkoTYNI=;
 b=KPUunFV7xHjOlJ0mcwI4H0zk6oNs7ihFq7/JT+Lr1QCxD4Z1MeE6ORRY/hKz1oM8m1
 jXQxyhszylSsYwgfHJnJHIqScGXcvA+KcPfZpU8jdcjUNpiwC/QM2q47bfMo++uyNwys
 ly8vEPo5PtQUAvqh/nW+UmnM159jOCngq3Uu1vOEkZMDQ03tEbpdo08owxnAOUAE1zd2
 K4aMGh1HcL/GiszIPWVz22ZGmNT8MqdYVt7CG0pqQI9YIfleGqdrmFePEbJDhVWkwV7A
 Tq9Nex4XYm26z/EXdKezCVzeG/2n+d8KmO9Wewux3QT/UXniQeXT1EcBAT0KaxLLiWjt
 O1uA==
X-Forwarded-Encrypted: i=1;
 AL+hErHXxlFLLKaTAF7V6CgtcMxTr0PAHdlBtnbA9uloCoNpM4L5sFCRyNdVt15dPIkSi/Ovnic3sWc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF43FLsYt8XrNrhtgoZ4dkqvoEE07qi3rmg+N1h80yLJtdgCCuU
 ROyZh1YyEdNwBiX2AJqIY6qLP9Exaf4SwtCt8T5ieEwEWa9fRZDUA9gytz7JW4avrII=
X-Gm-Gg: AZFdTZcdCujz363NEqrgSzntGwDnvo5P0SNLWOpbpO7PO4gF2psjtYYjGj6+oqYRSCp
 6Y1gQxOEIVNXQtYb8Syrvic/I+aNui8xM7Dm+k/AbtYB7dXeR+zXmUmJBbNpqJLvmpAkOnS7p+8
 b8PkcT4vloLa6/W603BzYixPKJ7NkZGXgpM0jCYwTnblqjHbAex6WLX1ab6PDGWtNGy1Oyxj/rN
 U8XxTlKRAfIh8d04rhhXqDUG33xmZHOvmIRls2jaHfqMSES4gylj40ElL4jH6HnfdSEUovpEV5R
 pGpvRA2V2VHiemCS5+cznmt8FGm3WDMLgQokZmsKHEWOQqHgwhZAold0dag1HX0cicGjXapLDkT
 x0d73F+wDPWPDsBSv/YX0xJknE77le6sKTCmEdVol+fzooogi5f4nju/ALiHIbfEn/hBHYbqR7x
 Acd3ugZCi3y9eWmp4Vac4zChjvKEzGeg3Lgyu8yUK+Plg6uj1D3bjIh89OX+CtU8eXWPNfesje5
 9AZBTtY61fqZ7UttiPwcsJvgKuUxaJHE1IC37zmiOCESVlljnoMZdak9jZA6Xi1Jpevm2O7IAXb
 IeJ0yfS+QCb/N7iRKfsbFOxoswPDVSUMNa42ZZrtPacJMFth+QpP3j8=
X-Received: by 2002:a05:6830:4c05:b0:845:8d86:9f7a with SMTP id
 46e09a7af769-865798d9a89mr2525346a34.10.1797350377093; 
 Tue, 15 Dec 2026 07:59:37 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm2193217a34.19.2026.12.15.07.59.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:59:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/5] binman: test: dummy-rsa-engine: make a stub if
 engines aren't supported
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
In-Reply-To: <20261210-openssl-no-engine-v3-3-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
 <20261210-openssl-no-engine-v3-3-8c7778864ed3@cherry.de>
Date: Tue, 15 Dec 2026 09:59:15 -0600
Message-Id: <179735035580.353028.786431553929952216.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=367; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Jm51LRNDQeDIZDn0618awDEVOhoXAyhnwDipg+uJfFQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIWPY5b5bhD845kpAsaoKS7vXXLUi3ifTjYM97
 qYei21qI/+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayFj2BYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ACaIH/1VxJOKy+3L+2LnpimoibG2ygO0XlAYtjx8KRye
 LeoKaQmFBZx4q9vdM9eVNtdd3vSmRYKQzHHSZSrqx7OCxgn++XD+zaZ0cKv9igTl8rc9v4fKMP3
 DEWlL8NzpFOBm/tczIyhl5tghbHB7HbTTPK01ErfW6raxcITJG3nOTr/PGoxgsGDp7tJ9WrSIN9
 Et0zf1AV6QgGRG9uNpAVEIW2xtPb4Xbhd4ASCvHShji08XhWM1GZR+umD2SQze9UVninwgagmub
 EtniTXGFGwN5Elw8KqE7vCRTc3MNzw8oh5YZRN9WUsW9bzSe5TQZ9TD6y3t1tzdr5kXI8P1r6cD
 TmLE=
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 22:54:21 +0100, Quentin Schulz <foss+uboot@0leil.net> wrote:
> Engine support has been removed in OpenSSL 4.x, so this won't compile
> anymore. Just guard the whole engine code and make it a stub for OpenSSL
> versions without engine support.

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
