Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01819606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xXuGaO5E;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hR+/fF+P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE4A460FDB;
	Wed, 16 Dec 2026 11:34:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bSdpOPLZLwvh; Wed, 16 Dec 2026 11:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6234360F33
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420866;
	b=AekYIKdza0RSe/m6nOpyzLSG9MQ7f1h2kjB0gDcAsfP+RoF6k5LNf+75qG49nL3YIYW/
	 tZSJOs18CXJ97fEGGJZkVzDGwmojRtR9ZCZn8YH82Tv8NdOwNGAmQErEueGegD8MhQS/I
	 cdQ+gmXKSMB1rTm+A4ac1F+HgAZzeRN4X6DaMGKJDY891yDfnEEYYlc9MnJ/2v7/qv3FW
	 7lk3Jg1akWlXjFyoUUc57lnpQPse+aE7TwCV60sHR44Q1zhSLiG2rwY5ezEk5NKtt1XMN
	 +efR29KUYumsZOMmqleCaHzXKy9vDlMM3xu9bTDtQtn4HNnCHCowjD5hcpMYZp9mk6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420866;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FNSRDH/KPVZUWmBnKc/+F+ciKOjwqm2/RO/KGRpzky4=;
	b=PoO4PMyQjM7fQz57W8w/xcAJRHOxMX9sl5VAQF1HfU+b/4sK4Gf4lW/wdqN2IE+DHFNZ
	 jBOG4Z4T8mihFJx3k+H6DCcFVV7KbLrnJdwBZjOI5kNLbqcIqx/7NKNQTmaTcEF+qBgap
	 CwGXVi/HBsvBJ3aqn76LeKjXezlSKJW0aPtn26xbLwbie8uz3k+L5bvL2zaaqSKCcs/Jq
	 CiCC2fHGiXbvGJl/qDmT+tlftAk4NuHaZGwARJnDMRz6eBvi7Ppm6NTAC/q+oYC9BwHWh
	 /c+h93IPIQPVafNoeqmLF2p1RKZhTGqyBRlLSLQbwi7GOlvV+HcRA4jBTkZWzVBcT+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420866;
	bh=FNSRDH/KPVZUWmBnKc/+F+ciKOjwqm2/RO/KGRpzky4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xXuGaO5E/dr4mzNleHothvsugfeAnyjLMkUla06o4tVzLtodQDGiKiQ2rgjiC1qvG
	 HYMfN0kLbNJbLJQvjJ0oa40JS7U1NdBoij3ybE5kJDeHK7ty9DiKMAVdCfkf9M2X7q
	 n8oMZI2ZoTAaJcvPLMXjRXS6eTguszmrx2ujZm1/hOCvn6Jat+256OAaFq83hWUntQ
	 jgxskOOt+mITmPEWQjbbrp7QRAz+hmURZqN4QEPy0HINaOOuTjfuPvKFOAd1wo/gYH
	 v6/RRGzY3gBUga1pOQ6DNAFiyD5hg6GSGCWaOpYy1iLD69PDVqjiB1qLTKjDdgpxhv
	 JAu9/VZdIiFRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6234360F33;
	Wed, 16 Dec 2026 11:34:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40D33111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E697406E8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kG53qA4u078L for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 58266400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=hR+/fF+P
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 58266400F1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:35 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6c2fa8127d3so164755a12.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415354; x=1798020154;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FNSRDH/KPVZUWmBnKc/+F+ciKOjwqm2/RO/KGRpzky4=;
 b=hR+/fF+PLqWznrxODFeig4baaGxDUH4EHo69BOk5qfqPMvZmerMVUkGw1xsLxMhumM
 zYy9yVMWj+bz8W8vo7LK2C3Q1gNRnnEaFTB+uzLQ1z3sYMg4RsDxVZX+3gf7D4MDYI3t
 BzPQX97GRVQaxlL4wFuyU88jr29iSrPcV7VoP10oIG8wXl26hDnKqcxl0BZnDnsbshmZ
 /jkfUgi/yP+1a7CoRyBb+DEqPWKjdEgQOnYvJxb3WhY899//6i3sQ7H68qfxdQhOg5qU
 kXrlG4KwVu32cHOb4vJtCKEOycOy8RzhKsCNYCmgSk2KxFOc6UGWG3AiN7TLevCqnXf9
 h6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415354; x=1798020154;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FNSRDH/KPVZUWmBnKc/+F+ciKOjwqm2/RO/KGRpzky4=;
 b=Wnp8fnh0chEoCqFxj4WRyQ9e+lar6BafGG6SKMpqeAL1INRouB9kj+3VatT5hMJ5YG
 ByAM1YzyVfGurT3h2jqPjZSd5Ed5618kF3T0HEcmUYoCTp4T13ZEVea3NFlO+UlpsZ+j
 gwxO4qwxkv8/06aGtRBDjsj2meoMVsI4FxCReNVDo94sJV7D6KE4KEQu8N8aEjrXJgHo
 ud/n9WJFEDT3ioyZJAz2VXgGnx0MoTKpx9X5ULbJC2s97eTFut/QbFDxwLkVIFcsot0Q
 SGD5mOMMp2BgyYH44pW2fG6kurP33u+NVqx+iEFdrGsxRyH1xpAP9bDCqeqAwFhtnQVq
 qk1Q==
X-Gm-Message-State: AB4q+uGdnPrdFWfNhrUPzTWVK2jHMiEdCSqlT7Mhts/oDO98Suw0I5iN
 1A/3HDnMgSHGA38I17pdzD34DNMivo0zBsPwk7/K5SoRl4HdR5r2cViqXb7Qf4CY60AgkU8pra2
 Dq2lI
X-Gm-Gg: AZFdTZeWb1D0dB3YkPBMtbn+ZcsQvc5WggCQ7MTtRNsR1a28rr+ylC+hl5547YmWBeB
 ofkMHOnwKQyjhxh+zegQQJxpgP+N+RSgte7ygBL1hMcEVd8OBrivl9oJO7Nwp8MTGTbTUVRBn/+
 j8DfkDwaAKAFf8qDYMkU6IWU436YtNanGcb5oQSru9/LYn0l4FZlUbRdt+KX7LLu1wn/zQBOLS+
 GaoFF+Ni4+8VIhpBpvVxuuVduUxnulsJ+1OABnEMV0iteihqMx1BkMsF4cUbYEVRzcUiq/odsyA
 /R7t0fSsGhq9Kmh1vRpqG+KGzfP+qEIYl/FPzEvBdDMGgZUodcvocij2TGiDdBSvyeXSPnbGXKa
 WWWEDW57JM94WvHyRJdG+Fa6bV4XtIAL/w1V6TrdN3ESKYr7UbZiWsdb+EqO54y3tKUaBAgdYr1
 wt8Tuf5ul++ip33Fll28rViR+GK6sGgT6ceXNfateLj3aOoE6vl/qVx9yjmqGoySnQ/rQe0ZB6A
 POtEcVaEG7WlIuvAfE93T0wiXh9XijoYp+hs2q0+35oyvdd6HJ0ub67L3fP3MpsCB3aDwto5cqH
 jh3w9dyBXU06OI5dC5MX9NY7NbBVa8hqWJxV6/NY3PWdQm8DJvlix4loHeTHI66oFTmDdTfjAOE
 t9+ECelaufnZqfqacvlwGck2VhotHakk=
X-Received: by 2002:aa7:c410:0:b0:6ba:382a:57ba with SMTP id
 4fb4d7f45d1cf-6c9315e69c2mr1626200a12.2.1797415354062; 
 Wed, 16 Dec 2026 02:02:34 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe82325asm915242a12.13.2026.12.16.02.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:02:33 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 33/33] configs: imx6dl_mamoj: drop partition support from
 SPL
Date: Wed, 16 Dec 2026 10:59:59 +0100
Message-ID: <20261216095959.2079218-34-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

After the dwc3 resync the SPL is 0xa9 bytes over the size limit.

The SPL loads from a fixed MMC sector and never reads a partition
table, so turn off SPL_DOS_PARTITION and SPL_EFI_PARTITION.

Compile tested only.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 configs/imx6dl_mamoj_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/imx6dl_mamoj_defconfig b/configs/imx6dl_mamoj_defconfig
index bebd9a6bac07..287b6cddf526 100644
--- a/configs/imx6dl_mamoj_defconfig
+++ b/configs/imx6dl_mamoj_defconfig
@@ -36,6 +36,8 @@ CONFIG_CMD_USB_MASS_STORAGE=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_PMIC=y
 CONFIG_CMD_EXT4_WRITE=y
+# CONFIG_SPL_DOS_PARTITION is not set
+# CONFIG_SPL_EFI_PARTITION is not set
 CONFIG_ENV_OVERWRITE=y
 CONFIG_ENV_IS_IN_MMC=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
-- 
2.53.0

