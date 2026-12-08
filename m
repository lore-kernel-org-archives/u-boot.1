Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7F7606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B0yJaVwE;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iHe1CrE5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C635409F1;
	Tue,  8 Dec 2026 23:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UW8saskXxkni; Tue,  8 Dec 2026 23:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA38A40752
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771602;
	b=NZuOli/+eYSmMMrl9X9xd+8klIrYopuv343Ss27W/08kgqyvkIJINNRdQL0E2Fw8oqDw
	 n+1nqhOlXoZB+SoTVkIf1wyQ14KK1jWRmGCvmf/zI3TtE1kXUmS4nZ/W13MkaPSzhj34b
	 ZDS+Kc7pQFHGzyvPobMDLVrj2+y6BcSR556u2gxFYlEUjpNGXjLf5VZJQs0Dr1NgjeA60
	 fvlFjj6oJfSqPDihPYFepGsi/JwLoZDQAx6wxkJZJsOJWM2LNlHuorVKU9UVcy6ed7Eju
	 XpHfHIdwXvBSZbc6rIlj1yxbQck4iy3fW1LazFbYww8dg3JNTUHzpB4LpVcIrHU+HRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ISpb6wzh+iGD8hfdFYdT0Cra75zXy6GD6osMYzoizjQ=;
	b=Zgz3znzq6GQzxf+sa5M1csv/PLBZ2Boebx/BXvQQw2y9fPb9cp6AaRTsmOjMTQA3GWoc
	 XNkaW2kScYVHTt2b1O+kRpo1UmNUdTHflzSM6ghVGr6OFpLXCJjccZWMfWGW5aGLulpob
	 WN5VY1F26zW1MsGMOYGWAkzmQzGZ94R3pMyQzSBo/yfUojJ6NDdSXtvnpq/96aWzLFf1x
	 e8wL5nChVIGptagSv7KNyki3aEKCwRXtkYxGxkMAxZnEL2xO6XIs9MBojZnXuJBD1k8bE
	 IH7RtoyDjV8p6qv6zZGvbKaLWuKPIeVkgazXutZm9I4JE+x0h2jkZzhWTqr2UBo54wQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771602;
	bh=ISpb6wzh+iGD8hfdFYdT0Cra75zXy6GD6osMYzoizjQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B0yJaVwE7DqX6+1P0OQdFdVq0lPSbeCJQMWG7ReCdUD2pWZz3hCTiFtOCuGBgtXLF
	 yF3MuIqWDMsXVkszsZxySWniMJnIbYLyEgMqXq3cpYZOIea8uVOISOp9PfxBib7D2A
	 TW5oGMRRT8Fr2VrZvUSa+Vp/r1P/CRxznOgFgaN9KxBj+zXWqdOeO5pie++KFhJHR/
	 +ed0Ardsj3qO/ZlgLmPz/w6fz/TiN4qalM+5l0SqjXgdkQk1aNhJ4wAgBfmFaGiIYr
	 XECJP53z/4h3vg1SmneJI4o42RaxPLEIlOPxVjcKBKP8mlsfejqxh1xtPIIsBnm/6B
	 bgge9FcdnNPGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA38A40752;
	Tue,  8 Dec 2026 23:13:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A3798A14
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A0D6280DEA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPhbRWYM9r3n for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06D6280DE5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iHe1CrE5
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 06D6280DE5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:18 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-70b875f6f1fso278337eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771597; x=1797376397;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ISpb6wzh+iGD8hfdFYdT0Cra75zXy6GD6osMYzoizjQ=;
 b=iHe1CrE5EMQLw2Zt6Sm9uBU/OZ0PriuvjiFga9XhClSrpmWt25A0Qh8kRwSjmO1THP
 POYuz5s/KbXR156OL+DNu3zsPA8+igV0N5lwRn2rERsJNb+zB15AM0BzxLxdFIFR8zwE
 0QZ9n2z4eoz8063CR5zeHicPylQlgDAWRDRSwU69fJ7X+nevrhEAp4qrMCTRipeG5hof
 HoOwcO3fwAL9/Q0bU2xOnzJZpzfKxJwMADuN9UKlV+WWbAlngwf6R85k2NGl3KJ5SimD
 V/V+m3BNEkjJvDH/c5zeJLxGT3NXps0yr5wcvmyKbSH4q/4y07zl7H9bgHsaaeExxpsl
 CFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771597; x=1797376397;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ISpb6wzh+iGD8hfdFYdT0Cra75zXy6GD6osMYzoizjQ=;
 b=mX4bo5p/HiTIPrCUF6cufXe6VYuHBEgMr4OCFxGJPPBQp5f6hPISAtoPcCjbgsiuUC
 OxNxLEcIPczc4xRcRQ1hvNClxSUaQd8NQTG3qwVDkSxBDUVRQ7uOK1ipTe3RBMWaT7CS
 /5FOzKuMXGvgm3U7kb8c0268IhdnNpGwMxDCOjP0GAsLXYkLuPGgcpH4a+UjuMFH5j3J
 8/XfrtiO9NYwVm5vGF1OYsMUeKvwKbgYL8EfTtGMpGinjz2Uf9EtKTxCQ76qfAAPBJmP
 q05USASZOjKabDi33+9RzNErhCUuT5XO8ndzvDIQJM02XcEY3DKW+gsuPM6dco/cUvcK
 F5HA==
X-Gm-Message-State: APuU4Z9v9l4L2HkgyTWsT+TSI2c+Wtm+BBz5b8UppBfotL3dON/k9euE
 eKcc2RYBOB9yK2O7AfhKYwTYa4pjQwn1D0A58xYcP9HhM/wsiVoYZ4beu3Rk8lMl3iymGiK5BfB
 6K4sV
X-Gm-Gg: AZFdTZc+U7lbriYhwGyy5RJ4Q0KlzQFyduyN29eQXiwoUoTmc8O4UEMWWJWyeMPa9kX
 wtGx2GwsKEC7JoO1WXfDafmERlQezHXfa+Jv1T+vZFOfIDibtuYtLN40rphd0rJ8yl2UVUqZf2X
 +vzxotAKpZfd7p37mISg2TKUd7Cc7fuGfjRe0XE651xI9Yx8N5GhCJ+glXuqHffrc9lQPDsiW8L
 lrakFsMFN+k65K0Cp7VkTn59CDPGDN9+P4ZrdGiyUyyYVk/VS8akVyou/wF4QHk7kTpbFc9RJ4O
 hVFy6d1mNVe4K2hrlNCPfGDRBCTXdHufOcuh9BsyB9ybdxpXWturlX2h/ScxAJdpC8w0xzYvUBq
 +OgkSu1agvuqHhmBrVcuv0NDLYIRE4WwliZPACpxqjtNDwyp1cRye83GbGUbo6vflRV7biellKu
 TcRr/i9/tSizK6era2wpSvj7Asy/nSqWK134p6/+dIwwLpIWnvMiWN7M+2kbNVjQLC9gGTWKswq
 SDJD71bxweznGdVqPsC6gODcWW01phjlSVIlnHmjKzw5lrbLSN3dL4FYZFKrtQTvwA5OMNigoan
 cDnAVurD9PWdWYQUyay7vZ2Up0wCedIeuA==
X-Received: by 2002:a05:6820:a659:10b0:71b:7fa1:c95e with SMTP id
 006d021491bc7-71c29bcdd12mr589293eaf.70.1796771597595; 
 Tue, 08 Dec 2026 15:13:17 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 11/14] tools: Fix typo in name of command mkeficapsule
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
In-Reply-To: <20261204-qcheck_fix-v4-11-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-11-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152462.2112139.14472466020757112650.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=299; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=/dBpCz2EusWvXp4SgJgbr5yURsx4MiHuiC9gLWIojCE=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7nJXNBxCF+eTiopn3aLMt54q6cw4gfGtBe+
 Pzx5xY9ZK+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO5xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A+BwH/iX89c5kLKXyLXOIfJI1r1R1CM/tO5Ox14nXPkb
 mBwTIvcSswM8E/rqZ8kuobxkYUI6AXpRqP/8id66M1nYxcJcaKD6EHoHKhygxLJAgy+ou1xcUBr
 uh4xREpiFmBVEZzDiPIMwIo5aSx31WSoJRnZrGmVxxlg4yzxRlVFSozONMm4OHQ3HlNuKSPCPPx
 iWzN+jLb5deyjESoM51ftcQi3ZamLlgrUX9zbVVQTFKpQDvCOAmTWsovW2CB3yUaZrhE79H0Hcg
 rCWho/LVfpOimSq5JdNn/xSd97WZ5YUJhlpcRh+3zvFHVIDergXKLATAPdOYo+JCu8Hds5OQ6KI
 s4TU=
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:13:46 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> The description for the config item TOOLS_MKEFICAPSULE has a typo, fix
> it. efimkcapsule -> mkeficapsule

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
