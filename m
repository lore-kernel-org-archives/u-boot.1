Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FBF606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hbFAyrgN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGvf7aK3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFBD5405B2;
	Tue,  8 Dec 2026 23:13:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tHu73GmIhgPY; Tue,  8 Dec 2026 23:13:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A36E40587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771587;
	b=icOIS11XCSPaHEI9UNXxESpb/xPn+l6Z35RW/98Tt5+23rePkyqJBYnTUNt6j2MAjfxR
	 MKey6VT7U+9M1kaXLdVxuFHiq9nx51XgqO8DEtGzKPPsOV9j1U0vx+5CobUJTwxAlSG/r
	 W9V1ovbDV5+ZT50RqBqLXjnvpUN4fXKlcnkLvbNbFMk+o0uDc4P6ceyY98I4WTSBaCkdx
	 6SFY1lsSkeJodPut6Lt6htIS+EiD4qcb92dXz6DFbz+2ub3bWglx73MGtf/Wnff0VQKBQ
	 hnrp7nc812hPnyL0cSgHaGGibauXlAAV1Z69Wh3iVEbwlJWOyRsNjvlvhvZctYFhJ5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JM3NQaPdZDSz0Q09jhlrHrZeq72LcZ6zpgqwh8AAn9w=;
	b=UccHWX65wyUqrvH93TBxdYWjOlKYJGwSwImCsq7B+cLqFv1FLl1gKJZr4hjlXptBkocC
	 mS9UF9UmouwIE+RO5bfJOfLSOhL8Yn5aax5PYkbH2SirvW2yQ5Q3ZkNEMvdTy2fzvIeku
	 8Zv4dFrP6AotjFKRAzrZc/aUMkV4Z6jYF1INvsteYVDlu+q25veitdqVCthWGFGE+HteO
	 a8iGyiGq+TLWz7phG3s5L4fVIojBxj60IsLcunP+2Oe6QuWrqYH9FEu23LwN0CpOYX4Zu
	 Feg3V4/1YYD2StcUXyboeQW1zKhZVW6O8Fo7JH+LIYaXl1kxFxXMZt7mNxxKGDCTL9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771587;
	bh=JM3NQaPdZDSz0Q09jhlrHrZeq72LcZ6zpgqwh8AAn9w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hbFAyrgNq/Siysf1g+WQlcPsP/cK64irTq/qsFfBrjBI1pxhVKlBHqkZxe1Y8bzFD
	 HbmVmzsfAt/JFzi0IZDLON4ISG+6PIKA6WFG/TJzBAig+1hWgVNJaJ3PlR4M/02F3J
	 cyNPpeMrKuOPR9sSEA2ZE5QpuL+kLrhWjqshk6DCDPxq8zuaA8wBBA6/ZnBH8SSTdi
	 3zd0gQH/MF57bx7Z1xaKzhcclgORbZj/sEYi/jb+I3eNa12dnwHSbiEgBGK/6v026v
	 WwM7we+ssYPulaVrARmirphEXN7uJfsySZbW5gS8cYBisUyRV0sGNF/hIeeIZ8ualV
	 z+7+LYeZTg57A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A36E40587;
	Tue,  8 Dec 2026 23:13:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A0B67AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0FB0560AE4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVeIf3hOZfbX for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 53D5F60AC0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dGvf7aK3
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 53D5F60AC0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:04 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-6d68de53053so247611eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771584; x=1797376384;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JM3NQaPdZDSz0Q09jhlrHrZeq72LcZ6zpgqwh8AAn9w=;
 b=dGvf7aK3jFHB+z+6ddKMa6EWIM/RHJLsmft2CzCFuQYukXWm1AmXZa3wxi5yazzXL+
 LhTpgUkyoGOv6FB1clsWTBv16prGt94jJG8kHClgNDfiBFvZxYstF2SgG3siJ3rCHFPy
 MbDYHYPr59/wXB/8Gy+FdFrK3yiQAh1PK9cLk9IwpU+sa7qU3gOskURbEj9XwRXplrxx
 5bi1RpCevSULY7Wh5s4a8dmoSHS8s8H4icXz+x0Lg9vuiHPBQCgZ6Pk9GQ1snPGR8AIt
 XGez/CgiFWx8al237DP7bqW0AGx+4hXSioKwX3qvjh7Jq4ziiDHadVmluivkrlSN2GHe
 QKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771584; x=1797376384;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JM3NQaPdZDSz0Q09jhlrHrZeq72LcZ6zpgqwh8AAn9w=;
 b=xMM0thLDKzRm60+b6fWJm/Slg4nnlUXhAMABr0Zk/S2i0/a+Sk2fA6m2hNTRd7N0ga
 9dv9dcfZAc6seeNrEAsUiZMcHgtVgTvW5cRwBtnvUuTfGyMnS2qBck4fBLkOwu1r5ZEM
 QtqICDY1TXGL9Pve8n8N1X4gVkAE0i1FUARmr3OuGSipsaVSZDZLoIlE29s2ScMXy6Mg
 poQ4W4H/8ibonx73dYbMfVfwKNRwQSOVqai3V8AqxMv2Fze8N21a6GeDHcabj+azn8IN
 phfKNub+T19wzYHqNsCgEEeRL7V3D9T4HSC6ZvpigmpPSdQxHVbXKveMc4BxlGI3c313
 Bshg==
X-Gm-Message-State: APuU4Z/NM9mXs6+SBeiucd8JTD5Ela4g7kRfi0C0CPhjnG9dpdpBQlm5
 7aOkFWHyXQfrGJfxbV+YMM0pL1e3CwBhNgYlr2zsEyLoxNFAjKR9k0ovPRpRhiJQPj81l0H2Qls
 dTHpK
X-Gm-Gg: AZFdTZdWWABm4yhO3B3gO0zQ8xh5tWLHosALKHGvu6KXIeX4QkyXokyYX6nR2Wh4H47
 2EKEHBlCSvnUu1RE+RkXcDpZUCs7N9jgx+tLIZzP2DcmV35rmYhq0F+biAdzeyfee1H6XPWyM1I
 3PtzTa9JknSftTbgKKz2ehB/ETLZsv+TnlBXvXJUOtAH6luZyHNvPnS9DKH2qGSPaSkOCI71r5X
 /dT4nBmbtEoZav49GPRM7jDvjQGFILYAntr85GqB2Cwpy4fG2WSvjLuPGgcahw5k+18kdPyjYL5
 gvH+ATAuUcHowEzypYdbrrI/ZNLWByZLkNLFKXAdQSGnfWnitvurka8KEpaNe1XRkzG26dKPKBo
 ebOnfoxGqq5AhiaYRZZuCGiGKNr3l/C6BC2FGlkea6TK/cLAPM92CVV/pLXn3E1Y3ldl1LVtQuj
 XYqMdSXRtUMvJXrbPy5AHjmbHEP4ztK6qHAzU9p/7vD7v8jm05cyKq527yQIDYoqlrzCVW8SeC7
 G9lARDJJVADwZiRDZB840hA7wltYeHXnFBM3lqCBwK1evai3ot01PQS4yaXz3DNLrqrq1z8l/rB
 u0KZ9QSy8C3hnQmgm3NiVzEXOb25dH5+vw==
X-Received: by 2002:a05:6820:3392:20b0:71a:f2a0:a9aa with SMTP id
 006d021491bc7-71c29baf632mr504832eaf.23.1796771583970; 
 Tue, 08 Dec 2026 15:13:03 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 02/14] binman: bintool: Do not add empty argument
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
In-Reply-To: <20261204-qcheck_fix-v4-2-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-2-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152460.2112139.17310696822230338998.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=709; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=VwGZ5Skb6fCah5irtennd5STApkGUYLDhGERZAkK8mk=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7NM41w0KefbluEqN4foaDYtgnPCoHsyuvIg
 atlK3ZqQaGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiOzRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AmocH/3VqKKLef31uDg4hHAnndUc326qPeAm9onL8POt
 rFSuuIV8f98dw9PZ24SmKJSVYz4QrEDps1eMRjIimxkSVZZkDEqx9d7by0sZzIixW2WkpcooSXm
 0W7iPwqWpkAx5IrddtIfRjrGVnQigU/pqfgQ75kWYHrHe552QXdo9Xpqv7LvLUV36ZABH/9ZZjx
 Flhiw2TZWFLHkGFyxTpSi9bwwVXEYcp858t+9pPG3PAFpdxD5VscpE3J/YTb9BrWrotvGFjN+G/
 YsrVGDH+URhbsq6yJFIyWvUhAwYwq0CsqkfL1nh8X439wDCe/sZ48Ne1Df2R9wIvS0VkKB9FNBh
 m96U=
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

On Fri, 04 Dec 2026 18:13:37 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> If lzma_alone is invoked with an empty argument it will emit a message
> to stderr. When 'combined' is used to examine the output of this command
> the content is not deterministic in that stdout and stderr may appear
> out of order on occasions. To prevent this situation do not add an
> argument list to the command when it is empty. In this situation no
> error message is emitted only the usage and this is always sent to only
> stdout or only to stderr depending on the version of lzma_alone.
> 
> [...]

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
