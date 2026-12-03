Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549E3606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jMmtnwha;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cFH7lIve
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2DC0864E6;
	Thu,  3 Dec 2026 18:05:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rhNG8C-xvZS3; Thu,  3 Dec 2026 18:05:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D269F866A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321149;
	b=TRCJr2n1GHXu+hziI3EBwHs/wGWgMKhgDpxDN72zKJQJlZTRKqJ88bOeZSUTMUJaohGU
	 u7KxiollJUZJChDH/cnWsY8xgYOJgTT11w5wMYRMZBl7GnGSef2EkK9ukujOObaGtYjL5
	 g+z+Bvz0H5XQsItfDW6OQZONPTMbvt5qpns5ACC/7CeMTGJBJD3OnC5iAKMJfDLESbEWC
	 1O1UhnqoPthijCIkxZn4tJNmlbgyM9vdQTzTq39/F7ce/OwiWEHZLJ51CFdbxRs5lNMjj
	 Dfo2k5v+36BYKjpS3pVQooX0U5mJFVL+pIkCe3kuUzUbGxOC+H3k65zEOKKZOpgcWdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321149;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ap2XBDIat4U4PGOqg0IFu5Xz/koRkcFBNg64texHRJ8=;
	b=tBcevV1uO7Lvxqv35zRXNOWR2bCIqVXMvYpwL7dWXOAFrovAjWHw9doXQDXDtHDQbO3a
	 Q2nx/I1C1uElMqZ1OOgJXw3l4dDS0TF1hVHSRnBVwEO2Jrx1lXvCxpGnMrOanEOXhVIIV
	 oHGhWD/4iDReGCAuI4IGGEWD3nSNf6uWLbKxj23UFlFHYTMqVvNtERLGC2NRBQPzEM1z1
	 bYHnoQza7RBIoTMytK5KvwZssQc+ahPMMvsBbmPacEcGXqkxcO7kh/LJ4ZYIRVF6dxxtR
	 jusZ5M2V2jOnpkaggINXLCfy+rvT4EubLPkWl5FyX2/7TPKHnN9rmkuTsGoQizicsUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321149;
	bh=Ap2XBDIat4U4PGOqg0IFu5Xz/koRkcFBNg64texHRJ8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jMmtnwhayvfTZuEtYcmbERoQTYJlmEZxQkMxlQn9qcLSI9g3OIj559xpt2TPxm9Fl
	 kfTY9OMXcujLwC6RH3bnruZ80GCJZGRn8i8AUHJfsiUsrvydmAbKUgFWYw6x/hB5Fg
	 Y1q68/GQxo0rYR2f5BIRKZXhzSZnRyjOIBYinYlKEFrS8AXTV6ZnrqDlsqrNFkDVDS
	 OxYDk2N7TH55GKLErea4kjy4g9AWbGgef7VfRehGBJIluUHU73psCjyzCQjWc3/rxX
	 e28/96g6BzUzBMELtG1gUlsdU2Sglgl1Hl+L4KxBH7k95XWXmyYOpLsCwnuP91IC+A
	 +rLZgFcYLWNqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D269F866A9;
	Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62C883DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 543D961623
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BuBDbzV-6uD4 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 67F1C60679
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=cFH7lIve
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 67F1C60679
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:42 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so106823f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321141; x=1796925941;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ap2XBDIat4U4PGOqg0IFu5Xz/koRkcFBNg64texHRJ8=;
 b=cFH7lIveJbSJIcM6Zd2unakcsor6VTWicwQJZTQ+ad1+PkgwWNoo832yuJjOsnsrRu
 qLFf1kpOfV8fb3BQxN76+ctEsV5BctyASt9/ZlMsXw6F1LGRT8nfcGaemJOU0P1tyXwM
 Ig26Ae4aXQ4XI6TeWdZ4jCNFOiQNoh3T3mkx0rCeBQzbuGGz6SEbIOuNcvNwEJKtvmti
 /XaMODYxmS1foJhKuH3/yLAhLgDLwbULvErBAd026RGukk6ZXXkTdYq4GZJ+swpUQfMB
 nsWpgrfywXHfhyk+0KZ2KL6om6Cz7vOCAw9g4UZm82fN0ElGBNLieqUVMoa/Y/pjxzCe
 pcTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321141; x=1796925941;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ap2XBDIat4U4PGOqg0IFu5Xz/koRkcFBNg64texHRJ8=;
 b=iB/NOpqI1EBGsdAYmURSFUHn0RQM4sXotWPU1UB9++nt+Y9UAxlaOkzuItZX3gPm82
 mNPIyyqTng2agRS0yMSZZhfN15c6qG6Xn6Piur8nnGWtGPxI4CtxO3UeOv+4DBVz2vqu
 YKqM1y7V6sERVlVPD21RI8N83YtkWK1xK7EOmVlYV7IZAgAazLR/CNIc53qEXqpPLc2M
 BJvbuLID+2+G3frcYo0/S3hnRdm3i4utFJKStpDmnZQHk1Q/+5CjVGK8z5BZQ9f4fTmI
 WictFyFhnvOPuHGAVTpJ/8iOg5tdCKfmJNBXyn9lpGd7HQOYNagvRO7P7uVADiqgwX+Z
 QEkA==
X-Gm-Message-State: APuU4Z+aFeIhmM1XyACSKuFmmb/vvZYowE0Jq850ExU34UILMkO4Gq7K
 8QTwuh2Qrx4DPXovuKEo7FJxQCnk/3Ha+X6CrjwAwosQhSfbAGHJ4cIdJIDn0VDM4p0=
X-Gm-Gg: AZFdTZeiDhOgMkGUa3r2udEdUJpq27nbp+PWPcFhH6YnuqtBw7IuOuzvDrfXOHhaMaj
 AQYVqIHilH0UkDpuP3QKs5caCgnOPLBj9nAxjSMkKFE8YUjsB3sFs6BhXcWOMOuHmphKY2/LtpZ
 fanafeQKSrbtaljS16bhe40nM8CRUVPwauPAY1ufnCsPpQ5nXkP5YY/UFFzhtPe3JlZgzP/xMU6
 +MWL/SAsSZrQ6/VhCnn0UyNy3n5zX1Ses7PiAl6TIaABeIxmXuoHNgKSmHjz+2K7bNy/6kwnLLv
 yrPILub/o0UAh4qr37TYGPNC9hmJVxc0V4WV03o2yrnvMzhJLOfXTAlFfaU94pcIW4rtPMr5ve6
 PPbjNMiLvHgpHq2vNW39KjIQUOiywa81sUh+cVHATvYzm8yxHQDEdTYyO94iVdxMyOwxIMRJZRF
 hW02PWHrIYS158UWeyEg9UNfrK4Pw2ILje+IvnTwW5lIDHXhF8d3tOp6ho+s5RXOrSrHxFxc4Bb
 WLi9d7SUjIV7Cej7Hj1eCt+8dZxjy6IJGAHslxIoR9i5ULsnRcDVwqCYBKuUo1yAOhEMklrg4nn
 Z0Gfm3e49fla79B2bg22yKgtceaZiHOtTLCE/8La6a/nthffD30=
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id
 ffacd0b85a97d-4abb4c7ac0dmr98996508f8f.53.1796321141019; 
 Thu, 03 Dec 2026 10:05:41 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/5] riscv: spacemit: k3: Add SPL initialization support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-2-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-2-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113397.1655575.325906576681536214.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=959;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WZtPiun1iXJE6S3OHqzi8D0WLCmDYOMyISGAjbzkKCE=;
 b=fEBIKkW9KW/6+s5jPA3GrF4kQA2kA13Te1PnuyvwhpKMhkqA5pzP3jXY5Eu2gznnPgWfAYHSw
 G+9OmD5IOPABiHZZpAcy5L99liuesvhc1YmsI8bfbTIHVATGM4/eUPk
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:31 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:

Hi Junhui,

>
> diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
> new file mode 100644
> index 000000000000..390ec9e73d77
> --- /dev/null
> +++ b/board/spacemit/k3/spl.c
> @@ -0,0 +1,97 @@
> [ ... skip 75 lines ... ]
> +{
> +	int ret;
> +
> +	ret = setup_ddr_plat();
> +	if (ret) {
> +		printf("DDR identification failed: %d\n", ret);

The cover letter changelog and the commit message of 1/5 say the
driver falls back to MT62F1G32D2DS when the part number is missing or
unsupported, but the code only does it for an unsupported one. When
the EEPROM has no part number entry, read_ddr_part_number() returns
-ENOENT, spl_board_init_f() returns the error here and SPL panics
before the driver is probed. Either this error path or the description
should be updated.

Thanks,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
