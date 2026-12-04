Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B9A606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xLXhkpCa;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PqEI77AY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E7116F4B6;
	Fri,  4 Dec 2026 14:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aywgOJ0jNH-C; Fri,  4 Dec 2026 14:31:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A8C66F4B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394708;
	b=UWOt1ZyKSgKC8LlSrvygiN2U8Yh5mlZXVA7NyLIFajTXPHwNo31wtxeFiCffSy/BTmEN
	 Or68QqrNxfJTmeoxkiTwF0FziQ4lwI0x3TsPSNHCx8AeW3lnWNpIzPAs9dBOJEcoOV9/e
	 GFV+5imb7UVDqVeyE7wCT8oJ7YffQkQgoymmRhp8Rh5T0cqE4d1gxGPqdbmxnFuDC5Dn6
	 uQm0Cjpf9OoATp02ZI+bcDZV1L2P/qzpfMeIYdVOgSKETM/ZgiKJjnmjz9fGQtdA1nq7o
	 kvChbJmm1VGO6am/5THcVapSv74HEhC0YWONPsy0S7aCI0EMHtCuo7VAFv6zcpePpdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394708;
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
	bh=ztcYD3pcZSQhQAbsm0DSD4zsDYt5iNyE64zynj0ZiFM=;
	b=g0CEBwsyKHfbcsd2rxW16rPPAepIKRPcW8VRa+IvgPHeXDGhP0DNjzZSJFJD2CFAlP7q
	 PuNmOTAyu7AXNEC0xJOPAP2Dh/lyp2EEAN7u79rBsHMB2TJF1YIAKDWeaaehOHlngjftf
	 nLzqgxO/3gAs9v5JmuHwz23Aa9SsielYXEukZvVRd8ZcyAUXyLP9J/pcKMRDHFGjRmpur
	 xwinjwNw77S5szG1Cywkhg5rSp9xOBVDq8/4Xnkm8WBaAZRkzRADbOIBh0Ouvv5SDfhCs
	 nzZFABe4WmBxIgKbs9IYSG8nCJpnGMMUsH4oPDJd1nz4PEVHajx26MHDkJE7eK4dodQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394708;
	bh=ztcYD3pcZSQhQAbsm0DSD4zsDYt5iNyE64zynj0ZiFM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xLXhkpCajhifHO2OyL42eY2D0UUZLnWvQY8MTsJvSFygbmN96Rzq/0+SEllz85EnU
	 bweKDiMw/cxBrqtfMPe/Po7+iQkPs+HZVOYepq8lbEsRFLw4gr9q9Hc0Rgsu8K5n/F
	 F54Mir99CsvCk205RzNMJJlf1YA2Pv5HcJ4/yunZBGEMYBch2W0M/D5jCzaSnY7Eip
	 PhmHCcNydXghWi9QKIfFktSCKLR5b2KAx0cTrzqPSgXuTf5KaYNzSBo4GfEsXQm3Ju
	 xiCe3at7/WO9Pmwid6I9zJJ/c2PWcq/eHaVyQovp3qd0X/z3z64u5Fa9XVRDL0oGIP
	 lXSf4puDct58A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A8C66F4B0;
	Fri,  4 Dec 2026 14:31:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08024932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE284846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HXXLARP4Xskt for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19D7B85F40
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=PqEI77AY
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19D7B85F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:35 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so614275f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394694; x=1796999494;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ztcYD3pcZSQhQAbsm0DSD4zsDYt5iNyE64zynj0ZiFM=;
 b=PqEI77AYpHKrYv2p6Nypzw5Hya7eqJs4kRJBgiL3xIIY6jm4jn5Cnd5PlcXUkpXTVw
 6R2q/Jw2+E5NPd5NFViUycRy91EOL6BunSCsEk6Rh1TenjEu0hj2CIGT6FkfAjp+T4sN
 GTKjz8D53qZYoe8JuYrwu9wXE+1T65cpHjz2kSCwsopexUKmEx5AqynnF7XcEgkgu+bd
 EGi8V2Gt6tpYvl7lAWZiAXVYZOyRKRBp1Psm1wnMeIY2my9Zd1/KS8BtHGu6z1X8Kdio
 1rkYO2zJ4SYk1AOIs1rzVOywEdw6mgAXXD2TcinZm8CjJ+0wQq3O3v6f7JPff7pHMRHV
 Eq0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394694; x=1796999494;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ztcYD3pcZSQhQAbsm0DSD4zsDYt5iNyE64zynj0ZiFM=;
 b=hXfZde3zV2xyPflUiXcjiBWO5hr5eU8hprpIOEwCgeIp2zDI/Drd7sj8PAgRXPFkSE
 9qbCJl0MDHMVU3vRKp4Ci8Gl95PmR5oqe57E0x/GZB5eegCU8D0l4YwxlYQkc3Ykce2D
 jFA1XzcZIUXKIoGhbAT9H408P51DAj3CStGe2GJJeEtocYgszqtHec9ALDzLynjNAhO2
 PDFRQ1SQi170xZZPuwEUNpJiIi+FDoFUisXHICxOz4RoISE2cg+00iIK7sb34IupcEmj
 04qVsyK0ZUxppgjioe7BoRHxD9fHAKACrY3eYsq3w4Y+pfMHKpWa+J2UwZKx1PJyi7SX
 7NSA==
X-Forwarded-Encrypted: i=1;
 AL+hErELv7v1fFm3PohvHx0e/kGp4F4PPtRGkFi32eRapTg9dmbLHk1d+6n290tPhwC+OVlMtvr8xZ4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEZQEf+Wc3tJFbq9Bk9sB08HBFIyMavPhS9yCSZ5HBkVcaKdl09
 tKYqIIm9qzwyGDj4a+7p85sRK/sf0S2Gv8B5i8FpiR6iXQl0Cfo0VlQvMBKq/6RlH9g=
X-Gm-Gg: AZFdTZc3W24BhKjZSJeD7GnJzmSXrNJ4kR4aEpo01rjXwVZeNTDxtn2UTe26J0s6X77
 y+b7rFvsmuVisVsUjPnJdWrGWLUCtd3MObB8+Pq38UNFqDeGm00ifwHsItiLr4lFfu3Y1W4SgjJ
 awVLTOoYcruRhdJ5/gxG1HaMwddOp3Ya8ogOFyiF0aH4OFGUqzzdwcrFnRAX5NU48ljqE6Gh/La
 FngohDNB6H1mxu3wE4TCwOM9VT7KyBBTRiBvE7sUnlzCuWXUyXUqePVVfBNAXsVMXLlqUOllFj8
 W+66UOrGqOQVGGj+AGzHMMFSGYjPJwPmNIGiFwOUfa/lTw211IqrLTJ3RaUCPxhXq3J05u+K6cT
 /AvSoEXJGxuo6ZzJPJu9y00bL7rBNPEPEId1y9sTAu+5FXupqmaiWGtekJ0NTfhF3lr396s13e0
 SUgae8H+h1C/K3h4lELTy+nJSEUqBZ7y0w1cMt1V59gdT+SDSX3OjuhH7fcOuCt0o+OWgnPbWRk
 Oy2IgiInR2kiT7xmwLGzoH6E8YGQbOGY0HJj4e02ItE2vSv87KjXAT82WpyIAU8Dxl3KZ4OsvJI
 qQAvundp5w8X0wt5qu4sRMxiRRqTXdiSTwtlDrY/lJfPix5DqNU=
X-Received: by 2002:a05:6000:2011:b0:4a8:cf12:6f34 with SMTP id
 ffacd0b85a97d-4d1e236036dmr4895001f8f.4.1796394693752; 
 Fri, 04 Dec 2026 06:31:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 10/11] net: lwip: add TCP Fastboot server
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-10-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-10-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467891.4144025.1451015521727860190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=591;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=OLBHr3B5pZ58NXKjeJ32eLTlqW05zWHquYP7wEBsPcY=;
 b=K2NVZucMz0mI9MZPgURr/lm6LqplUOeLOFLL56McmGKg8FvMR6tdoX8GHyhGvrRUBoVuriDOd
 fx4byR7eDr+CYT6BQkpsv56yRKWUnXN+IAo23pYI/e+BX/l60pfI5nH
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:51 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> Add the lwIP TCP transport for Fastboot commands and downloads, and
> select it from the fastboot command when enabled.
> 
> A TCP frame can contain a command larger than the local buffer but
> within the protocol limit. Consume the complete frame and reply FAIL so
> the stream remains usable for the next command. Reject lengths above
> the protocol limit as malformed.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
