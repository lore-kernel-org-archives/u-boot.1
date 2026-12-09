Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CDD606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TmA2SDmL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WL5gvalp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90A1482605;
	Wed,  9 Dec 2026 20:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GGRuvVyI1Paj; Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F6E1820CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847817;
	b=ewkyNwV7IlE7+KkjWn0wkYk5IOsHYNVE4Qry4skd9f4r3q6UpB5Q5aeLMj2PEJskwXov
	 sLkDNmPRZIQKYofJjas71lg6wemXRL4BebmyiyRQTWc5N1gwDA/GgdZ/K+HfUzK76IqNv
	 HEhh5Wvc6R1u4j359O4hTLyMwU5VoOX0YzdGPQ/IK1yNhyQiPGn+NZrhgzZlxZpw50V5p
	 NkKsMkGHsRXTIrdQwG1S6uLJ+qKt5n9tR+iexcJnnYcv5LtMgkzqrAiSQpZYfnWxVRIDH
	 A8OKM7O2V1/PKLzMj5vefVWCYkSgRwZ3ba8Px24JRIAK7JxFn5fxbhsDwnhA1DHYklA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847817;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=drc0uvy/7iWWEelGZvN3zVc/H7Mtdd+EeGMwJzkveEU=;
	b=bfwGvW0JBOUINn7sRce2TkfG9puoCEhwiykJIvpQ01t9YXdCp1I6vtTftyM8/kx36ulU
	 V8DIig2H9K47qaxB8xwtbBHzPTKGRzWIEQaNA83lzcdjxIYwsl0Jp0gDuY4Nooank7Mfq
	 vWnMUHrM1DMZ/A0aFAsNnzkTNWjO/lbptVIL1XBWrmUBChahQUpqdmHw4hZCeyeTOghHj
	 iz8rd8mlR64ZURs4DgwVod+Biz2JuDYtAc85Dc7OPIPZw67LwXhvjaiPGoWXoTVLu+Cfu
	 wQdXR8yLz7DeSJruTrg8EsfhiXDzq12K25VvQOYtkE0P/z8fA/6DG1Ab071nUgrb9wQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WL5gvalp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847817;
	bh=drc0uvy/7iWWEelGZvN3zVc/H7Mtdd+EeGMwJzkveEU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TmA2SDmL9xz27FHhWOGleGZt3QaFqxNCY1GcGMEeN3CO2aVKpqX5EXCl4n4+IiPQ2
	 lj9c7bf9OW7HZNrqLF0dePi/FC0QmderILbCh6KJz+I0Tdv4ZAs4d+YF4uLGiZVIoL
	 gaYVJwKq5YJvC/T1wj9yB/JzLHSPo8ucsCfm1bp7nbJ3VtlsQfkFz59njyPXVZjqwB
	 MzCygeYbLI1NPWfxY2Gg/BQNmMhJLbmvd4Z7I2wxMEOK/rtBbmOfODDNcW3htb99Ik
	 fCYfO5vHEAgk15ZMFO4V5lo+7C4Ip0VH8b1Q5Za6CrzIdIAFvJsspFSxIFtUL7bfAI
	 +fGhEAi5Bi5qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F6E1820CA;
	Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D23712FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C0CCD820C9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reaFyOWQbtDw for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4780981F6B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=WL5gvalp
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4780981F6B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:29 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so957547f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847808; x=1797452608;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drc0uvy/7iWWEelGZvN3zVc/H7Mtdd+EeGMwJzkveEU=;
 b=WL5gvalpFI6EneGG3eGrsWXRzsrkCI92uLoFwkwuFBbZno/rPhS0Flz+b7GeUN35PM
 bxoVP2OF5oNWLUProeybAy+OPW8KlaDgJ5dy1JB2my6RK6bcaBQ9QxejBOIScRNWBD5o
 lz4Oxbk8cAjzEeM/8MG5on/BCuZNQ/TJpvIF6nwUQpX5c470TEh5EXbyuFLvLkv19RFL
 WM4EUjmnBq+e05gYhAr3Ud6fRcl9VOJOcmPbtQD4TvIogyzj1v3afMdIffMoB0xfRkJa
 U9BZgPLxYGEG+LYGhZwhEaCHrJ+07k2bFk/CNxv2twfKODwtD/5nsExe7KepET8CZxJt
 TvVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847808; x=1797452608;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=drc0uvy/7iWWEelGZvN3zVc/H7Mtdd+EeGMwJzkveEU=;
 b=WkN82xwrPhw3LOF9YXsqMuY5+jCd8FodD4lSEOBTJWJ3iRSt51lpYCDYRSh1JiyCJR
 WUs9YAoKd2SRqNa52yodyPUWhAax5eGAMyuoi0m6i1ql0PYPbrd0xqTBbZaSfldjrq81
 tgLRTbVNYKWG9+C/ruccA6ssRHO9RoIEl3/6cPcvv2dHeWD3rTmyunGyVJZQJBh+5RqU
 v7gJXHtm5VYUG0HKFQcJj08NNQOY+WV39S3cnrKlIDCPuXNAdYUVGQU09NDXC5onEzih
 16Kt75uuWbCG4aPXIHZe3/gxo9E3XvJ+pUHwfM8vilKdOzJDtBILs0DIGu9BZaPVomKF
 wKrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF3oV8eklmiu5cFKO9PMUTxATf2ZV7rBJARxHy56J/usjtv7eWESNL7jq3ljGAKcPMjdLUqRP8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8KSbT1YcmK6M+I4gUcGPWYav0+zdXgqZsIvilj3psc+Y16RuV5
 WAURwYNFA+1ekFP242tufWii9jKOPSaLOr/kUUf4tIoTznWiylB5XbO7yKcj8VusWI8=
X-Gm-Gg: AZFdTZcl4HtQDSk8geG2Z4SElv+122QImRKRrlPyuodyxtZ7pV4F1AvLvyOqIQ83JtI
 OX6QYb3uMefxUuEE5+Wd6+ssHz2uvHiP/MqnM+AYiJzamQyoU1Q4PcNi5TnODDpHFk5zmK7MIUC
 gS+Y4QLf7tRx8UwTZYkO2VmJ2C2XOZGE54PAD1AEq22OZaAEmItX8yUh005r9FA29u929kn9G4+
 mOuYiI/2gBaC6cGdRHX9Of2KG7w8RAaouxxfQ336Awg2M38UPMonDBiL2i7yd3jVxSNrQGB4ihh
 A89OXZWZUuoQbplkwU5KpEi18bcjNS4IhIfDiPGHkGcaJjxZzJ8UN5FfmMftCt2giULN7F/KrnA
 PRlzOjDTtdglu/406+wG4BdCo/skLIBw/ORgiKeqKfF4l3qbDfF3BCQ8DWn13nal9qDc74yt35B
 K171d4Xoq8wx3prJbvTABazZSiSyxDgMTPIDFUwJv5T1yqhKuySt6CPwlsb01l4nH2ap9Z6Serh
 4FYV8VhMN9nFeSu5I2v4zbBFaxMGYYhpkGqvtnKFqXH904UqLrPQQ/65sK35ws8z561gG0Oxllg
 uxJ2hWIZdNns5HCVhzQnE9pcEZkjqcF0H4ACdqp2lv7Okeudy/gLWLkd
X-Received: by 2002:a05:600c:3acf:b0:4bc:78e:3a70 with SMTP id
 5b1f17b1804b1-4bc0ed40540mr70618855e9.34.1796847807986; 
 Wed, 09 Dec 2026 12:23:27 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:26 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:12 +0000
Subject: [PATCH v3 04/11] clk: move U-Boot CCF to clk/uccf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-4-ed8c4cf6fe1f@linaro.org>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=12252;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=gLkq2gz56D0Yc26BfA99aFFMAVyi25aoroubsNzdHVE=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi349dmZKjNxuV8Opg0vKZM7kldN0POwsJgp
 BvC1IypnPmJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLaBjg//YPGEXX4Il4L/Spgisx6GDOnUNK8XAT5
 A39FdOMHlk4VtXX+EI0KSYLc7N3PU1g8nir0Ntd2sxqfH0xMJZdvaXPE6gqC8smZWkNkgVJdloh
 sb9NEN4JzaysidJkf5/ZvzvKPL/pXPfujOr9no3mTU0RwiLdIlEkb1I0fyiOP+vRvG/9zFvSv04
 eNDmtzRXFh5UcAwUoH5aAZ7TThHT+WLGVpvR6GZ03q5BdQaEDdpb6Mj4zdblUbFLgbW2Pz/i/XW
 WhHFyZTnI7NVjzgY1I7KveCaE5gW6GtFKbH6fkutXoiXIsKHoPnXSugdd6Qb+OO15wtV0X3ebMA
 JWb7KmMCeuAe8uZX7i2SBgZSK2laSU7hj15BQEeIBQX4fNqp5D2Uh2PQCwqXoh0e9MLOcXDSKIV
 rBLtYLzE5E1fhDs6JvrlSBC1qpfyiHDq3Q5xDiJqF/EyW5XO4oVTct3Qji61Q/1cf3yXk26mRw5
 3ZxkHGlBCamj21sgezNWrNXmPemggp2utDXHy6g+nMdKvePATgZWM1NdIyNa989UgYZtILoyKyj
 iNk78erc6CrNEuy0JqbtLMRMPT6pES2rd/Qo9ZICDU1j4eZ3WQF9n1hRDzCT6ljg5MSJa6qhzGu
 u+kAzURzQ9j3ADS0dgcoT/XvIfzSMeizsdphaTwvND3WSt2swvAI=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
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

Prepare for the introduction of full CCF support by moving the existing
U-Boot CCF support to a uccf subdirectory.

Due to a number of incompatibilities it won't be possible to support
existing U-Boot CCF clocks with the full CCF, this allows us to support
both. While it may make sense to remove U-Boot CCF in the future, it may
be necessary to continue supporting it to meet space/memory requirements
in SPL for some platforms.

Besides the file moves, the CLK_CCF and SPL_CLK_CCF options move to
uccf/Kconfig and are relabelled "[uCCF]". SANDBOX_CLK_CCF now depends on
CLK_CCF rather than selecting it, since the full CCF symbol added later
is mutually exclusive with it, so the sandbox defconfigs enable CLK_CCF
explicitly.

While we're here, fix the type of the dev argument of
sandbox_clk_register_gate2() (struct device * -> struct udevice *) to
match the other clk_register_*() helpers, and update the path in
doc/imx/clk/ccf.txt.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 configs/sandbox64_defconfig                        |  1 +
 configs/sandbox_defconfig                          |  1 +
 configs/sandbox_flattree_defconfig                 |  1 +
 doc/imx/clk/ccf.txt                                |  4 +-
 drivers/clk/Kconfig                                | 53 +++++++---------------
 drivers/clk/Makefile                               |  7 ++-
 drivers/clk/uccf/Kconfig                           | 19 ++++++++
 drivers/clk/uccf/Makefile                          | 11 +++++
 drivers/clk/{ => uccf}/clk-composite.c             |  0
 drivers/clk/{ => uccf}/clk-divider.c               |  0
 drivers/clk/{ => uccf}/clk-fixed-factor.c          |  0
 drivers/clk/{ => uccf}/clk-gate.c                  |  0
 drivers/clk/{ => uccf}/clk-mux.c                   |  0
 drivers/clk/{ => uccf}/clk.c                       |  0
 .../{clk_sandbox_ccf.c => uccf/clk_sandbox_uccf.c} |  2 +-
 include/sandbox-clk.h                              |  2 +-
 16 files changed, 57 insertions(+), 44 deletions(-)

diff --git a/configs/sandbox64_defconfig b/configs/sandbox64_defconfig
index c54e1d8141b8..03c9d8563818 100644
--- a/configs/sandbox64_defconfig
+++ b/configs/sandbox64_defconfig
@@ -134,8 +134,9 @@ CONFIG_SYS_ATA_ALT_OFFSET=2
 CONFIG_SYS_ATA_IDE0_OFFSET=0
 CONFIG_BUTTON_ADC=y
 CONFIG_BUTTON_GPIO=y
 CONFIG_CLK=y
+CONFIG_CLK_CCF=y
 CONFIG_CLK_K210=y
 CONFIG_CLK_K210_SET_RATE=y
 CONFIG_SANDBOX_CLK_CCF=y
 CONFIG_CPU=y
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index e8b462e7c11c..61ece4d8704f 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -197,8 +197,9 @@ CONFIG_DM_BOOTCOUNT_I2C_EEPROM=y
 CONFIG_DM_BOOTCOUNT_SYSCON=y
 CONFIG_BUTTON_ADC=y
 CONFIG_BUTTON_GPIO=y
 CONFIG_CLK=y
+CONFIG_CLK_CCF=y
 CONFIG_CLK_K210=y
 CONFIG_CLK_K210_SET_RATE=y
 CONFIG_SANDBOX_CLK_CCF=y
 CONFIG_CLK_SCMI=y
diff --git a/configs/sandbox_flattree_defconfig b/configs/sandbox_flattree_defconfig
index 0b048ac085b7..b70de96457c8 100644
--- a/configs/sandbox_flattree_defconfig
+++ b/configs/sandbox_flattree_defconfig
@@ -102,8 +102,9 @@ CONFIG_SYS_ATA_ALT_OFFSET=2
 CONFIG_SYS_ATA_IDE0_OFFSET=0
 CONFIG_BUTTON_ADC=y
 CONFIG_BUTTON_GPIO=y
 CONFIG_CLK=y
+CONFIG_CLK_CCF=y
 CONFIG_CLK_K210=y
 CONFIG_CLK_K210_SET_RATE=y
 CONFIG_SANDBOX_CLK_CCF=y
 CONFIG_CPU=y
diff --git a/doc/imx/clk/ccf.txt b/doc/imx/clk/ccf.txt
index f47ca8832ded..2a429f9630e6 100644
--- a/doc/imx/clk/ccf.txt
+++ b/doc/imx/clk/ccf.txt
@@ -71,10 +71,10 @@ Design decisions:
   Clock IP block agnostic flags from 'struct clk_core' (e.g. NOCACHE) have been
   moved from this struct one level up to 'struct clk'. Many flags are
   unimplemented at the moment.
 
-* For tests the new ./test/dm/clk_ccf.c and ./drivers/clk/clk_sandbox_ccf.c
-  files have been introduced. The latter setups the CCF clock structure for
+* For tests the new ./test/dm/clk_ccf.c and
+  ./drivers/clk/uccf/clk_sandbox_uccf.c files have been introduced. The latter setups the CCF clock structure for
   sandbox by reusing, if possible, generic clock primitives - like divier and
   mux. The former file provides code to tests this setup.
 
   For sandbox new CONFIG_SANDBOX_CLK_CCF Kconfig define has been introduced.
diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 3f39b36949a6..d52b85dffe19 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -10,8 +10,25 @@ config CLK
 	  a particular clock rate and check on available clocks. Clocks can
 	  feed into other clocks in a tree structure, with multiplexers to
 	  choose the source for each clock.
 
+source "drivers/clk/uccf/Kconfig"
+
+config SANDBOX_CLK_CCF
+	bool "Sandbox U-Boot Common Clock Framework [uCCF] support"
+	depends on SANDBOX && CLK_CCF
+	select CLK_COMPOSITE_CCF
+	help
+	  Enable this option if you want to test the Linux kernel's Common
+	  Clock Framework [CCF] code in U-Boot's Sandbox clock driver.
+
+config CLK_COMPOSITE_CCF
+	bool "Common Clock Framework [CCF] composite clk support"
+	depends on CLK_CCF
+	help
+	  Enable this option if you want to (re-)use the Linux kernel's Common
+	  Clock Framework [CCF] composite code in U-Boot's clock driver.
+
 config CLK_AUTO_ID
 	bool "Enable support of an unique clock id with several provider"
 	depends on CLK
 	help
@@ -66,35 +83,8 @@ config CLK_BOSTON
 	select SYSCON
 	help
 	  Enable this to support the clocks
 
-config SPL_CLK_CCF
-	bool "SPL Common Clock Framework [CCF] support"
-	depends on SPL
-	help
-	  Enable this option if you want to (re-)use the Linux kernel's Common
-	  Clock Framework [CCF] code in U-Boot's SPL.
-
-config SPL_CLK_COMPOSITE_CCF
-	bool "SPL Common Clock Framework [CCF] composite clk support"
-	depends on SPL_CLK_CCF
-	help
-	  Enable this option if you want to (re-)use the Linux kernel's Common
-	  Clock Framework [CCF] composite code in U-Boot's SPL.
-
-config CLK_CCF
-	bool "Common Clock Framework [CCF] support"
-	help
-	  Enable this option if you want to (re-)use the Linux kernel's Common
-	  Clock Framework [CCF] code in U-Boot's clock driver.
-
-config CLK_COMPOSITE_CCF
-	bool "Common Clock Framework [CCF] composite clk support"
-	depends on CLK_CCF
-	help
-	  Enable this option if you want to (re-)use the Linux kernel's Common
-	  Clock Framework [CCF] composite code in U-Boot's clock driver.
-
 config CLK_GPIO
 	bool "GPIO-controlled clock gate driver"
 	depends on CLK
 	help
@@ -187,17 +177,8 @@ config CLK_OCTEON
 	default y
 	help
 	  Enable this to support the clocks on Octeon MIPS platforms.
 
-config SANDBOX_CLK_CCF
-	bool "Sandbox Common Clock Framework [CCF] support"
-	depends on SANDBOX
-	select CLK_CCF
-	select CLK_COMPOSITE_CCF
-	help
-	  Enable this option if you want to test the Linux kernel's Common
-	  Clock Framework [CCF] code in U-Boot's Sandbox clock driver.
-
 config CLK_SCMI
 	bool "Enable SCMI clock driver"
 	depends on CLK
 	depends on SCMI_FIRMWARE
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 4b241a9240ac..0f00177c3299 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -6,14 +6,14 @@
 
 obj-$(CONFIG_$(PHASE_)CLK) += clk-uclass.o
 obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_rate.o
 obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_factor.o
-obj-$(CONFIG_$(PHASE_)CLK_CCF) += clk.o clk-divider.o clk-mux.o clk-gate.o
-obj-$(CONFIG_$(PHASE_)CLK_CCF) += clk-fixed-factor.o
-obj-$(CONFIG_$(PHASE_)CLK_COMPOSITE_CCF) += clk-composite.o
 obj-$(CONFIG_$(PHASE_)CLK_GPIO) += clk-gpio.o
 obj-$(CONFIG_$(PHASE_)CLK_STUB) += clk-stub.o
 
+# U-Boot/IMX "micro" CCF port
+obj-$(CONFIG_$(PHASE_)CLK_CCF) += uccf/
+
 obj-y += adi/
 obj-y += airoha/
 obj-y += analogbits/
 obj-$(CONFIG_MACH_IMX) += imx/
@@ -59,7 +59,6 @@ obj-$(CONFIG_CLK_XLNX_CLKWZRD) += clk-xlnx-clock-wizard.o
 obj-$(CONFIG_CLK_ZYNQ) += clk_zynq.o
 obj-$(CONFIG_CLK_ZYNQMP) += clk_zynqmp.o
 obj-$(CONFIG_CLK_ICS8N3QV01) += ics8n3qv01.o
 obj-$(CONFIG_MACH_PIC32) += clk_pic32.o
-obj-$(CONFIG_SANDBOX_CLK_CCF) += clk_sandbox_ccf.o
 obj-$(CONFIG_SANDBOX) += clk_sandbox.o
 obj-$(CONFIG_SANDBOX) += clk_sandbox_test.o
diff --git a/drivers/clk/uccf/Kconfig b/drivers/clk/uccf/Kconfig
new file mode 100644
index 000000000000..505fd1923bc3
--- /dev/null
+++ b/drivers/clk/uccf/Kconfig
@@ -0,0 +1,19 @@
+config SPL_CLK_CCF
+	bool "SPL U-Boot Common Clock Framework [uCCF] support"
+	depends on SPL
+	help
+	  Enable this option if you want to (re-)use the Linux kernel's Common
+	  Clock Framework [CCF] code in U-Boot's SPL.
+
+config SPL_CLK_COMPOSITE_CCF
+	bool "SPL U-Boot Common Clock Framework [uCCF] composite clk support"
+	depends on SPL_CLK_CCF
+	help
+	  Enable this option if you want to (re-)use the Linux kernel's Common
+	  Clock Framework [CCF] composite code in U-Boot's SPL.
+
+config CLK_CCF
+	bool "U-Boot Common Clock Framework [uCCF] support"
+	help
+	  Enable this option if you want to (re-)use the Linux kernel's Common
+	  Clock Framework [CCF] code in U-Boot's clock driver.
diff --git a/drivers/clk/uccf/Makefile b/drivers/clk/uccf/Makefile
new file mode 100644
index 000000000000..02440b5e322c
--- /dev/null
+++ b/drivers/clk/uccf/Makefile
@@ -0,0 +1,11 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright (c) 2015 Google, Inc
+# Wolfgang Denk, DENX Software Engineering, wd@denx.de.
+#
+
+obj-$(CONFIG_$(PHASE_)CLK_CCF) += clk.o clk-divider.o clk-mux.o clk-gate.o
+obj-$(CONFIG_$(PHASE_)CLK_CCF) += clk-fixed-factor.o
+obj-$(CONFIG_$(PHASE_)CLK_COMPOSITE_CCF) += clk-composite.o
+
+obj-$(CONFIG_SANDBOX_CLK_CCF) += clk_sandbox_uccf.o
diff --git a/drivers/clk/clk-composite.c b/drivers/clk/uccf/clk-composite.c
similarity index 100%
rename from drivers/clk/clk-composite.c
rename to drivers/clk/uccf/clk-composite.c
diff --git a/drivers/clk/clk-divider.c b/drivers/clk/uccf/clk-divider.c
similarity index 100%
rename from drivers/clk/clk-divider.c
rename to drivers/clk/uccf/clk-divider.c
diff --git a/drivers/clk/clk-fixed-factor.c b/drivers/clk/uccf/clk-fixed-factor.c
similarity index 100%
rename from drivers/clk/clk-fixed-factor.c
rename to drivers/clk/uccf/clk-fixed-factor.c
diff --git a/drivers/clk/clk-gate.c b/drivers/clk/uccf/clk-gate.c
similarity index 100%
rename from drivers/clk/clk-gate.c
rename to drivers/clk/uccf/clk-gate.c
diff --git a/drivers/clk/clk-mux.c b/drivers/clk/uccf/clk-mux.c
similarity index 100%
rename from drivers/clk/clk-mux.c
rename to drivers/clk/uccf/clk-mux.c
diff --git a/drivers/clk/clk.c b/drivers/clk/uccf/clk.c
similarity index 100%
rename from drivers/clk/clk.c
rename to drivers/clk/uccf/clk.c
diff --git a/drivers/clk/clk_sandbox_ccf.c b/drivers/clk/uccf/clk_sandbox_uccf.c
similarity index 98%
rename from drivers/clk/clk_sandbox_ccf.c
rename to drivers/clk/uccf/clk_sandbox_uccf.c
index 9b8036d41aac..9c74ed940acd 100644
--- a/drivers/clk/clk_sandbox_ccf.c
+++ b/drivers/clk/uccf/clk_sandbox_uccf.c
@@ -112,9 +112,9 @@ static const struct clk_ops clk_gate2_ops = {
 	.disable = clk_gate2_disable,
 	.get_rate = clk_generic_get_rate,
 };
 
-struct clk *sandbox_clk_register_gate2(struct device *dev, const char *name,
+struct clk *sandbox_clk_register_gate2(struct udevice *dev, const char *name,
 				       const char *parent_name,
 				       unsigned long flags, void __iomem *reg,
 				       u8 bit_idx, u8 cgr_val,
 				       u8 clk_gate2_flags)
diff --git a/include/sandbox-clk.h b/include/sandbox-clk.h
index c2616c27a44a..eb02a474c741 100644
--- a/include/sandbox-clk.h
+++ b/include/sandbox-clk.h
@@ -57,9 +57,9 @@ static inline struct clk *sandbox_clk_gate(const char *name, const char *parent,
 	return clk_register_gate(NULL, name, parent, CLK_SET_RATE_PARENT,
 				 reg, bit_idx, clk_gate_flags, NULL);
 }
 
-struct clk *sandbox_clk_register_gate2(struct device *dev, const char *name,
+struct clk *sandbox_clk_register_gate2(struct udevice *dev, const char *name,
 				       const char *parent_name,
 				       unsigned long flags,
 				       void __iomem *reg, u8 bit_idx,
 				       u8 cgr_val, u8 clk_gate_flags);

-- 
2.56.1

