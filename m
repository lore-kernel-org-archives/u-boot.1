Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58B8606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a2uqCQfW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LW8yvoo9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B117E407A3;
	Tue,  8 Dec 2026 23:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CFcSnTRlFObl; Tue,  8 Dec 2026 23:13:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07D26407B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771609;
	b=T2mTzchrG1X5UI1Gs9KjdzE6mBWdT4iRUXOWAxrjyoe4ritKx88BJshyBUwl0gvOOQ3J
	 /NMv7KEH2PT08/j2lu995Qg87QcmaAtF+kMYQNvhMRovSEnYrbRRH9pXSfg44kfudxs6N
	 zqQRQNiOe3dukgXwpCl1Sow/oINvGA/f01APzH7WROdpyKQbs71inolWBpzxPDMFfqoah
	 cI2Oe43mn1kW94pE5RQ+V1YHTpWBfkzweja2pVGNL0Cz///7OUBBOxLExzs+8lIQ/ZQrV
	 dTcc6BTySbPW16y35sfsOgZ0xZmwfa7293hZr9AWpwIelGL4cm7m8hIIzpkh7ar9/hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771609;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=46Vacvl36akzRXPHnrzF6OY3QRgfqEaN6ba6b7CTVyo=;
	b=JZ0c9wnVPu3XhpHEMeOQduLZHPNAW/6nLmqhcUxrGOv/ByW8NlnekyG4P0XS90Q6oBMl
	 k26HvT+eCP/t8iBH1uPvD+5ajnY0tE7swv0iDrzTk454wtjuH/rIwkI8qhW2I0QXNb1vS
	 FXrDso3Fii/IIviynjIB3EjnACzf+CGazA/w/tB1Pig5HbW9EmJ8xgNVrnn16nfdZxtal
	 a5QdgXh30dpCRYEJkk+B1/26prpyJp0+LJ+0IT+2ewDPX7MwwFGSqj+yy01+apIaWmt7Q
	 pM6M5sPfrNBiUZDWi3Ma15XYxp3FJQ3+o1fET5ehsJOURK0yZwXyEpKyq7o9PIb4W/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771609;
	bh=46Vacvl36akzRXPHnrzF6OY3QRgfqEaN6ba6b7CTVyo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a2uqCQfWxrwb0SYTIKYExkl4EM4tw7RUjvLiSe8AoqLiCJZPhNfppbXfMR5V7shSb
	 Ek45BC/4m/u6Mk17orygVdGuiziEZoVDt6qrt5qVMlQljpTKyrfE8dXYBoOFsNrtU3
	 mOqckH7XqJCQblWP2ZY6y+UxrFaqo5xVCauWylKFwya1kbnRJZehhJ/g6KIrwxhi8G
	 TxT1cXy/ugw8NdHAPrgqedIB/CdwUK4OZGnL86VpzyUU1IBSdnFzjGiv+hAkcmhpAC
	 4gS6wiHA7TOE0fBz5OzEgRxPbvWRjDLbhyTfxRchD9HJWzJX8xd1on6vAKDRhmpi2m
	 IqpGKREhciEEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07D26407B3;
	Tue,  8 Dec 2026 23:13:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC1587AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ADA2E80DEA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XibtatXxA7In for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC4D180DE5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LW8yvoo9
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EC4D180DE5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:26 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-716b58a4365so109838eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771606; x=1797376406;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=46Vacvl36akzRXPHnrzF6OY3QRgfqEaN6ba6b7CTVyo=;
 b=LW8yvoo9b536EeS/3ICNvigUR2213vnKDmCKCFJxbnRTpJ9MOIMf91cXIN0Q5bhd+q
 mJowAbkFaE40gyJ2AhfoKBeMNMkhdED7D8AxLFwImwlaLmTDmuK+WgEGyx04e3zMrWLt
 rDUKusxiY7adzZz2i5U4DCAdtXMg+Yr+M51i8r0b79SwUEhePR6po91j0xXY0HahqMPW
 73SJQv7Crin/4cMooTi6u468opBnCDKicnZSHBFoTN8wUFzWXvgovRpV9QfHgl1N2Xef
 /3WV18+IiFCZGcoEXtO2t1FKGJiaS5jZcHUIu9wC39FKDwUYppLAUDTOLc02JzcloaXs
 hpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771606; x=1797376406;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=46Vacvl36akzRXPHnrzF6OY3QRgfqEaN6ba6b7CTVyo=;
 b=CK1zM131YXKXRHzKQvyIbyDvQKWulaBMIqDgSrYLbtJdlXIreOqfuytanLe85WA4M+
 z+IJNryLVe3pJjIZ3pllpCM1lyBW4MtuSFmMZPYDYHKX7881wWzxxw5+5XThD4/wsp2s
 jdcnNdVJqwavw7LD6aIHca2zgk7eBC3knydGdYtLTI03RXYYOSENXH3yziUdIPYkCkVa
 97glPFaf0jHh3eZ2KnppVT+7Zw/fRwVwOCiOVvgcAbqCsFHZzSCoA6kFaRkBkdDeCifM
 wTgFIMUE0il5C8BfS50M2SbUXoSFl+49MsnDYSZZuwmG35fpXr4mluDVar0ZnrADj99n
 uebg==
X-Gm-Message-State: APuU4Z/UwsDxcvc7poHyAXZaNd6PyN9eWAteYq2JKGsANmiBnSA1T5W2
 ICDe9xjlthGqNp5olk2VKlT9KRcCS/GJK/FTVJVsqdAsteE3NwP4XrWh7W+cBmrdd3f8eowuzQW
 QrPmO
X-Gm-Gg: AZFdTZeVEfaYK16bH6yA7MUGVCdGK7o17gUUagAxFgiUUXzKkJEqsq9DGtQgMD9zXn/
 1GKdOnLZVVyeiwN5ROfqIvFHuNmH46pxdVLZvqYAqCPPM3qohgybM7h3hgAyXUt2E971Lv9l0YW
 syla6KTjr19ILb8PgzWk7tNLDvzNJm17/HN4XIjI/tbSrJSFcrhbuEuQoS/eWSawq9KdX/bIJPQ
 rbe5DHni7g67tXvZOmhlGuMnTpFVUJ0cK5qLm6Jn5vzOxZWfBZpig/AXIzz5FToaYMD55m+dVMl
 oXSjTFp0mo9cNv34UJk09CAHo7q3+Bv+myTQQ6VASIFfs04GBSXEJX9B0LqvbYEEIGpokBPBRM6
 E3GEtR9y2thLZgqub60eulUHsVs7bxRuSchcuqq/gaheqg6iTN8qKHNc0VvSnoSR3Zaems4hQVF
 EtdK8mhvPKGY4MzSJwX77Kk+/wY6hsuLXH8ESGVd9Fb54RVM8jLLpen67WIwqbVFqSft8MXiFib
 luhIxt0lpBkaHyTisR+veiiRNJEeoLpsVZp+RLA9Uee2ait9d6GBr6h5k3kwUG3ipVuvITatkXI
 DPI/RNojVpe+3mwo1LHw0WoW0UVtDOCX2w==
X-Received: by 2002:a05:6820:1c8b:b0:71b:7834:432f with SMTP id
 006d021491bc7-71c29738e4amr914895eaf.21.1796771605714; 
 Tue, 08 Dec 2026 15:13:25 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 14/14] test: Ensure ext4 file system is truly clean
 on creation
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-14-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-14-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152464.2112139.10110521309960489670.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1294; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=R8+q+xNpCqqohV5gjB+lKMIqPj1cYEVdyYqO9uIjXTY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI71yWCRTlbh8TuvtKcYQ2oGC0XPHSE07iF+A
 3teVC+1RZuJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO9RYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AUEgH/jB5LPy31ssEQsYILznuszk+aIThrlJ3pK5fUkP
 kDIGVwUBUmmC0ZxuaxVjAuZTLxabRGN027lAwnIWKvBQ6v/iNzvWHsZkYSGhUbgl4gF5yo4lH3E
 EJcnXmwD5xNfJlKaSBbzqIzRpa7ZASFCqTTlaBig7knhOdmUVbEQ/f6FS8lsQ6GeknYPgphVRL2
 X4bpHKc/QTV3h9/kx1x22mP+WODtPiP8dHel6uo7vrxyz2ljjbar1bm35fsE3hRkOloGxOytTZu
 ldX5ua1IMUxsyyFwQoZKsHYbMIU7cH+a3PbpLT5hmrFQ9eL63OXLHioC8fW+LuF5Td184BKZDdu
 s6Ls=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Force a run of fsck on the newly created ext4 file system to remove the
> orphaned file that is present despite being marked clean. If this is not
> done the integrity tests will fail as they will detect the presence of
> this orphaned file.
> 
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  test/py/tests/fs_helper.py | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
> index d6e0f5e65d7..7bfc076f05f 100644
> --- a/test/py/tests/fs_helper.py
> +++ b/test/py/tests/fs_helper.py
> @@ -268,6 +268,12 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>                                        shell=True).decode()
>              if 'metadata_csum' in sb_content:
>                  check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
> +            # Cannot use check_call here as it will return an exit code of 1
> +            # as it modifies the file system. The -f is needed as although the
> +            # fs is marked clean, it is not really.
> +            ret = call(f'fsck.ext4 -f -y {fs_img}', shell=True)

Do we need the /sbin PATH addition from the previous patch here too?

-- 
David Lechner <dlechner@baylibre.com>
